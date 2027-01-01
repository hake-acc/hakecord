# Hakecord
Source Code for Hakecord

All source code to build Hakecord is fully present, and you can verify its legitimacy for yourself.
Anyone claiming otherwise is intentionally lying to you for their own benefit (given this repo exists) and / or cannot write a single line of code if you asked them.

# Download
[Download the latest Hakecord APK](https://github.com/hake-acc/hakecord/releases/latest) and get started.<br>
Hakecord installs as its own app (`com.hakecord`), so it can be installed alongside Bluecord without package/signature conflicts.

# Notes
If you enjoy the Hakecord project (of which many dozens of hours were put into), consider starring this project. Contributions are also highly encouraged and appreciated.

If you are inspired by, or end up copying or using any of the works contained herein, please give credit by linking back to this repository.

# Building / Installing / Making Patches
[HakecordPatcher](https://github.com/bluemods/HakecordPatcher/) allows you to build from source, create patches and more.
Visit this repository to set everything up.

# Verifying Downloads
Hakecord release APKs are signed with the Hakecord release key using the v1, v2, and v3 schemes.

To verify that the APK was signed by the Hakecord key and not tampered with, get [apksigner](https://developer.android.com/tools/apksigner) (version 0.9 or newer) and use the following command:

```bash
apksigner verify --print-certs path_to_hakecord_apk.apk
```

Expected output:

Signer #1 certificate DN: `CN=Hakecord, O=Hakecord, OU=Mobile Development, C=US`<br>
Signer #1 certificate SHA-256 digest: `489ad3a35845ed82016693c47a2a3373b488145d3487ddb2f8d8429c0618c759`<br>
Signer #1 certificate SHA-1 digest: `1632ac1bf38c897c0f90ea55de88cdcaf64376c0`<br>
Signer #1 certificate MD5 digest: `33dc13a4055538adedd8018ce1cfb5b6`<br>

The release keystore used for building is stored in `signing/hakecord-release.jks` (alias `hakecord`; password in `signing/keystore-password.txt`).
