package mods.activity.update

import com.google.protobuf.Duration
import mods.constants.URLConstants
import mods.extensions.build
import mods.extensions.code
import mods.extensions.enqueue
import mods.extensions.get
import mods.extensions.json
import mods.extensions.newCall
import mods.extensions.setHeader
import mods.net.Net
import mods.promise.Promise
import mods.promise.runOnMainThread
import mods.proto.PollResponse
import mods.proto.UpdateInfo
import org.json.JSONObject
import java.io.IOException
import java.util.concurrent.TimeUnit

/**
 * Checks the Hakecord GitHub Releases feed instead of the old Bluecord server.
 */
object GitHubUpdater {

    private val TAG = GitHubUpdater::class.java.simpleName
    private const val USER_AGENT = "Hakecord-Android"
    private const val API_VERSION = "2022-11-28"
    private const val POLL_INTERVAL_HOURS = 6L
    private const val VERSION_CODE_MULTIPLIER = 1_000_000L

    @JvmStatic
    fun poll(): Promise<PollResponse> {
        val promise = Promise<PollResponse>()
        val request = mods.extensions.RequestBuilder()
            .get(URLConstants.GITHUB_API_LATEST_RELEASE_URL)
            .setHeader("Accept", "application/vnd.github+json")
            .setHeader("X-GitHub-Api-Version", API_VERSION)
            .setHeader("User-Agent", USER_AGENT)
            .build()

        Net.client.newCall(request).enqueue({ (_, response) ->
            try {
                if (response.code != 200) {
                    throw IOException("GitHub API returned HTTP ${response.code}")
                }
                promise.resolve(parseRelease(response.json()))
            } catch (e: Throwable) {
                promise.fail(e)
            }
        }, { (_, e) ->
            promise.fail(e)
        })
        return promise.runOnMainThread()
    }

    private fun parseRelease(release: JSONObject): PollResponse {
        val tag = release.optString("tag_name").trim()
        val releaseVersionCode = parseVersionCode(tag)
        val asset = findApkAsset(release)
        val digest = asset?.let { extractDigest(it) }.orEmpty()
        val fileUrl = asset?.optString("browser_download_url").orEmpty()
        val homePageUrl = release.optString("html_url")
            .ifEmpty { URLConstants.GITHUB_LATEST_RELEASE_URL }
        val message = release.optString("body")
            .ifEmpty { release.optString("name") }
            .ifEmpty { "Hakecord $tag is available." }
        val fileSize = asset?.optLong("size") ?: 0L

        val builder = PollResponse.newBuilder()
            .setPollingInterval(
                Duration.newBuilder()
                    .setSeconds(TimeUnit.HOURS.toSeconds(POLL_INTERVAL_HOURS))
                    .build()
            )
            // Hakecord has no Bluecord event server; keep event tracking local.
            .setEnableEvents(false)

        if (releaseVersionCode > 0 &&
            fileUrl.startsWith("https://") &&
            homePageUrl.startsWith("https://") &&
            (digest.length == 64 || digest.length == 96)
        ) {
            builder.setUpdateInfo(
                UpdateInfo.newBuilder()
                    .setAction(UpdateInfo.UpdateAction.UPDATE)
                    .setNewVersionCode(releaseVersionCode)
                    .setUpdateMessage(message)
                    .setFileUrl(fileUrl)
                    .setHomePageUrl(homePageUrl)
                    .setFileSha384Hash(digest)
                    .setFileSize(fileSize)
                    .build()
            )
        }
        return builder.build()
    }

    private fun findApkAsset(release: JSONObject): JSONObject? {
        val assets = release.optJSONArray("assets") ?: return null
        var fallback: JSONObject? = null
        for (i in 0 until assets.length()) {
            val asset = assets.optJSONObject(i) ?: continue
            val name = asset.optString("name")
            if (!name.endsWith(".apk", ignoreCase = true)) continue
            if (fallback == null) fallback = asset
            if (name.startsWith("Hakecord-", ignoreCase = true) &&
                asset.optString("state") == "uploaded"
            ) {
                return asset
            }
        }
        return fallback
    }

    private fun extractDigest(asset: JSONObject): String {
        val digest = asset.optString("digest")
        return when {
            digest.startsWith("sha256:") -> digest.removePrefix("sha256:")
            digest.startsWith("sha384:") -> digest.removePrefix("sha384:")
            else -> ""
        }
    }

    private fun parseVersionCode(tag: String): Long {
        val clean = tag.trim().removePrefix("v").removePrefix("V").substringBefore('-')
        val parts = clean.split('.')
        return try {
            val major = parts.getOrNull(0)?.toLongOrNull() ?: return 0
            val minor = parts.getOrNull(1)?.toLongOrNull() ?: 0
            val patch = parts.getOrNull(2)?.toLongOrNull() ?: 0
            major * VERSION_CODE_MULTIPLIER + minor * 1000 + patch
        } catch (e: Throwable) {
            0
        }
    }
}
