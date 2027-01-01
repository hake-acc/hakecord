.class public Lcom/facebook/react/views/textinput/ReactTextInputManager;
.super Lcom/facebook/react/uimanager/BaseViewManager;
.source "SourceFile"


# annotations
.annotation runtime Lcp/a;
    name = "AndroidTextInput"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/facebook/react/uimanager/BaseViewManager<",
        "Ldr/f;",
        "Lcom/facebook/react/uimanager/j;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0094\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010$\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\n\n\u0002\u0010\u0007\n\u0002\u0008\u000f\n\u0002\u0010\u000b\n\u0002\u0008;\n\u0002\u0018\u0002\n\u0002\u0008+\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0011\n\u0002\u0008\u000b\u0008\u0017\u0018\u0000 \u00bb\u00012\u000e\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u00030\u0001:\u0002\u00bc\u0001B\u0007\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u000f\u0010\u0007\u001a\u00020\u0006H\u0016\u00a2\u0006\u0004\u0008\u0007\u0010\u0008J\u0017\u0010\u000b\u001a\u00020\u00022\u0006\u0010\n\u001a\u00020\tH\u0016\u00a2\u0006\u0004\u0008\u000b\u0010\u000cJ\u000f\u0010\r\u001a\u00020\u0003H\u0016\u00a2\u0006\u0004\u0008\r\u0010\u000eJ\u0017\u0010\r\u001a\u00020\u00032\u0008\u0010\u0010\u001a\u0004\u0018\u00010\u000f\u00a2\u0006\u0004\u0008\r\u0010\u0011J\u0017\u0010\u0013\u001a\n\u0012\u0006\u0008\u0001\u0012\u00020\u00030\u0012H\u0016\u00a2\u0006\u0004\u0008\u0013\u0010\u0014J\u001b\u0010\u0017\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00160\u0015H\u0016\u00a2\u0006\u0004\u0008\u0017\u0010\u0018J\u001b\u0010\u0019\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00160\u0015H\u0016\u00a2\u0006\u0004\u0008\u0019\u0010\u0018J\u001b\u0010\u001b\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u001a0\u0015H\u0016\u00a2\u0006\u0004\u0008\u001b\u0010\u0018J)\u0010!\u001a\u00020 2\u0006\u0010\u001c\u001a\u00020\u00022\u0006\u0010\u001d\u001a\u00020\u001a2\u0008\u0010\u001f\u001a\u0004\u0018\u00010\u001eH\u0017\u00a2\u0006\u0004\u0008!\u0010\"J)\u0010!\u001a\u00020 2\u0006\u0010\u001c\u001a\u00020\u00022\u0006\u0010\u001d\u001a\u00020\u00062\u0008\u0010\u001f\u001a\u0004\u0018\u00010\u001eH\u0016\u00a2\u0006\u0004\u0008!\u0010#J\u001f\u0010&\u001a\u00020 2\u0006\u0010$\u001a\u00020\u00022\u0006\u0010%\u001a\u00020\u0016H\u0016\u00a2\u0006\u0004\u0008&\u0010\'J\u001f\u0010)\u001a\u00020 2\u0006\u0010$\u001a\u00020\u00022\u0006\u0010(\u001a\u00020\u001aH\u0007\u00a2\u0006\u0004\u0008)\u0010*J\u001f\u0010-\u001a\u00020 2\u0006\u0010$\u001a\u00020\u00022\u0006\u0010,\u001a\u00020+H\u0007\u00a2\u0006\u0004\u0008-\u0010.J!\u00100\u001a\u00020 2\u0006\u0010$\u001a\u00020\u00022\u0008\u0010/\u001a\u0004\u0018\u00010\u0006H\u0007\u00a2\u0006\u0004\u00080\u00101J\u001f\u00103\u001a\u00020 2\u0006\u0010$\u001a\u00020\u00022\u0006\u00102\u001a\u00020+H\u0007\u00a2\u0006\u0004\u00083\u0010.J!\u00105\u001a\u00020 2\u0006\u0010$\u001a\u00020\u00022\u0008\u00104\u001a\u0004\u0018\u00010\u0006H\u0007\u00a2\u0006\u0004\u00085\u00101J!\u00107\u001a\u00020 2\u0006\u0010$\u001a\u00020\u00022\u0008\u00106\u001a\u0004\u0018\u00010\u0006H\u0007\u00a2\u0006\u0004\u00087\u00101J!\u00109\u001a\u00020 2\u0006\u0010$\u001a\u00020\u00022\u0008\u00108\u001a\u0004\u0018\u00010\u001eH\u0007\u00a2\u0006\u0004\u00089\u0010:J\u001f\u0010=\u001a\u00020 2\u0006\u0010$\u001a\u00020\u00022\u0006\u0010<\u001a\u00020;H\u0007\u00a2\u0006\u0004\u0008=\u0010>J!\u0010@\u001a\u00020 2\u0006\u0010$\u001a\u00020\u00022\u0008\u0010?\u001a\u0004\u0018\u00010\u0006H\u0007\u00a2\u0006\u0004\u0008@\u00101J\u001f\u0010B\u001a\u00020 2\u0006\u0010$\u001a\u00020\u00022\u0006\u0010A\u001a\u00020;H\u0007\u00a2\u0006\u0004\u0008B\u0010>J!\u0010D\u001a\u00020 2\u0006\u0010$\u001a\u00020\u00022\u0008\u0010C\u001a\u0004\u0018\u00010\u0006H\u0007\u00a2\u0006\u0004\u0008D\u00101J\u001f\u0010F\u001a\u00020 2\u0006\u0010$\u001a\u00020\u00022\u0006\u0010E\u001a\u00020;H\u0007\u00a2\u0006\u0004\u0008F\u0010>J\u001f\u0010H\u001a\u00020 2\u0006\u0010$\u001a\u00020\u00022\u0006\u0010G\u001a\u00020;H\u0007\u00a2\u0006\u0004\u0008H\u0010>J\u001f\u0010J\u001a\u00020 2\u0006\u0010$\u001a\u00020\u00022\u0006\u0010I\u001a\u00020;H\u0007\u00a2\u0006\u0004\u0008J\u0010>J\u001f\u0010L\u001a\u00020 2\u0006\u0010$\u001a\u00020\u00022\u0006\u0010K\u001a\u00020+H\u0007\u00a2\u0006\u0004\u0008L\u0010.J\u001f\u0010N\u001a\u00020 2\u0006\u0010$\u001a\u00020\u00022\u0006\u0010M\u001a\u00020;H\u0007\u00a2\u0006\u0004\u0008N\u0010>J!\u0010P\u001a\u00020 2\u0006\u0010$\u001a\u00020\u00022\u0008\u0010O\u001a\u0004\u0018\u00010\u0006H\u0007\u00a2\u0006\u0004\u0008P\u00101J!\u0010R\u001a\u00020 2\u0006\u0010$\u001a\u00020\u00022\u0008\u0010Q\u001a\u0004\u0018\u00010\u001aH\u0007\u00a2\u0006\u0004\u0008R\u0010SJ!\u0010T\u001a\u00020 2\u0006\u0010$\u001a\u00020\u00022\u0008\u0010Q\u001a\u0004\u0018\u00010\u001aH\u0007\u00a2\u0006\u0004\u0008T\u0010SJ!\u0010U\u001a\u00020 2\u0006\u0010$\u001a\u00020\u00022\u0008\u0010Q\u001a\u0004\u0018\u00010\u001aH\u0007\u00a2\u0006\u0004\u0008U\u0010SJ!\u0010V\u001a\u00020 2\u0006\u0010$\u001a\u00020\u00022\u0008\u0010Q\u001a\u0004\u0018\u00010\u001aH\u0007\u00a2\u0006\u0004\u0008V\u0010SJ\u001f\u0010X\u001a\u00020 2\u0006\u0010$\u001a\u00020\u00022\u0006\u0010W\u001a\u00020;H\u0007\u00a2\u0006\u0004\u0008X\u0010>J\u001f\u0010Z\u001a\u00020 2\u0006\u0010$\u001a\u00020\u00022\u0006\u0010Y\u001a\u00020;H\u0007\u00a2\u0006\u0004\u0008Z\u0010>J\u001f\u0010\\\u001a\u00020 2\u0006\u0010$\u001a\u00020\u00022\u0006\u0010[\u001a\u00020;H\u0007\u00a2\u0006\u0004\u0008\\\u0010>J!\u0010]\u001a\u00020 2\u0006\u0010$\u001a\u00020\u00022\u0008\u0010Q\u001a\u0004\u0018\u00010\u001aH\u0007\u00a2\u0006\u0004\u0008]\u0010SJ!\u0010_\u001a\u00020 2\u0006\u0010$\u001a\u00020\u00022\u0008\u0010^\u001a\u0004\u0018\u00010\u001aH\u0007\u00a2\u0006\u0004\u0008_\u0010SJ!\u0010a\u001a\u00020 2\u0006\u0010$\u001a\u00020\u00022\u0008\u0010`\u001a\u0004\u0018\u00010\u0006H\u0007\u00a2\u0006\u0004\u0008a\u00101J!\u0010c\u001a\u00020 2\u0006\u0010$\u001a\u00020\u00022\u0008\u0010b\u001a\u0004\u0018\u00010\u0006H\u0007\u00a2\u0006\u0004\u0008c\u00101J!\u0010e\u001a\u00020 2\u0006\u0010$\u001a\u00020\u00022\u0008\u0010d\u001a\u0004\u0018\u00010\u0006H\u0007\u00a2\u0006\u0004\u0008e\u00101J\u001f\u0010g\u001a\u00020 2\u0006\u0010$\u001a\u00020\u00022\u0006\u0010f\u001a\u00020\u001aH\u0007\u00a2\u0006\u0004\u0008g\u0010*J\u001f\u0010i\u001a\u00020 2\u0006\u0010$\u001a\u00020\u00022\u0006\u0010h\u001a\u00020;H\u0007\u00a2\u0006\u0004\u0008i\u0010>J\u001f\u0010k\u001a\u00020 2\u0006\u0010$\u001a\u00020\u00022\u0006\u0010j\u001a\u00020\u001aH\u0007\u00a2\u0006\u0004\u0008k\u0010*J!\u0010m\u001a\u00020 2\u0006\u0010$\u001a\u00020\u00022\u0008\u0010l\u001a\u0004\u0018\u00010\u001aH\u0007\u00a2\u0006\u0004\u0008m\u0010SJ!\u0010o\u001a\u00020 2\u0006\u0010$\u001a\u00020\u00022\u0008\u0010n\u001a\u0004\u0018\u00010\u0006H\u0007\u00a2\u0006\u0004\u0008o\u00101J!\u0010q\u001a\u00020 2\u0006\u0010$\u001a\u00020\u00022\u0008\u0010p\u001a\u0004\u0018\u00010;H\u0007\u00a2\u0006\u0004\u0008q\u0010rJ\u001f\u0010t\u001a\u00020 2\u0006\u0010$\u001a\u00020\u00022\u0006\u0010s\u001a\u00020;H\u0007\u00a2\u0006\u0004\u0008t\u0010>J\u001f\u0010v\u001a\u00020 2\u0006\u0010$\u001a\u00020\u00022\u0006\u0010u\u001a\u00020;H\u0007\u00a2\u0006\u0004\u0008v\u0010>J\u001f\u0010y\u001a\u00020 2\u0006\u0010$\u001a\u00020\u00022\u0006\u0010x\u001a\u00020wH\u0007\u00a2\u0006\u0004\u0008y\u0010zJ!\u0010|\u001a\u00020 2\u0006\u0010$\u001a\u00020\u00022\u0008\u0010{\u001a\u0004\u0018\u00010\u0006H\u0007\u00a2\u0006\u0004\u0008|\u00101J!\u0010~\u001a\u00020 2\u0006\u0010$\u001a\u00020\u00022\u0008\u0010}\u001a\u0004\u0018\u00010\u0006H\u0007\u00a2\u0006\u0004\u0008~\u00101J#\u0010\u0080\u0001\u001a\u00020 2\u0006\u0010$\u001a\u00020\u00022\u0008\u0010\u007f\u001a\u0004\u0018\u00010\u001eH\u0007\u00a2\u0006\u0005\u0008\u0080\u0001\u0010:J\"\u0010\u0082\u0001\u001a\u00020 2\u0006\u0010$\u001a\u00020\u00022\u0007\u0010\u0081\u0001\u001a\u00020;H\u0007\u00a2\u0006\u0005\u0008\u0082\u0001\u0010>J$\u0010\u0084\u0001\u001a\u00020 2\u0006\u0010$\u001a\u00020\u00022\t\u0010\u0083\u0001\u001a\u0004\u0018\u00010\u0006H\u0007\u00a2\u0006\u0005\u0008\u0084\u0001\u00101J,\u0010\u0087\u0001\u001a\u00020 2\u0006\u0010$\u001a\u00020\u00022\u0007\u0010\u0085\u0001\u001a\u00020\u001a2\u0007\u0010\u0086\u0001\u001a\u00020+H\u0007\u00a2\u0006\u0006\u0008\u0087\u0001\u0010\u0088\u0001J$\u0010\u008a\u0001\u001a\u00020 2\u0006\u0010$\u001a\u00020\u00022\t\u0010\u0089\u0001\u001a\u0004\u0018\u00010\u0006H\u0007\u00a2\u0006\u0005\u0008\u008a\u0001\u00101J\"\u0010\u008b\u0001\u001a\u00020 2\u0006\u0010$\u001a\u00020\u00022\u0007\u0010\u008b\u0001\u001a\u00020;H\u0007\u00a2\u0006\u0005\u0008\u008b\u0001\u0010>J\"\u0010\u008d\u0001\u001a\u00020 2\u0006\u0010$\u001a\u00020\u00022\u0007\u0010\u008c\u0001\u001a\u00020;H\u0007\u00a2\u0006\u0005\u0008\u008d\u0001\u0010>J$\u0010\u008f\u0001\u001a\u00020 2\u0006\u0010$\u001a\u00020\u00022\t\u0010\u008e\u0001\u001a\u0004\u0018\u00010\u0006H\u0007\u00a2\u0006\u0005\u0008\u008f\u0001\u00101J,\u0010\u0091\u0001\u001a\u00020 2\u0006\u0010$\u001a\u00020\u00022\u0007\u0010\u0085\u0001\u001a\u00020\u001a2\u0007\u0010\u0090\u0001\u001a\u00020+H\u0007\u00a2\u0006\u0006\u0008\u0091\u0001\u0010\u0088\u0001J-\u0010\u0092\u0001\u001a\u00020 2\u0006\u0010$\u001a\u00020\u00022\u0007\u0010\u0085\u0001\u001a\u00020\u001a2\u0008\u0010Q\u001a\u0004\u0018\u00010\u001aH\u0007\u00a2\u0006\u0006\u0008\u0092\u0001\u0010\u0093\u0001J$\u0010\u0095\u0001\u001a\u00020 2\u0006\u0010$\u001a\u00020\u00022\t\u0010\u0094\u0001\u001a\u0004\u0018\u00010\u0006H\u0007\u00a2\u0006\u0005\u0008\u0095\u0001\u00101J\u001a\u0010\u0096\u0001\u001a\u00020 2\u0006\u0010$\u001a\u00020\u0002H\u0014\u00a2\u0006\u0006\u0008\u0096\u0001\u0010\u0097\u0001J$\u0010\u009a\u0001\u001a\u00020 2\u0007\u0010\u0098\u0001\u001a\u00020\t2\u0007\u0010\u0099\u0001\u001a\u00020\u0002H\u0014\u00a2\u0006\u0006\u0008\u009a\u0001\u0010\u009b\u0001J\u001d\u0010\u009c\u0001\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00160\u0015H\u0016\u00a2\u0006\u0005\u0008\u009c\u0001\u0010\u0018J>\u0010\u00a1\u0001\u001a\u00020 2\u0006\u0010$\u001a\u00020\u00022\u0007\u0010\u009d\u0001\u001a\u00020\u001a2\u0007\u0010\u009e\u0001\u001a\u00020\u001a2\u0007\u0010\u009f\u0001\u001a\u00020\u001a2\u0007\u0010\u00a0\u0001\u001a\u00020\u001aH\u0016\u00a2\u0006\u0006\u0008\u00a1\u0001\u0010\u00a2\u0001J0\u0010\u00a7\u0001\u001a\u0004\u0018\u00010\u00162\u0006\u0010$\u001a\u00020\u00022\u0008\u0010\u00a4\u0001\u001a\u00030\u00a3\u00012\u0008\u0010\u00a6\u0001\u001a\u00030\u00a5\u0001H\u0016\u00a2\u0006\u0006\u0008\u00a7\u0001\u0010\u00a8\u0001J.\u0010\u00ab\u0001\u001a\u0004\u0018\u00010\u00162\u0006\u0010$\u001a\u00020\u00022\u0008\u0010\u00a4\u0001\u001a\u00030\u00a3\u00012\u0008\u0010\u00aa\u0001\u001a\u00030\u00a9\u0001\u00a2\u0006\u0006\u0008\u00ab\u0001\u0010\u00ac\u0001J\'\u0010\u00ab\u0001\u001a\u00030\u00af\u00012\t\u0010\u00ad\u0001\u001a\u0004\u0018\u00010\u00062\u0007\u0010\u00ae\u0001\u001a\u00020\u001aH\u0002\u00a2\u0006\u0006\u0008\u00ab\u0001\u0010\u00b0\u0001J \u0010@\u001a\u00020 2\u0006\u0010$\u001a\u00020\u00022\u0007\u0010\u00b1\u0001\u001a\u00020\u001aH\u0002\u00a2\u0006\u0004\u0008@\u0010*J0\u0010\u00b4\u0001\u001a\u00020 2\u0006\u0010$\u001a\u00020\u00022\u0014\u0010\u00b3\u0001\u001a\u000b\u0012\u0006\u0008\u0001\u0012\u00020\u00060\u00b2\u0001\"\u00020\u0006H\u0002\u00a2\u0006\u0006\u0008\u00b4\u0001\u0010\u00b5\u0001R)\u0010\u0010\u001a\u0004\u0018\u00010\u000f8\u0004@\u0004X\u0084\u000e\u00a2\u0006\u0017\n\u0005\u0008\u0010\u0010\u00b6\u0001\u001a\u0006\u0008\u00b7\u0001\u0010\u00b8\u0001\"\u0006\u0008\u00b9\u0001\u0010\u00ba\u0001\u00a8\u0006\u00bd\u0001"
    }
    d2 = {
        "Lcom/facebook/react/views/textinput/ReactTextInputManager;",
        "Lcom/facebook/react/uimanager/BaseViewManager;",
        "Ldr/f;",
        "Lcom/facebook/react/uimanager/j;",
        "<init>",
        "()V",
        "",
        "getName",
        "()Ljava/lang/String;",
        "Lcom/facebook/react/uimanager/k0;",
        "context",
        "createViewInstance",
        "(Lcom/facebook/react/uimanager/k0;)Ldr/f;",
        "createShadowNodeInstance",
        "()Lcom/facebook/react/uimanager/j;",
        "Lbr/k;",
        "reactTextViewManagerCallback",
        "(Lbr/k;)Lcom/facebook/react/uimanager/j;",
        "Ljava/lang/Class;",
        "getShadowNodeClass",
        "()Ljava/lang/Class;",
        "",
        "",
        "getExportedCustomBubblingEventTypeConstants",
        "()Ljava/util/Map;",
        "getExportedCustomDirectEventTypeConstants",
        "",
        "getCommandsMap",
        "reactEditText",
        "commandId",
        "Lcom/facebook/react/bridge/ReadableArray;",
        "args",
        "Lw40/b0;",
        "receiveCommand",
        "(Ldr/f;ILcom/facebook/react/bridge/ReadableArray;)V",
        "(Ldr/f;Ljava/lang/String;Lcom/facebook/react/bridge/ReadableArray;)V",
        "view",
        "extraData",
        "updateExtraData",
        "(Ldr/f;Ljava/lang/Object;)V",
        "lineHeight",
        "setLineHeight",
        "(Ldr/f;I)V",
        "",
        "fontSize",
        "setFontSize",
        "(Ldr/f;F)V",
        "fontFamily",
        "setFontFamily",
        "(Ldr/f;Ljava/lang/String;)V",
        "maxFontSizeMultiplier",
        "setMaxFontSizeMultiplier",
        "fontWeight",
        "setFontWeight",
        "fontStyle",
        "setFontStyle",
        "fontVariant",
        "setFontVariant",
        "(Ldr/f;Lcom/facebook/react/bridge/ReadableArray;)V",
        "",
        "includepad",
        "setIncludeFontPadding",
        "(Ldr/f;Z)V",
        "value",
        "setImportantForAutofill",
        "onSelectionChange",
        "setOnSelectionChange",
        "submitBehavior",
        "setSubmitBehavior",
        "onContentSizeChange",
        "setOnContentSizeChange",
        "onScroll",
        "setOnScroll",
        "onKeyPress",
        "setOnKeyPress",
        "letterSpacing",
        "setLetterSpacing",
        "allowFontScaling",
        "setAllowFontScaling",
        "placeholder",
        "setPlaceholder",
        "color",
        "setPlaceholderTextColor",
        "(Ldr/f;Ljava/lang/Integer;)V",
        "setSelectionColor",
        "setSelectionHandleColor",
        "setCursorColor",
        "caretHidden",
        "setCaretHidden",
        "contextMenuHidden",
        "setContextMenuHidden",
        "selectTextOnFocus",
        "setSelectTextOnFocus",
        "setColor",
        "underlineColor",
        "setUnderlineColor",
        "textAlign",
        "setTextAlign",
        "textAlignVertical",
        "setTextAlignVertical",
        "resource",
        "setInlineImageLeft",
        "padding",
        "setInlineImagePadding",
        "editable",
        "setEditable",
        "numLines",
        "setNumLines",
        "maxLength",
        "setMaxLength",
        "autoComplete",
        "setTextContentType",
        "autoCorrect",
        "setAutoCorrect",
        "(Ldr/f;Ljava/lang/Boolean;)V",
        "multiline",
        "setMultiline",
        "password",
        "setSecureTextEntry",
        "Lcom/facebook/react/bridge/Dynamic;",
        "autoCapitalize",
        "setAutoCapitalize",
        "(Ldr/f;Lcom/facebook/react/bridge/Dynamic;)V",
        "keyboardType",
        "setKeyboardType",
        "returnKeyType",
        "setReturnKeyType",
        "acceptDragAndDropTypes",
        "setAcceptDragAndDropTypes",
        "disableFullscreenUI",
        "setDisableFullscreenUI",
        "returnKeyLabel",
        "setReturnKeyLabel",
        "index",
        "borderRadius",
        "setBorderRadius",
        "(Ldr/f;IF)V",
        "borderStyle",
        "setBorderStyle",
        "showKeyboardOnFocus",
        "autoFocus",
        "setAutoFocus",
        "textDecorationLineString",
        "setTextDecorationLine",
        "width",
        "setBorderWidth",
        "setBorderColor",
        "(Ldr/f;ILjava/lang/Integer;)V",
        "overflow",
        "setOverflow",
        "onAfterUpdateTransaction",
        "(Ldr/f;)V",
        "reactContext",
        "editText",
        "addEventEmitters",
        "(Lcom/facebook/react/uimanager/k0;Ldr/f;)V",
        "getExportedViewConstants",
        "left",
        "top",
        "right",
        "bottom",
        "setPadding",
        "(Ldr/f;IIII)V",
        "Lcom/facebook/react/uimanager/e0;",
        "props",
        "Lcom/facebook/react/uimanager/StateWrapper;",
        "stateWrapper",
        "updateState",
        "(Ldr/f;Lcom/facebook/react/uimanager/e0;Lcom/facebook/react/uimanager/StateWrapper;)Ljava/lang/Object;",
        "Lto/d;",
        "state",
        "getReactTextUpdate",
        "(Ldr/f;Lcom/facebook/react/uimanager/e0;Lto/d;)Ljava/lang/Object;",
        "text",
        "mostRecentEventCount",
        "Lbr/c;",
        "(Ljava/lang/String;I)Lbr/c;",
        "mode",
        "",
        "hints",
        "setAutofillHints",
        "(Ldr/f;[Ljava/lang/String;)V",
        "Lbr/k;",
        "getReactTextViewManagerCallback",
        "()Lbr/k;",
        "setReactTextViewManagerCallback",
        "(Lbr/k;)V",
        "Companion",
        "dr/m",
        "ReactAndroid_release"
    }
    k = 0x1
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field private static final AUTOCAPITALIZE_FLAGS:I = 0x7000

.field private static final BLUR_TEXT_INPUT:I = 0x2

.field public static final Companion:Ldr/m;

.field private static final DRAWABLE_HANDLE_FIELDS:[Ljava/lang/String;

.field private static final DRAWABLE_HANDLE_RESOURCES:[Ljava/lang/String;

.field private static final EMPTY_FILTERS:[Landroid/text/InputFilter;

.field private static final FOCUS_TEXT_INPUT:I = 0x1

.field private static final IME_ACTION_ID:I = 0x670

.field private static final INPUT_TYPE_KEYBOARD_DECIMAL_PAD:I = 0x2002

.field private static final INPUT_TYPE_KEYBOARD_NUMBERED:I = 0x3002

.field private static final INPUT_TYPE_KEYBOARD_NUMBER_PAD:I = 0x2

.field private static final KEYBOARD_TYPE_DECIMAL_PAD:Ljava/lang/String; = "decimal-pad"

.field private static final KEYBOARD_TYPE_EMAIL_ADDRESS:Ljava/lang/String; = "email-address"

.field private static final KEYBOARD_TYPE_NUMBER_PAD:Ljava/lang/String; = "number-pad"

.field private static final KEYBOARD_TYPE_NUMERIC:Ljava/lang/String; = "numeric"

.field private static final KEYBOARD_TYPE_PHONE_PAD:Ljava/lang/String; = "phone-pad"

.field private static final KEYBOARD_TYPE_URI:Ljava/lang/String; = "url"

.field private static final KEYBOARD_TYPE_VISIBLE_PASSWORD:Ljava/lang/String; = "visible-password"

.field public static final REACT_CLASS:Ljava/lang/String; = "AndroidTextInput"

.field private static final REACT_PROPS_AUTOFILL_HINTS_MAP:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final SET_MOST_RECENT_EVENT_COUNT:I = 0x3

.field private static final SET_TEXT_AND_SELECTION:I = 0x4

.field private static final TAG:Ljava/lang/String; = "ReactTextInputManager"

.field private static final TX_STATE_KEY_ATTRIBUTED_STRING:S = 0x0s

.field private static final TX_STATE_KEY_MOST_RECENT_EVENT_COUNT:S = 0x3s

.field private static final TX_STATE_KEY_PARAGRAPH_ATTRIBUTES:S = 0x1s

.field private static final UNSET:I = -0x1


# instance fields
.field private reactTextViewManagerCallback:Lbr/k;


# direct methods
.method static constructor <clinit>()V
    .locals 50

    new-instance v0, Ldr/m;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/facebook/react/views/textinput/ReactTextInputManager;->Companion:Ldr/m;

    new-instance v1, Lw40/k;

    const-string v0, "2fa-app-otp"

    const-string v2, "2faAppOTPCode"

    invoke-direct {v1, v0, v2}, Lw40/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v2, Lw40/k;

    const-string v0, "birthdate-day"

    const-string v3, "birthDateDay"

    invoke-direct {v2, v0, v3}, Lw40/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v3, Lw40/k;

    const-string v0, "birthdate-full"

    const-string v4, "birthDateFull"

    invoke-direct {v3, v0, v4}, Lw40/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v4, Lw40/k;

    const-string v0, "birthdate-month"

    const-string v5, "birthDateMonth"

    invoke-direct {v4, v0, v5}, Lw40/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v5, Lw40/k;

    const-string v0, "birthdate-year"

    const-string v6, "birthDateYear"

    invoke-direct {v5, v0, v6}, Lw40/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v6, Lw40/k;

    const-string v0, "cc-csc"

    const-string v7, "creditCardSecurityCode"

    invoke-direct {v6, v0, v7}, Lw40/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v7, Lw40/k;

    const-string v0, "cc-exp"

    const-string v8, "creditCardExpirationDate"

    invoke-direct {v7, v0, v8}, Lw40/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v8, Lw40/k;

    const-string v0, "cc-exp-day"

    const-string v9, "creditCardExpirationDay"

    invoke-direct {v8, v0, v9}, Lw40/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v9, Lw40/k;

    const-string v0, "cc-exp-month"

    const-string v10, "creditCardExpirationMonth"

    invoke-direct {v9, v0, v10}, Lw40/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v10, Lw40/k;

    const-string v0, "cc-exp-year"

    const-string v11, "creditCardExpirationYear"

    invoke-direct {v10, v0, v11}, Lw40/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v11, Lw40/k;

    const-string v0, "cc-number"

    const-string v12, "creditCardNumber"

    invoke-direct {v11, v0, v12}, Lw40/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v12, Lw40/k;

    const-string v0, "email"

    const-string v13, "emailAddress"

    invoke-direct {v12, v0, v13}, Lw40/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v13, Lw40/k;

    const-string v0, "email-otp"

    const-string v14, "emailOTPCode"

    invoke-direct {v13, v0, v14}, Lw40/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v14, Lw40/k;

    const-string v0, "flight-confirmation-code"

    const-string v15, "flightConfirmationCode"

    invoke-direct {v14, v0, v15}, Lw40/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v15, Lw40/k;

    const-string v0, "flight-number"

    move-object/from16 v16, v1

    const-string v1, "flightNumber"

    invoke-direct {v15, v0, v1}, Lw40/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v0, Lw40/k;

    const-string v1, "gender"

    invoke-direct {v0, v1, v1}, Lw40/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v1, Lw40/k;

    move-object/from16 v17, v0

    const-string v0, "gift-card-number"

    move-object/from16 v18, v2

    const-string v2, "giftCardNumber"

    invoke-direct {v1, v0, v2}, Lw40/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v0, Lw40/k;

    const-string v2, "gift-card-pin"

    move-object/from16 v19, v1

    const-string v1, "giftCardPIN"

    invoke-direct {v0, v2, v1}, Lw40/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v1, Lw40/k;

    const-string v2, "loyalty-account-number"

    move-object/from16 v20, v0

    const-string v0, "loyaltyAccountNumber"

    invoke-direct {v1, v2, v0}, Lw40/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v0, Lw40/k;

    const-string v2, "name"

    move-object/from16 v21, v1

    const-string v1, "personName"

    invoke-direct {v0, v2, v1}, Lw40/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v1, Lw40/k;

    const-string v2, "name-family"

    move-object/from16 v22, v0

    const-string v0, "personFamilyName"

    invoke-direct {v1, v2, v0}, Lw40/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v0, Lw40/k;

    const-string v2, "name-given"

    move-object/from16 v23, v1

    const-string v1, "personGivenName"

    invoke-direct {v0, v2, v1}, Lw40/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v1, Lw40/k;

    const-string v2, "name-middle"

    move-object/from16 v24, v0

    const-string v0, "personMiddleName"

    invoke-direct {v1, v2, v0}, Lw40/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v0, Lw40/k;

    const-string v2, "name-middle-initial"

    move-object/from16 v25, v1

    const-string v1, "personMiddleInitial"

    invoke-direct {v0, v2, v1}, Lw40/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v1, Lw40/k;

    const-string v2, "name-prefix"

    move-object/from16 v26, v0

    const-string v0, "personNamePrefix"

    invoke-direct {v1, v2, v0}, Lw40/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v0, Lw40/k;

    const-string v2, "name-suffix"

    move-object/from16 v27, v1

    const-string v1, "personNameSuffix"

    invoke-direct {v0, v2, v1}, Lw40/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v1, Lw40/k;

    const-string v2, "password"

    invoke-direct {v1, v2, v2}, Lw40/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v2, Lw40/k;

    move-object/from16 v28, v0

    const-string v0, "password-new"

    move-object/from16 v29, v1

    const-string v1, "newPassword"

    invoke-direct {v2, v0, v1}, Lw40/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v0, Lw40/k;

    const-string v1, "postal-address"

    move-object/from16 v30, v2

    const-string v2, "postalAddress"

    invoke-direct {v0, v1, v2}, Lw40/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v1, Lw40/k;

    const-string v2, "postal-address-country"

    move-object/from16 v31, v0

    const-string v0, "addressCountry"

    invoke-direct {v1, v2, v0}, Lw40/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v0, Lw40/k;

    const-string v2, "postal-address-dependent-locality"

    move-object/from16 v32, v1

    const-string v1, "dependentLocality"

    invoke-direct {v0, v2, v1}, Lw40/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v1, Lw40/k;

    const-string v2, "postal-address-extended"

    move-object/from16 v33, v0

    const-string v0, "extendedAddress"

    invoke-direct {v1, v2, v0}, Lw40/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v0, Lw40/k;

    const-string v2, "postal-address-extended-postal-code"

    move-object/from16 v34, v1

    const-string v1, "extendedPostalCode"

    invoke-direct {v0, v2, v1}, Lw40/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v1, Lw40/k;

    const-string v2, "postal-address-locality"

    move-object/from16 v35, v0

    const-string v0, "addressLocality"

    invoke-direct {v1, v2, v0}, Lw40/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v0, Lw40/k;

    const-string v2, "postal-address-region"

    move-object/from16 v36, v1

    const-string v1, "addressRegion"

    invoke-direct {v0, v2, v1}, Lw40/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v1, Lw40/k;

    const-string v2, "postal-address-unit"

    move-object/from16 v37, v0

    const-string v0, "aptNumber"

    invoke-direct {v1, v2, v0}, Lw40/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v0, Lw40/k;

    const-string v2, "postal-code"

    move-object/from16 v38, v1

    const-string v1, "postalCode"

    invoke-direct {v0, v2, v1}, Lw40/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v1, Lw40/k;

    const-string v2, "promo-code"

    move-object/from16 v39, v0

    const-string v0, "promoCode"

    invoke-direct {v1, v2, v0}, Lw40/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v0, Lw40/k;

    const-string v2, "street-address"

    move-object/from16 v40, v1

    const-string v1, "streetAddress"

    invoke-direct {v0, v2, v1}, Lw40/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v1, Lw40/k;

    const-string v2, "sms-otp"

    move-object/from16 v41, v0

    const-string v0, "smsOTPCode"

    invoke-direct {v1, v2, v0}, Lw40/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v0, Lw40/k;

    const-string v2, "tel"

    move-object/from16 v42, v1

    const-string v1, "phoneNumber"

    invoke-direct {v0, v2, v1}, Lw40/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v1, Lw40/k;

    const-string v2, "tel-country-code"

    move-object/from16 v43, v0

    const-string v0, "phoneCountryCode"

    invoke-direct {v1, v2, v0}, Lw40/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v0, Lw40/k;

    const-string v2, "tel-national"

    move-object/from16 v44, v1

    const-string v1, "phoneNational"

    invoke-direct {v0, v2, v1}, Lw40/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v1, Lw40/k;

    const-string v2, "tel-device"

    move-object/from16 v45, v0

    const-string v0, "phoneNumberDevice"

    invoke-direct {v1, v2, v0}, Lw40/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v0, Lw40/k;

    const-string v2, "upi-vpa"

    move-object/from16 v46, v1

    const-string v1, "upiVirtualPaymentAddress"

    invoke-direct {v0, v2, v1}, Lw40/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v1, Lw40/k;

    const-string v2, "wifi-password"

    move-object/from16 v47, v0

    const-string v0, "wifiPassword"

    invoke-direct {v1, v2, v0}, Lw40/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v0, Lw40/k;

    const-string v2, "username"

    invoke-direct {v0, v2, v2}, Lw40/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v2, Lw40/k;

    move-object/from16 v48, v0

    const-string v0, "username-new"

    move-object/from16 v49, v1

    const-string v1, "newUsername"

    invoke-direct {v2, v0, v1}, Lw40/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    move-object/from16 v1, v16

    move-object/from16 v16, v17

    move-object/from16 v17, v19

    move-object/from16 v19, v21

    move-object/from16 v21, v23

    move-object/from16 v23, v25

    move-object/from16 v25, v27

    move-object/from16 v27, v29

    move-object/from16 v29, v31

    move-object/from16 v31, v33

    move-object/from16 v33, v35

    move-object/from16 v35, v37

    move-object/from16 v37, v39

    move-object/from16 v39, v41

    move-object/from16 v41, v43

    move-object/from16 v43, v45

    move-object/from16 v45, v47

    move-object/from16 v47, v48

    move-object/from16 v48, v2

    move-object/from16 v2, v18

    move-object/from16 v18, v20

    move-object/from16 v20, v22

    move-object/from16 v22, v24

    move-object/from16 v24, v26

    move-object/from16 v26, v28

    move-object/from16 v28, v30

    move-object/from16 v30, v32

    move-object/from16 v32, v34

    move-object/from16 v34, v36

    move-object/from16 v36, v38

    move-object/from16 v38, v40

    move-object/from16 v40, v42

    move-object/from16 v42, v44

    move-object/from16 v44, v46

    move-object/from16 v46, v49

    filled-new-array/range {v1 .. v48}, [Lw40/k;

    move-result-object v0

    invoke-static {v0}, Lx40/v;->W([Lw40/k;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lcom/facebook/react/views/textinput/ReactTextInputManager;->REACT_PROPS_AUTOFILL_HINTS_MAP:Ljava/util/Map;

    const/4 v0, 0x0

    new-array v0, v0, [Landroid/text/InputFilter;

    sput-object v0, Lcom/facebook/react/views/textinput/ReactTextInputManager;->EMPTY_FILTERS:[Landroid/text/InputFilter;

    const-string v0, "mTextSelectHandleRightRes"

    const-string v1, "mTextSelectHandleRes"

    const-string v2, "mTextSelectHandleLeftRes"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/facebook/react/views/textinput/ReactTextInputManager;->DRAWABLE_HANDLE_RESOURCES:[Ljava/lang/String;

    const-string v0, "mSelectHandleRight"

    const-string v1, "mSelectHandleCenter"

    const-string v2, "mSelectHandleLeft"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/facebook/react/views/textinput/ReactTextInputManager;->DRAWABLE_HANDLE_FIELDS:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/facebook/react/uimanager/BaseViewManager;-><init>()V

    return-void
.end method

.method public static synthetic a(Lcom/facebook/react/uimanager/k0;Ldr/f;Landroid/view/View;Z)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/facebook/react/views/textinput/ReactTextInputManager;->addEventEmitters$lambda$2(Lcom/facebook/react/uimanager/k0;Ldr/f;Landroid/view/View;Z)V

    return-void
.end method

.method public static final synthetic access$getTAG$cp()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/facebook/react/views/textinput/ReactTextInputManager;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method private static final addEventEmitters$lambda$2(Lcom/facebook/react/uimanager/k0;Ldr/f;Landroid/view/View;Z)V
    .locals 2

    iget p2, p0, Lcom/facebook/react/uimanager/k0;->e:I

    sget-object v0, Lcom/facebook/react/views/textinput/ReactTextInputManager;->Companion:Ldr/m;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p0}, Lcom/facebook/react/uimanager/s0;->f(Lcom/facebook/react/bridge/ReactContext;)Lcom/facebook/react/uimanager/events/EventDispatcher;

    move-result-object p0

    if-eqz p3, :cond_0

    new-instance p3, Lfr/j;

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const/16 v0, 0xf

    invoke-direct {p3, p2, p1, v0}, Lfr/j;-><init>(III)V

    invoke-interface {p0, p3}, Lcom/facebook/react/uimanager/events/EventDispatcher;->c(Lkq/f;)V

    return-void

    :cond_0
    new-instance p3, Lfr/j;

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    const/16 v1, 0xe

    invoke-direct {p3, p2, v0, v1}, Lfr/j;-><init>(III)V

    invoke-interface {p0, p3}, Lcom/facebook/react/uimanager/events/EventDispatcher;->c(Lkq/f;)V

    new-instance p3, Ldr/j;

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    invoke-virtual {p1}, Landroidx/appcompat/widget/b;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    invoke-direct {p3, p2, v0, p1, v1}, Ldr/j;-><init>(IILjava/io/Serializable;I)V

    invoke-interface {p0, p3}, Lcom/facebook/react/uimanager/events/EventDispatcher;->c(Lkq/f;)V

    return-void
.end method

.method private static final addEventEmitters$lambda$3(Ldr/f;Lcom/facebook/react/uimanager/k0;Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 8

    and-int/lit16 p2, p3, 0xff

    const/4 p4, 0x1

    if-nez p2, :cond_0

    if-nez p3, :cond_7

    :cond_0
    invoke-virtual {p0}, Ldr/f;->g()Z

    move-result p2

    invoke-virtual {p0}, Ldr/f;->l()Z

    move-result v0

    iget-object v1, p0, Ldr/f;->Q:Ljava/lang/String;

    const/4 v2, 0x0

    if-nez v1, :cond_2

    invoke-virtual {p0}, Ldr/f;->g()Z

    move-result v1

    if-nez v1, :cond_1

    move v1, p4

    goto :goto_0

    :cond_1
    move v1, v2

    goto :goto_0

    :cond_2
    const-string v3, "blurAndSubmit"

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    :goto_0
    if-eqz v0, :cond_3

    sget-object v3, Lcom/facebook/react/views/textinput/ReactTextInputManager;->Companion:Ldr/m;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1}, Lcom/facebook/react/uimanager/s0;->f(Lcom/facebook/react/bridge/ReactContext;)Lcom/facebook/react/uimanager/events/EventDispatcher;

    move-result-object v3

    new-instance v4, Ldr/j;

    iget p1, p1, Lcom/facebook/react/uimanager/k0;->e:I

    invoke-virtual {p0}, Landroid/view/View;->getId()I

    move-result v5

    invoke-virtual {p0}, Landroidx/appcompat/widget/b;->getText()Landroid/text/Editable;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x2

    invoke-direct {v4, p1, v5, v6, v7}, Ldr/j;-><init>(IILjava/io/Serializable;I)V

    invoke-interface {v3, v4}, Lcom/facebook/react/uimanager/events/EventDispatcher;->c(Lkq/f;)V

    :cond_3
    if-eqz v1, :cond_4

    invoke-virtual {p0}, Ldr/f;->f()V

    :cond_4
    if-nez v1, :cond_7

    if-nez v0, :cond_7

    if-nez p2, :cond_5

    goto :goto_1

    :cond_5
    const/4 p0, 0x5

    if-eq p3, p0, :cond_7

    const/4 p0, 0x7

    if-ne p3, p0, :cond_6

    goto :goto_1

    :cond_6
    return v2

    :cond_7
    :goto_1
    return p4
.end method

.method public static synthetic b(Ldr/f;Lcom/facebook/react/uimanager/k0;Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/facebook/react/views/textinput/ReactTextInputManager;->addEventEmitters$lambda$3(Ldr/f;Lcom/facebook/react/uimanager/k0;Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method private final getReactTextUpdate(Ljava/lang/String;I)Lbr/c;
    .locals 6

    new-instance v1, Landroid/text/SpannableStringBuilder;

    invoke-direct {v1}, Landroid/text/SpannableStringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    new-instance v0, Lbr/c;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v3, 0x0

    move v2, p2

    invoke-direct/range {v0 .. v5}, Lbr/c;-><init>(Landroid/text/Spannable;IIII)V

    return-object v0
.end method

.method private final varargs setAutofillHints(Ldr/f;[Ljava/lang/String;)V
    .locals 2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-ge v0, v1, :cond_0

    return-void

    :cond_0
    array-length v0, p2

    invoke-static {p2, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setAutofillHints([Ljava/lang/String;)V

    return-void
.end method

.method private final setImportantForAutofill(Ldr/f;I)V
    .locals 2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-ge v0, v1, :cond_0

    return-void

    :cond_0
    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setImportantForAutofill(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic addEventEmitters(Lcom/facebook/react/uimanager/k0;Landroid/view/View;)V
    .locals 0

    check-cast p2, Ldr/f;

    invoke-virtual {p0, p1, p2}, Lcom/facebook/react/views/textinput/ReactTextInputManager;->addEventEmitters(Lcom/facebook/react/uimanager/k0;Ldr/f;)V

    return-void
.end method

.method public addEventEmitters(Lcom/facebook/react/uimanager/k0;Ldr/f;)V
    .locals 2

    const-string v0, "reactContext"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "editText"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/facebook/react/views/textinput/ReactTextInputManager;->Companion:Ldr/m;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1}, Lcom/facebook/react/uimanager/s0;->f(Lcom/facebook/react/bridge/ReactContext;)Lcom/facebook/react/uimanager/events/EventDispatcher;

    move-result-object v0

    invoke-virtual {p2, v0}, Ldr/f;->setEventDispatcher(Lcom/facebook/react/uimanager/events/EventDispatcher;)V

    new-instance v0, Ldr/o;

    invoke-direct {v0, p1, p2}, Ldr/o;-><init>(Lcom/facebook/react/uimanager/k0;Ldr/f;)V

    invoke-virtual {p2, v0}, Ldr/f;->addTextChangedListener(Landroid/text/TextWatcher;)V

    new-instance v0, Ldr/k;

    invoke-direct {v0, p1, p2}, Ldr/k;-><init>(Lcom/facebook/react/uimanager/k0;Ldr/f;)V

    invoke-virtual {p2, v0}, Landroid/view/View;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    new-instance v0, Ldr/l;

    const/4 v1, 0x0

    invoke-direct {v0, p2, v1, p1}, Ldr/l;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    return-void
.end method

.method public bridge synthetic createShadowNodeInstance()Lcom/facebook/react/uimanager/c0;
    .locals 1

    invoke-virtual {p0}, Lcom/facebook/react/views/textinput/ReactTextInputManager;->createShadowNodeInstance()Lcom/facebook/react/uimanager/j;

    move-result-object v0

    return-object v0
.end method

.method public createShadowNodeInstance()Lcom/facebook/react/uimanager/j;
    .locals 1

    new-instance v0, Lcom/facebook/react/uimanager/j;

    invoke-direct {v0}, Lcom/facebook/react/uimanager/j;-><init>()V

    return-object v0
.end method

.method public final createShadowNodeInstance(Lbr/k;)Lcom/facebook/react/uimanager/j;
    .locals 0

    new-instance p1, Lcom/facebook/react/uimanager/j;

    invoke-direct {p1}, Lcom/facebook/react/uimanager/j;-><init>()V

    return-object p1
.end method

.method public bridge synthetic createViewInstance(Lcom/facebook/react/uimanager/k0;)Landroid/view/View;
    .locals 0

    invoke-virtual {p0, p1}, Lcom/facebook/react/views/textinput/ReactTextInputManager;->createViewInstance(Lcom/facebook/react/uimanager/k0;)Ldr/f;

    move-result-object p1

    return-object p1
.end method

.method public createViewInstance(Lcom/facebook/react/uimanager/k0;)Ldr/f;
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ldr/f;

    invoke-direct {v0, p1}, Ldr/f;-><init>(Lcom/facebook/react/uimanager/k0;)V

    invoke-virtual {v0}, Landroid/widget/TextView;->getInputType()I

    move-result p1

    const v1, -0x20001

    and-int/2addr p1, v1

    invoke-virtual {v0, p1}, Ldr/f;->setInputType(I)V

    const-string p1, "done"

    invoke-virtual {v0, p1}, Ldr/f;->setReturnKeyType(Ljava/lang/String;)V

    new-instance p1, Landroid/view/ViewGroup$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {p1, v1, v1}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {v0}, Lmods/rn/HakeRNHooks;->applyCustomFontToTextView(Landroid/widget/TextView;)V

    return-object v0
.end method

.method public getCommandsMap()Ljava/util/Map;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v1, Lw40/k;

    const-string v2, "focusTextInput"

    invoke-direct {v1, v2, v0}, Lw40/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v0, 0x2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v2, Lw40/k;

    const-string v3, "blurTextInput"

    invoke-direct {v2, v3, v0}, Lw40/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    filled-new-array {v1, v2}, [Lw40/k;

    move-result-object v0

    invoke-static {v0}, Lx40/v;->W([Lw40/k;)Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public getExportedCustomBubblingEventTypeConstants()Ljava/util/Map;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    invoke-super {p0}, Lcom/facebook/react/uimanager/BaseViewManager;->getExportedCustomBubblingEventTypeConstants()Ljava/util/Map;

    move-result-object v0

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    :cond_0
    new-instance v1, Lw40/k;

    const-string v2, "bubbled"

    const-string v3, "onSubmitEditing"

    invoke-direct {v1, v2, v3}, Lw40/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v3, Lw40/k;

    const-string v4, "captured"

    const-string v5, "onSubmitEditingCapture"

    invoke-direct {v3, v4, v5}, Lw40/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    filled-new-array {v1, v3}, [Lw40/k;

    move-result-object v1

    invoke-static {v1}, Lx40/v;->W([Lw40/k;)Ljava/util/Map;

    move-result-object v1

    new-instance v3, Lw40/k;

    const-string v5, "phasedRegistrationNames"

    invoke-direct {v3, v5, v1}, Lw40/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v3}, Lx40/v;->V(Lw40/k;)Ljava/util/Map;

    move-result-object v1

    new-instance v3, Lw40/k;

    const-string v6, "topSubmitEditing"

    invoke-direct {v3, v6, v1}, Lw40/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v1, Lw40/k;

    const-string v6, "onEndEditing"

    invoke-direct {v1, v2, v6}, Lw40/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v6, Lw40/k;

    const-string v7, "onEndEditingCapture"

    invoke-direct {v6, v4, v7}, Lw40/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    filled-new-array {v1, v6}, [Lw40/k;

    move-result-object v1

    invoke-static {v1}, Lx40/v;->W([Lw40/k;)Ljava/util/Map;

    move-result-object v1

    new-instance v6, Lw40/k;

    invoke-direct {v6, v5, v1}, Lw40/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v6}, Lx40/v;->V(Lw40/k;)Ljava/util/Map;

    move-result-object v1

    new-instance v6, Lw40/k;

    const-string v7, "topEndEditing"

    invoke-direct {v6, v7, v1}, Lw40/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v1, Lw40/k;

    const-string v7, "onKeyPress"

    invoke-direct {v1, v2, v7}, Lw40/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v2, Lw40/k;

    const-string v7, "onKeyPressCapture"

    invoke-direct {v2, v4, v7}, Lw40/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    filled-new-array {v1, v2}, [Lw40/k;

    move-result-object v1

    invoke-static {v1}, Lx40/v;->W([Lw40/k;)Ljava/util/Map;

    move-result-object v1

    new-instance v2, Lw40/k;

    invoke-direct {v2, v5, v1}, Lw40/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v2}, Lx40/v;->V(Lw40/k;)Ljava/util/Map;

    move-result-object v1

    new-instance v2, Lw40/k;

    const-string v4, "topKeyPress"

    invoke-direct {v2, v4, v1}, Lw40/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    filled-new-array {v3, v6, v2}, [Lw40/k;

    move-result-object v1

    invoke-static {v1}, Lx40/v;->W([Lw40/k;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    return-object v0
.end method

.method public getExportedCustomDirectEventTypeConstants()Ljava/util/Map;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    invoke-super {p0}, Lcom/facebook/react/uimanager/BaseViewManager;->getExportedCustomDirectEventTypeConstants()Ljava/util/Map;

    move-result-object v0

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    :cond_0
    sget-object v1, Lyq/h0;->d:Laz/f;

    sget-object v2, Lyq/h0;->v:Lyq/h0;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2}, Laz/f;->g(Lyq/h0;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "registrationName"

    const-string v3, "onScroll"

    invoke-static {v2, v3}, Landroid/support/v4/media/session/a;->r(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    new-instance v3, Lw40/k;

    invoke-direct {v3, v1, v2}, Lw40/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v3}, Lx40/v;->V(Lw40/k;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    return-object v0
.end method

.method public getExportedViewConstants()Ljava/util/Map;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v1, Lw40/k;

    const-string v2, "none"

    invoke-direct {v1, v2, v0}, Lw40/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v0, 0x1000

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v2, Lw40/k;

    const-string v3, "characters"

    invoke-direct {v2, v3, v0}, Lw40/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v0, 0x2000

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v3, Lw40/k;

    const-string v4, "words"

    invoke-direct {v3, v4, v0}, Lw40/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v0, 0x4000

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v4, Lw40/k;

    const-string v5, "sentences"

    invoke-direct {v4, v5, v0}, Lw40/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    filled-new-array {v1, v2, v3, v4}, [Lw40/k;

    move-result-object v0

    invoke-static {v0}, Lx40/v;->W([Lw40/k;)Ljava/util/Map;

    move-result-object v0

    new-instance v1, Lw40/k;

    const-string v2, "AutoCapitalizationType"

    invoke-direct {v1, v2, v0}, Lw40/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v1}, Lx40/v;->V(Lw40/k;)Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    const-string v0, "AndroidTextInput"

    return-object v0
.end method

.method public final getReactTextUpdate(Ldr/f;Lcom/facebook/react/uimanager/e0;Lto/d;)Ljava/lang/Object;
    .locals 17

    move-object/from16 v0, p2

    move-object/from16 v1, p3

    const-string v2, "view"

    move-object/from16 v3, p1

    invoke-static {v3, v2}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "props"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, v0, Lcom/facebook/react/uimanager/e0;->a:Lcom/facebook/react/bridge/ReadableMap;

    const-string v2, "state"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v1}, Lto/d;->getCount()I

    move-result v2

    if-nez v2, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    const/4 v2, 0x0

    invoke-interface {v1, v2}, Lto/d;->S(I)Lto/d;

    move-result-object v4

    const/4 v5, 0x1

    invoke-interface {v1, v5}, Lto/d;->S(I)Lto/d;

    move-result-object v6

    sget-object v7, Lbr/r;->a:Lav/h0;

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v7

    const-string v8, "getAssets(...)"

    invoke-static {v7, v8}, Lkotlin/jvm/internal/k;->h(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v8, p0

    iget-object v9, v8, Lcom/facebook/react/views/textinput/ReactTextInputManager;->reactTextViewManagerCallback:Lbr/k;

    invoke-static {v7, v4, v9}, Lbr/r;->i(Landroid/content/res/AssetManager;Lto/d;Lbr/k;)Landroid/text/Spannable;

    move-result-object v11

    const/4 v7, 0x2

    invoke-interface {v6, v7}, Lto/d;->getString(I)Ljava/lang/String;

    move-result-object v6

    const-string v9, "simple"

    invoke-virtual {v6, v9}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_1

    move v14, v2

    goto :goto_0

    :cond_1
    const-string v9, "balanced"

    invoke-virtual {v6, v9}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    move v14, v7

    goto :goto_0

    :cond_2
    move v14, v5

    :goto_0
    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v7, 0x1a

    if-ge v6, v7, :cond_3

    move v9, v2

    goto :goto_1

    :cond_3
    invoke-virtual {v3}, Landroid/widget/EditText;->getJustificationMode()I

    move-result v9

    :goto_1
    const/4 v10, 0x3

    invoke-interface {v1, v10}, Lto/d;->getInt(I)I

    move-result v12

    invoke-static {v4}, Lbr/r;->m(Lto/d;)Z

    move-result v1

    invoke-virtual {v3}, Ldr/f;->getGravityHorizontal$ReactAndroid_release()I

    move-result v3

    const-string v4, "textAlign"

    invoke-interface {v0, v4}, Lcom/facebook/react/bridge/ReadableMap;->hasKey(Ljava/lang/String;)Z

    move-result v13

    const-string v15, "justify"

    if-nez v13, :cond_4

    move v13, v3

    goto :goto_4

    :cond_4
    invoke-interface {v0, v4}, Lcom/facebook/react/bridge/ReadableMap;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_9

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v13

    const/16 v16, 0x5

    sparse-switch v13, :sswitch_data_0

    goto :goto_3

    :sswitch_0
    const-string v13, "right"

    invoke-virtual {v3, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_5

    goto :goto_3

    :cond_5
    if-eqz v1, :cond_7

    :cond_6
    move v13, v10

    goto :goto_4

    :cond_7
    :goto_2
    move/from16 v13, v16

    goto :goto_4

    :sswitch_1
    const-string v13, "left"

    invoke-virtual {v3, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_8

    goto :goto_3

    :cond_8
    if-eqz v1, :cond_6

    goto :goto_2

    :sswitch_2
    const-string v1, "auto"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_9

    goto :goto_3

    :sswitch_3
    invoke-virtual {v3, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    goto :goto_3

    :sswitch_4
    const-string v1, "center"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a

    :goto_3
    const-string v1, "Invalid textAlign: "

    invoke-virtual {v1, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "ReactNative"

    invoke-static {v3, v1}, Lam/a;->r(Ljava/lang/String;Ljava/lang/String;)V

    :cond_9
    move v13, v2

    goto :goto_4

    :cond_a
    move v13, v5

    :goto_4
    invoke-interface {v0, v4}, Lcom/facebook/react/bridge/ReadableMap;->hasKey(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_b

    move v15, v9

    goto :goto_5

    :cond_b
    invoke-interface {v0, v4}, Lcom/facebook/react/bridge/ReadableMap;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v15, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    if-lt v6, v7, :cond_c

    move v15, v5

    goto :goto_5

    :cond_c
    move v15, v2

    :goto_5
    new-instance v10, Lbr/c;

    invoke-direct/range {v10 .. v15}, Lbr/c;-><init>(Landroid/text/Spannable;IIII)V

    return-object v10

    :sswitch_data_0
    .sparse-switch
        -0x514d33ab -> :sswitch_4
        -0x4a799570 -> :sswitch_3
        0x2dddaf -> :sswitch_2
        0x32a007 -> :sswitch_1
        0x677c21c -> :sswitch_0
    .end sparse-switch
.end method

.method public final getReactTextViewManagerCallback()Lbr/k;
    .locals 1

    iget-object v0, p0, Lcom/facebook/react/views/textinput/ReactTextInputManager;->reactTextViewManagerCallback:Lbr/k;

    return-object v0
.end method

.method public getShadowNodeClass()Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "+",
            "Lcom/facebook/react/uimanager/j;",
            ">;"
        }
    .end annotation

    const-class v0, Lcom/facebook/react/uimanager/j;

    return-object v0
.end method

.method public bridge synthetic onAfterUpdateTransaction(Landroid/view/View;)V
    .locals 0

    check-cast p1, Ldr/f;

    invoke-virtual {p0, p1}, Lcom/facebook/react/views/textinput/ReactTextInputManager;->onAfterUpdateTransaction(Ldr/f;)V

    return-void
.end method

.method public onAfterUpdateTransaction(Ldr/f;)V
    .locals 8

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-super {p0, p1}, Lcom/facebook/react/uimanager/BaseViewManager;->onAfterUpdateTransaction(Landroid/view/View;)V

    iget-boolean v0, p1, Ldr/f;->d0:Z

    const/4 v1, 0x1

    if-nez v0, :cond_0

    goto :goto_2

    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p1, Ldr/f;->d0:Z

    invoke-virtual {p1}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v2

    iget v3, p1, Ldr/f;->g0:I

    iget v4, p1, Ldr/f;->f0:I

    iget-object v5, p1, Ldr/f;->e0:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v6

    const-string v7, "getAssets(...)"

    invoke-static {v6, v7}, Lkotlin/jvm/internal/k;->h(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v2, v3, v4, v5, v6}, Lay/p;->D(Landroid/graphics/Typeface;IILjava/lang/String;Landroid/content/res/AssetManager;)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-static {p1}, Lmods/rn/HakeRNHooks;->applyCustomFontToTextView(Landroid/widget/TextView;)V

    iget v2, p1, Ldr/f;->g0:I

    const/4 v3, -0x1

    if-ne v2, v3, :cond_1

    iget v2, p1, Ldr/f;->f0:I

    if-ne v2, v3, :cond_1

    iget-object v2, p1, Ldr/f;->e0:Ljava/lang/String;

    if-nez v2, :cond_1

    invoke-virtual {p1}, Landroid/widget/TextView;->getFontFeatureSettings()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_2

    :cond_1
    move v0, v1

    :cond_2
    if-eqz v0, :cond_3

    invoke-virtual {p1}, Landroid/widget/TextView;->getPaintFlags()I

    move-result v2

    or-int/lit16 v2, v2, 0x80

    goto :goto_0

    :cond_3
    invoke-virtual {p1}, Landroid/widget/TextView;->getPaintFlags()I

    move-result v2

    and-int/lit16 v2, v2, -0x81

    :goto_0
    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setPaintFlags(I)V

    if-eqz v0, :cond_4

    invoke-virtual {p1}, Landroid/widget/TextView;->getPaintFlags()I

    move-result v0

    or-int/lit8 v0, v0, 0x40

    goto :goto_1

    :cond_4
    invoke-virtual {p1}, Landroid/widget/TextView;->getPaintFlags()I

    move-result v0

    and-int/lit8 v0, v0, -0x41

    :goto_1
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setPaintFlags(I)V

    :goto_2
    sget-object v0, Lcom/facebook/react/views/textinput/ReactTextInputManager;->Companion:Ldr/m;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1}, Ldr/f;->getStagedAutoCapitalize$ReactAndroid_release()I

    move-result v0

    invoke-virtual {p1}, Ldr/f;->getStagedInputType()I

    move-result v2

    and-int/lit8 v2, v2, 0xf

    if-ne v2, v1, :cond_5

    invoke-virtual {p1}, Ldr/f;->getStagedInputType()I

    move-result v1

    and-int/lit16 v1, v1, -0x7001

    or-int/2addr v0, v1

    goto :goto_3

    :cond_5
    invoke-virtual {p1}, Ldr/f;->getStagedInputType()I

    move-result v0

    and-int/lit16 v0, v0, -0x4001

    :goto_3
    invoke-virtual {p1}, Ldr/f;->getStagedInputType()I

    move-result v1

    if-eq v1, v0, :cond_6

    invoke-virtual {p1, v0}, Ldr/f;->setStagedInputType(I)V

    :cond_6
    invoke-virtual {p1}, Landroid/widget/TextView;->getInputType()I

    move-result v0

    iget v1, p1, Ldr/f;->O:I

    if-eq v0, v1, :cond_7

    invoke-virtual {p1}, Landroid/widget/TextView;->getSelectionStart()I

    move-result v0

    invoke-virtual {p1}, Landroid/widget/TextView;->getSelectionEnd()I

    move-result v1

    iget v2, p1, Ldr/f;->O:I

    invoke-virtual {p1, v2}, Ldr/f;->setInputType(I)V

    invoke-virtual {p1, v0, v1}, Ldr/f;->h(II)V

    :cond_7
    return-void
.end method

.method public bridge synthetic receiveCommand(Landroid/view/View;ILcom/facebook/react/bridge/ReadableArray;)V
    .locals 0

    check-cast p1, Ldr/f;

    invoke-virtual {p0, p1, p2, p3}, Lcom/facebook/react/views/textinput/ReactTextInputManager;->receiveCommand(Ldr/f;ILcom/facebook/react/bridge/ReadableArray;)V

    return-void
.end method

.method public bridge synthetic receiveCommand(Landroid/view/View;Ljava/lang/String;Lcom/facebook/react/bridge/ReadableArray;)V
    .locals 0

    check-cast p1, Ldr/f;

    invoke-virtual {p0, p1, p2, p3}, Lcom/facebook/react/views/textinput/ReactTextInputManager;->receiveCommand(Ldr/f;Ljava/lang/String;Lcom/facebook/react/bridge/ReadableArray;)V

    return-void
.end method

.method public receiveCommand(Ldr/f;ILcom/facebook/react/bridge/ReadableArray;)V
    .locals 1
    .annotation runtime Lw40/c;
    .end annotation

    const-string v0, "reactEditText"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x1

    if-eq p2, v0, :cond_2

    const/4 v0, 0x2

    if-eq p2, v0, :cond_1

    const/4 v0, 0x4

    if-eq p2, v0, :cond_0

    return-void

    :cond_0
    const-string p2, "setTextAndSelection"

    invoke-virtual {p0, p1, p2, p3}, Lcom/facebook/react/views/textinput/ReactTextInputManager;->receiveCommand(Ldr/f;Ljava/lang/String;Lcom/facebook/react/bridge/ReadableArray;)V

    return-void

    :cond_1
    const-string p2, "blur"

    invoke-virtual {p0, p1, p2, p3}, Lcom/facebook/react/views/textinput/ReactTextInputManager;->receiveCommand(Ldr/f;Ljava/lang/String;Lcom/facebook/react/bridge/ReadableArray;)V

    return-void

    :cond_2
    const-string p2, "focus"

    invoke-virtual {p0, p1, p2, p3}, Lcom/facebook/react/views/textinput/ReactTextInputManager;->receiveCommand(Ldr/f;Ljava/lang/String;Lcom/facebook/react/bridge/ReadableArray;)V

    return-void
.end method

.method public receiveCommand(Ldr/f;Ljava/lang/String;Lcom/facebook/react/bridge/ReadableArray;)V
    .locals 5

    const-string v0, "reactEditText"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "commandId"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string p3, "focusTextInput"

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_5

    goto/16 :goto_0

    :sswitch_1
    const-string v0, "setTextAndSelection"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_0

    goto :goto_0

    :cond_0
    if-eqz p3, :cond_4

    const/4 p2, 0x0

    invoke-interface {p3, p2}, Lcom/facebook/react/bridge/ReadableArray;->getInt(I)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v2, 0x2

    invoke-interface {p3, v2}, Lcom/facebook/react/bridge/ReadableArray;->getInt(I)I

    move-result v2

    const/4 v3, 0x3

    invoke-interface {p3, v3}, Lcom/facebook/react/bridge/ReadableArray;->getInt(I)I

    move-result v3

    if-ne v3, v1, :cond_2

    move v3, v2

    :cond_2
    const/4 v1, 0x1

    invoke-interface {p3, v1}, Lcom/facebook/react/bridge/ReadableArray;->isNull(I)Z

    move-result v4

    if-nez v4, :cond_3

    invoke-interface {p3, v1}, Lcom/facebook/react/bridge/ReadableArray;->getString(I)Ljava/lang/String;

    move-result-object p3

    invoke-direct {p0, p3, v0}, Lcom/facebook/react/views/textinput/ReactTextInputManager;->getReactTextUpdate(Ljava/lang/String;I)Lbr/c;

    move-result-object p3

    const-string v4, "reactTextUpdate"

    invoke-static {p3, v4}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    iput-boolean v1, p1, Ldr/f;->J:Z

    invoke-virtual {p1, p3}, Ldr/f;->i(Lbr/c;)V

    iput-boolean p2, p1, Ldr/f;->J:Z

    :cond_3
    iget p2, p1, Ldr/f;->M:I

    if-lt v0, p2, :cond_6

    invoke-virtual {p1, v2, v3}, Ldr/f;->h(II)V

    return-void

    :cond_4
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Required value was null."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :sswitch_2
    const-string p3, "focus"

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_5

    goto :goto_0

    :cond_5
    invoke-virtual {p1}, Ldr/f;->k()Z

    return-void

    :sswitch_3
    const-string p3, "blur"

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_7

    goto :goto_0

    :sswitch_4
    const-string p3, "blurTextInput"

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_7

    :cond_6
    :goto_0
    return-void

    :cond_7
    invoke-virtual {p1}, Ldr/f;->f()V

    return-void

    :sswitch_data_0
    .sparse-switch
        -0x654a360a -> :sswitch_4
        0x2e3067 -> :sswitch_3
        0x5d154d8 -> :sswitch_2
        0x550e73c4 -> :sswitch_1
        0x64c614a5 -> :sswitch_0
    .end sparse-switch
.end method

.method public final setAcceptDragAndDropTypes(Ldr/f;Lcom/facebook/react/bridge/ReadableArray;)V
    .locals 4
    .annotation runtime Liq/a;
        name = "acceptDragAndDropTypes"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    if-nez p2, :cond_0

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Ldr/f;->setDragAndDropFilter(Ljava/util/List;)V

    return-void

    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p2}, Lcom/facebook/react/bridge/ReadableArray;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    invoke-interface {p2, v2}, Lcom/facebook/react/bridge/ReadableArray;->getString(I)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_1

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    invoke-virtual {p1, v0}, Ldr/f;->setDragAndDropFilter(Ljava/util/List;)V

    return-void
.end method

.method public final setAllowFontScaling(Ldr/f;Z)V
    .locals 1
    .annotation runtime Liq/a;
        defaultBoolean = true
        name = "allowFontScaling"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ldr/f;->setAllowFontScaling(Z)V

    return-void
.end method

.method public final setAutoCapitalize(Ldr/f;Lcom/facebook/react/bridge/Dynamic;)V
    .locals 3
    .annotation runtime Liq/a;
        name = "autoCapitalize"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "autoCapitalize"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p2}, Lcom/facebook/react/bridge/Dynamic;->getType()Lcom/facebook/react/bridge/ReadableType;

    move-result-object v0

    sget-object v1, Lcom/facebook/react/bridge/ReadableType;->Number:Lcom/facebook/react/bridge/ReadableType;

    if-ne v0, v1, :cond_0

    invoke-interface {p2}, Lcom/facebook/react/bridge/Dynamic;->asInt()I

    move-result p2

    goto :goto_1

    :cond_0
    invoke-interface {p2}, Lcom/facebook/react/bridge/Dynamic;->getType()Lcom/facebook/react/bridge/ReadableType;

    move-result-object v0

    sget-object v1, Lcom/facebook/react/bridge/ReadableType;->String:Lcom/facebook/react/bridge/ReadableType;

    const/16 v2, 0x4000

    if-ne v0, v1, :cond_2

    invoke-interface {p2}, Lcom/facebook/react/bridge/Dynamic;->asString()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_2

    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v0, "characters"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_1

    goto :goto_0

    :cond_1
    const/16 p2, 0x1000

    goto :goto_1

    :sswitch_1
    const-string v0, "sentences"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    :cond_2
    :goto_0
    move p2, v2

    goto :goto_1

    :sswitch_2
    const-string v0, "words"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_3

    goto :goto_0

    :cond_3
    const/16 p2, 0x2000

    goto :goto_1

    :sswitch_3
    const-string v0, "none"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2

    const/4 p2, 0x0

    :goto_1
    invoke-virtual {p1, p2}, Ldr/f;->setStagedAutoCapitalize$ReactAndroid_release(I)V

    return-void

    :sswitch_data_0
    .sparse-switch
        0x33af38 -> :sswitch_3
        0x6c11aa9 -> :sswitch_2
        0x1d36f670 -> :sswitch_1
        0x4a3baa6a -> :sswitch_0
    .end sparse-switch
.end method

.method public final setAutoCorrect(Ldr/f;Ljava/lang/Boolean;)V
    .locals 2
    .annotation runtime Liq/a;
        name = "autoCorrect"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/facebook/react/views/textinput/ReactTextInputManager;->Companion:Ldr/m;

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {p2, v1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const p2, 0x8000

    goto :goto_0

    :cond_0
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {p2, v1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    const/high16 p2, 0x80000

    goto :goto_0

    :cond_1
    const/4 p2, 0x0

    :goto_0
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const v0, 0x88000

    invoke-static {p1, v0, p2}, Ldr/m;->c(Ldr/f;II)V

    return-void
.end method

.method public final setAutoFocus(Ldr/f;Z)V
    .locals 1
    .annotation runtime Liq/a;
        defaultBoolean = false
        name = "autoFocus"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ldr/f;->setAutoFocus(Z)V

    return-void
.end method

.method public final setBorderColor(Ldr/f;ILjava/lang/Integer;)V
    .locals 0
    .annotation runtime Liq/b;
        customType = "Color"
        names = {
            "borderColor",
            "borderLeftColor",
            "borderRightColor",
            "borderTopColor",
            "borderBottomColor"
        }
    .end annotation

    const-string p2, "view"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object p2, Llq/h0;->e:Llq/v;

    invoke-static {p1, p2, p3}, Lcom/facebook/imagepipeline/nativecode/c;->f0(Landroid/view/View;Llq/h0;Ljava/lang/Integer;)V

    return-void
.end method

.method public final setBorderRadius(Ldr/f;IF)V
    .locals 2
    .annotation runtime Liq/b;
        defaultFloat = NaNf
        names = {
            "borderRadius",
            "borderTopLeftRadius",
            "borderTopRightRadius",
            "borderBottomRightRadius",
            "borderBottomLeftRadius"
        }
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p3}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p3, 0x0

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/facebook/react/uimanager/l;

    sget-object v1, Lcom/facebook/react/uimanager/m;->d:Lcom/facebook/react/uimanager/m;

    invoke-direct {v0, p3, v1}, Lcom/facebook/react/uimanager/l;-><init>(FLcom/facebook/react/uimanager/m;)V

    move-object p3, v0

    :goto_0
    sget-object v0, Llq/i;->P:Le50/a;

    invoke-virtual {v0, p2}, Le50/a;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Llq/i;

    invoke-static {p1, p2, p3}, Lcom/facebook/imagepipeline/nativecode/c;->g0(Landroid/view/View;Llq/i;Lcom/facebook/react/uimanager/l;)V

    return-void
.end method

.method public final setBorderStyle(Ldr/f;Ljava/lang/String;)V
    .locals 1
    .annotation runtime Liq/a;
        name = "borderStyle"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p2, :cond_0

    sget-object v0, Llq/k;->d:Lul/c;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p2}, Lul/c;->g(Ljava/lang/String;)Llq/k;

    move-result-object p2

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    invoke-static {p1, p2}, Lcom/facebook/imagepipeline/nativecode/c;->h0(Landroid/view/View;Llq/k;)V

    return-void
.end method

.method public final setBorderWidth(Ldr/f;IF)V
    .locals 1
    .annotation runtime Liq/b;
        defaultFloat = NaNf
        names = {
            "borderWidth",
            "borderLeftWidth",
            "borderRightWidth",
            "borderTopWidth",
            "borderBottomWidth"
        }
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Llq/h0;->P:Le50/a;

    invoke-virtual {v0, p2}, Le50/a;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Llq/h0;

    invoke-static {p3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p3

    invoke-static {p1, p2, p3}, Lcom/facebook/imagepipeline/nativecode/c;->i0(Landroid/view/View;Llq/h0;Ljava/lang/Float;)V

    return-void
.end method

.method public final setCaretHidden(Ldr/f;Z)V
    .locals 2
    .annotation runtime Liq/a;
        defaultBoolean = false
        name = "caretHidden"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Ldr/f;->getStagedInputType()I

    move-result v0

    const/16 v1, 0x20

    if-ne v0, v1, :cond_0

    sget-object v0, Lcom/facebook/react/views/textinput/ReactTextInputManager;->Companion:Ldr/m;

    invoke-static {v0}, Ldr/m;->b(Ldr/m;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    xor-int/lit8 p2, p2, 0x1

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setCursorVisible(Z)V

    return-void
.end method

.method public final setColor(Ldr/f;Ljava/lang/Integer;)V
    .locals 2
    .annotation runtime Liq/a;
        customType = "Color"
        name = "color"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    if-nez p2, :cond_2

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    const-string v0, "getContext(...)"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/k;->h(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p2

    const v0, 0x1010098

    filled-new-array {v0}, [I

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/content/res/Resources$Theme;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;

    move-result-object p2

    const-string v0, "obtainStyledAttributes(...)"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/k;->h(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Landroid/content/res/TypedArray;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object p2

    if-eqz p2, :cond_0

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    return-void

    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    sget-object p2, Lcom/facebook/react/views/textinput/ReactTextInputManager;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/IllegalStateException;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_1
    const-string p1, "null"

    :goto_0
    const-string v1, "Could not get default text color from View Context: "

    invoke-static {v1, p1}, Landroid/support/v4/media/session/a;->j(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    invoke-static {p2, v0}, Lcom/facebook/react/bridge/ReactSoftExceptionLogger;->logSoftException(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void

    :cond_2
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method

.method public final setContextMenuHidden(Ldr/f;Z)V
    .locals 1
    .annotation runtime Liq/a;
        defaultBoolean = false
        name = "contextMenuHidden"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ldr/f;->setContextMenuHidden(Z)V

    return-void
.end method

.method public final setCursorColor(Ldr/f;Ljava/lang/Integer;)V
    .locals 4
    .annotation runtime Liq/a;
        customType = "Color"
        name = "cursorColor"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-lt v0, v1, :cond_1

    invoke-virtual {p1}, Landroid/widget/EditText;->getTextCursorDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_8

    if-eqz p2, :cond_0

    new-instance v1, Landroid/graphics/BlendModeColorFilter;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-static {}, Lr1/n;->k()Landroid/graphics/BlendMode;

    move-result-object v1

    new-instance v2, Landroid/graphics/BlendModeColorFilter;

    invoke-direct {v2, p2, v1}, Landroid/graphics/BlendModeColorFilter;-><init>(ILandroid/graphics/BlendMode;)V

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->clearColorFilter()V

    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setTextCursorDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void

    :cond_1
    const/16 v1, 0x1c

    if-ne v0, v1, :cond_2

    goto :goto_3

    :cond_2
    :try_start_0
    const-class v0, Ldr/f;

    const-string v1, "mCursorDrawableRes"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    invoke-virtual {v0, p1}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v0

    if-nez v0, :cond_3

    goto :goto_3

    :cond_3
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :cond_4
    const/4 v0, 0x0

    :goto_1
    const-string v2, "Required value was null."

    if-eqz v0, :cond_7

    if-eqz p2, :cond_5

    :try_start_1
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    sget-object v3, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v0, p2, v3}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    goto :goto_2

    :cond_5
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->clearColorFilter()V

    :goto_2
    const-class p2, Landroid/widget/TextView;

    const-string v3, "mEditor"

    invoke-virtual {p2, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p2

    invoke-virtual {p2, v1}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    invoke-virtual {p2, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_6

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    const-string v2, "mCursorDrawable"

    invoke-virtual {p2, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p2

    invoke-virtual {p2, v1}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    filled-new-array {v0, v0}, [Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p2, p1, v0}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void

    :cond_6
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_7
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    :cond_8
    :goto_3
    return-void
.end method

.method public final setDisableFullscreenUI(Ldr/f;Z)V
    .locals 1
    .annotation runtime Liq/a;
        defaultBoolean = false
        name = "disableFullscreenUI"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ldr/f;->setDisableFullscreenUI(Z)V

    return-void
.end method

.method public final setEditable(Ldr/f;Z)V
    .locals 1
    .annotation runtime Liq/a;
        defaultBoolean = true
        name = "editable"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->setEnabled(Z)V

    return-void
.end method

.method public final setFontFamily(Ldr/f;Ljava/lang/String;)V
    .locals 1
    .annotation runtime Liq/a;
        name = "fontFamily"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ldr/f;->setFontFamily(Ljava/lang/String;)V

    return-void
.end method

.method public final setFontSize(Ldr/f;F)V
    .locals 1
    .annotation runtime Liq/a;
        defaultFloat = 14.0f
        name = "fontSize"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ldr/f;->setFontSize(F)V

    return-void
.end method

.method public final setFontStyle(Ldr/f;Ljava/lang/String;)V
    .locals 1
    .annotation runtime Liq/a;
        name = "fontStyle"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ldr/f;->setFontStyle(Ljava/lang/String;)V

    return-void
.end method

.method public final setFontVariant(Ldr/f;Lcom/facebook/react/bridge/ReadableArray;)V
    .locals 1
    .annotation runtime Liq/a;
        name = "fontVariant"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p2}, Lay/p;->s0(Lcom/facebook/react/bridge/ReadableArray;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ldr/f;->setFontFeatureSettings(Ljava/lang/String;)V

    return-void
.end method

.method public final setFontWeight(Ldr/f;Ljava/lang/String;)V
    .locals 1
    .annotation runtime Liq/a;
        name = "fontWeight"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ldr/f;->setFontWeight(Ljava/lang/String;)V

    return-void
.end method

.method public final setImportantForAutofill(Ldr/f;Ljava/lang/String;)V
    .locals 2
    .annotation runtime Liq/a;
        name = "importantForAutofill"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p2, :cond_8

    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/16 v1, 0xdc1

    if-eq v0, v1, :cond_6

    const v1, 0x1d2e7

    if-eq v0, v1, :cond_4

    const v1, 0x66bccc7d

    if-eq v0, v1, :cond_2

    const v1, 0x6d01d423

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "yesExcludeDescendants"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_1

    goto :goto_0

    :cond_1
    const/4 p2, 0x4

    goto :goto_1

    :cond_2
    const-string v0, "noExcludeDescendants"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_3

    goto :goto_0

    :cond_3
    const/16 p2, 0x8

    goto :goto_1

    :cond_4
    const-string v0, "yes"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_5

    goto :goto_0

    :cond_5
    const/4 p2, 0x1

    goto :goto_1

    :cond_6
    const-string v0, "no"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_7

    goto :goto_0

    :cond_7
    const/4 p2, 0x2

    goto :goto_1

    :cond_8
    :goto_0
    const/4 p2, 0x0

    :goto_1
    invoke-direct {p0, p1, p2}, Lcom/facebook/react/views/textinput/ReactTextInputManager;->setImportantForAutofill(Ldr/f;I)V

    return-void
.end method

.method public final setIncludeFontPadding(Ldr/f;Z)V
    .locals 1
    .annotation runtime Liq/a;
        defaultBoolean = true
        name = "includeFontPadding"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    return-void
.end method

.method public final setInlineImageLeft(Ldr/f;Ljava/lang/String;)V
    .locals 2
    .annotation runtime Liq/a;
        name = "inlineImageLeft"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "getContext(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->h(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0, p2}, Luq/b;->b(Landroid/content/Context;Ljava/lang/String;)I

    move-result p2

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0, v0, v0}, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(IIII)V

    return-void
.end method

.method public final setInlineImagePadding(Ldr/f;I)V
    .locals 1
    .annotation runtime Liq/a;
        name = "inlineImagePadding"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    return-void
.end method

.method public final setKeyboardType(Ldr/f;Ljava/lang/String;)V
    .locals 2
    .annotation runtime Liq/a;
        name = "keyboardType"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "numeric"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 p2, 0x3002

    goto :goto_0

    :cond_0
    const-string v0, "number-pad"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 p2, 0x2

    goto :goto_0

    :cond_1
    const-string v0, "decimal-pad"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/16 p2, 0x2002

    goto :goto_0

    :cond_2
    const-string v0, "email-address"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    sget-object p2, Lcom/facebook/react/views/textinput/ReactTextInputManager;->Companion:Ldr/m;

    invoke-static {p2}, Ldr/m;->b(Ldr/m;)Z

    move-result p2

    if-eqz p2, :cond_3

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setCursorVisible(Z)V

    :cond_3
    const/16 p2, 0x21

    goto :goto_0

    :cond_4
    const-string v0, "phone-pad"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    const/4 p2, 0x3

    goto :goto_0

    :cond_5
    const-string v0, "visible-password"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    const/16 p2, 0x90

    goto :goto_0

    :cond_6
    const-string v0, "url"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_7

    const/16 p2, 0x10

    goto :goto_0

    :cond_7
    const/4 p2, 0x1

    :goto_0
    sget-object v0, Lcom/facebook/react/views/textinput/ReactTextInputManager;->Companion:Ldr/m;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/16 v1, 0xf

    invoke-static {p1, v1, p2}, Ldr/m;->c(Ldr/f;II)V

    invoke-static {v0, p1}, Ldr/m;->a(Ldr/m;Ldr/f;)V

    return-void
.end method

.method public final setLetterSpacing(Ldr/f;F)V
    .locals 1
    .annotation runtime Liq/a;
        defaultFloat = 0.0f
        name = "letterSpacing"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ldr/f;->setLetterSpacingPt(F)V

    return-void
.end method

.method public final setLineHeight(Ldr/f;I)V
    .locals 1
    .annotation runtime Liq/a;
        defaultFloat = 0.0f
        name = "lineHeight"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ldr/f;->setLineHeight(I)V

    return-void
.end method

.method public final setMaxFontSizeMultiplier(Ldr/f;F)V
    .locals 1
    .annotation runtime Liq/a;
        defaultFloat = NaNf
        name = "maxFontSizeMultiplier"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ldr/f;->setMaxFontSizeMultiplier(F)V

    return-void
.end method

.method public final setMaxLength(Ldr/f;Ljava/lang/Integer;)V
    .locals 7
    .annotation runtime Liq/a;
        name = "maxLength"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/widget/TextView;->getFilters()[Landroid/text/InputFilter;

    move-result-object v0

    sget-object v1, Lcom/facebook/react/views/textinput/ReactTextInputManager;->EMPTY_FILTERS:[Landroid/text/InputFilter;

    const/4 v2, 0x0

    if-nez p2, :cond_4

    invoke-static {v0}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;)V

    array-length p2, v0

    if-nez p2, :cond_0

    goto :goto_1

    :cond_0
    new-instance p2, Ljava/util/LinkedList;

    invoke-direct {p2}, Ljava/util/LinkedList;-><init>()V

    invoke-static {v0}, Lkotlin/jvm/internal/k;->n([Ljava/lang/Object;)Landroidx/core/view/m1;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-virtual {v0}, Landroidx/core/view/m1;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-virtual {v0}, Landroidx/core/view/m1;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/text/InputFilter;

    instance-of v4, v3, Landroid/text/InputFilter$LengthFilter;

    if-nez v4, :cond_1

    invoke-virtual {p2, v3}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    invoke-virtual {p2}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    new-array v0, v2, [Landroid/text/InputFilter;

    invoke-virtual {p2, v0}, Ljava/util/LinkedList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p2

    move-object v0, p2

    check-cast v0, [Landroid/text/InputFilter;

    goto :goto_3

    :cond_3
    :goto_1
    move-object v0, v1

    goto :goto_3

    :cond_4
    invoke-static {v0}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;)V

    array-length v1, v0

    const/4 v3, 0x1

    if-nez v1, :cond_5

    new-array v0, v3, [Landroid/text/InputFilter;

    new-instance v1, Landroid/text/InputFilter$LengthFilter;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-direct {v1, p2}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    aput-object v1, v0, v2

    goto :goto_3

    :cond_5
    array-length v1, v0

    move v4, v2

    move v5, v4

    :goto_2
    if-ge v4, v1, :cond_7

    aget-object v6, v0, v4

    instance-of v6, v6, Landroid/text/InputFilter$LengthFilter;

    if-eqz v6, :cond_6

    new-instance v5, Landroid/text/InputFilter$LengthFilter;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-direct {v5, v6}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    aput-object v5, v0, v4

    move v5, v3

    :cond_6
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_7
    if-nez v5, :cond_8

    array-length v1, v0

    add-int/2addr v1, v3

    new-array v1, v1, [Landroid/text/InputFilter;

    array-length v3, v0

    invoke-static {v0, v2, v1, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length v2, v0

    new-instance v3, Landroid/text/InputFilter$LengthFilter;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-direct {v3, p2}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    aput-object v3, v0, v2

    goto :goto_1

    :cond_8
    :goto_3
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setFilters([Landroid/text/InputFilter;)V

    return-void
.end method

.method public final setMultiline(Ldr/f;Z)V
    .locals 4
    .annotation runtime Liq/a;
        defaultBoolean = false
        name = "multiline"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/facebook/react/views/textinput/ReactTextInputManager;->Companion:Ldr/m;

    const/high16 v1, 0x20000

    const/4 v2, 0x0

    if-eqz p2, :cond_0

    move v3, v2

    goto :goto_0

    :cond_0
    move v3, v1

    :goto_0
    if-eqz p2, :cond_1

    goto :goto_1

    :cond_1
    move v1, v2

    :goto_1
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1, v3, v1}, Ldr/m;->c(Ldr/f;II)V

    return-void
.end method

.method public final setNumLines(Ldr/f;I)V
    .locals 1
    .annotation runtime Liq/a;
        defaultInt = 0x1
        name = "numberOfLines"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setLines(I)V

    return-void
.end method

.method public final setOnContentSizeChange(Ldr/f;Z)V
    .locals 1
    .annotation runtime Liq/a;
        defaultBoolean = false
        name = "onContentSizeChange"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p2, :cond_0

    new-instance p2, Ldr/i;

    const/4 v0, 0x0

    invoke-direct {p2, p1, v0}, Ldr/i;-><init>(Ldr/f;I)V

    invoke-virtual {p1, p2}, Ldr/f;->setContentSizeWatcher(Ldr/a;)V

    return-void

    :cond_0
    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Ldr/f;->setContentSizeWatcher(Ldr/a;)V

    return-void
.end method

.method public final setOnKeyPress(Ldr/f;Z)V
    .locals 1
    .annotation runtime Liq/a;
        defaultBoolean = false
        name = "onKeyPress"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ldr/f;->setOnKeyPress(Z)V

    return-void
.end method

.method public final setOnScroll(Ldr/f;Z)V
    .locals 1
    .annotation runtime Liq/a;
        defaultBoolean = false
        name = "onScroll"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p2, :cond_0

    new-instance p2, Ldr/i;

    const/4 v0, 0x1

    invoke-direct {p2, p1, v0}, Ldr/i;-><init>(Ldr/f;I)V

    invoke-virtual {p1, p2}, Ldr/f;->setScrollWatcher(Ldr/p;)V

    return-void

    :cond_0
    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Ldr/f;->setScrollWatcher(Ldr/p;)V

    return-void
.end method

.method public final setOnSelectionChange(Ldr/f;Z)V
    .locals 1
    .annotation runtime Liq/a;
        defaultBoolean = false
        name = "onSelectionChange"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p2, :cond_0

    new-instance p2, Ldr/i;

    const/4 v0, 0x2

    invoke-direct {p2, p1, v0}, Ldr/i;-><init>(Ldr/f;I)V

    invoke-virtual {p1, p2}, Ldr/f;->setSelectionWatcher$ReactAndroid_release(Ldr/q;)V

    return-void

    :cond_0
    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Ldr/f;->setSelectionWatcher$ReactAndroid_release(Ldr/q;)V

    return-void
.end method

.method public final setOverflow(Ldr/f;Ljava/lang/String;)V
    .locals 1
    .annotation runtime Liq/a;
        name = "overflow"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ldr/f;->setOverflow(Ljava/lang/String;)V

    return-void
.end method

.method public bridge synthetic setPadding(Landroid/view/View;IIII)V
    .locals 0

    check-cast p1, Ldr/f;

    invoke-virtual/range {p0 .. p5}, Lcom/facebook/react/views/textinput/ReactTextInputManager;->setPadding(Ldr/f;IIII)V

    return-void
.end method

.method public setPadding(Ldr/f;IIII)V
    .locals 1

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p2, p3, p4, p5}, Landroid/view/View;->setPadding(IIII)V

    return-void
.end method

.method public final setPlaceholder(Ldr/f;Ljava/lang/String;)V
    .locals 1
    .annotation runtime Liq/a;
        name = "placeholder"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ldr/f;->setPlaceholder(Ljava/lang/String;)V

    return-void
.end method

.method public final setPlaceholderTextColor(Ldr/f;Ljava/lang/Integer;)V
    .locals 1
    .annotation runtime Liq/a;
        customType = "Color"
        name = "placeholderTextColor"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    if-nez p2, :cond_0

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    const-string v0, "getContext(...)"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/k;->h(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p2

    const v0, 0x101009a

    filled-new-array {v0}, [I

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/content/res/Resources$Theme;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;

    move-result-object p2

    const-string v0, "obtainStyledAttributes(...)"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/k;->h(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Landroid/content/res/TypedArray;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setHintTextColor(Landroid/content/res/ColorStateList;)V

    return-void

    :cond_0
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setHintTextColor(I)V

    return-void
.end method

.method public final setReactTextViewManagerCallback(Lbr/k;)V
    .locals 0

    iput-object p1, p0, Lcom/facebook/react/views/textinput/ReactTextInputManager;->reactTextViewManagerCallback:Lbr/k;

    return-void
.end method

.method public final setReturnKeyLabel(Ldr/f;Ljava/lang/String;)V
    .locals 1
    .annotation runtime Liq/a;
        name = "returnKeyLabel"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v0, 0x670

    invoke-virtual {p1, p2, v0}, Landroid/widget/TextView;->setImeActionLabel(Ljava/lang/CharSequence;I)V

    return-void
.end method

.method public final setReturnKeyType(Ldr/f;Ljava/lang/String;)V
    .locals 1
    .annotation runtime Liq/a;
        name = "returnKeyType"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ldr/f;->setReturnKeyType(Ljava/lang/String;)V

    return-void
.end method

.method public final setSecureTextEntry(Ldr/f;Z)V
    .locals 2
    .annotation runtime Liq/a;
        defaultBoolean = false
        name = "secureTextEntry"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/facebook/react/views/textinput/ReactTextInputManager;->Companion:Ldr/m;

    if-eqz p2, :cond_0

    const/16 p2, 0x80

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/16 v1, 0x90

    invoke-static {p1, v1, p2}, Ldr/m;->c(Ldr/f;II)V

    invoke-static {v0, p1}, Ldr/m;->a(Ldr/m;Ldr/f;)V

    return-void
.end method

.method public final setSelectTextOnFocus(Ldr/f;Z)V
    .locals 1
    .annotation runtime Liq/a;
        defaultBoolean = false
        name = "selectTextOnFocus"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ldr/f;->setSelectTextOnFocus(Z)V

    return-void
.end method

.method public final setSelectionColor(Ldr/f;Ljava/lang/Integer;)V
    .locals 1
    .annotation runtime Liq/a;
        customType = "Color"
        name = "selectionColor"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    if-nez p2, :cond_0

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    const-string v0, "getContext(...)"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/k;->h(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p2}, La/a;->x(Landroid/content/Context;)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setHighlightColor(I)V

    return-void

    :cond_0
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setHighlightColor(I)V

    return-void
.end method

.method public final setSelectionHandleColor(Ldr/f;Ljava/lang/Integer;)V
    .locals 9
    .annotation runtime Liq/a;
        customType = "Color"
        name = "selectionHandleColor"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    const/4 v2, 0x0

    const-string v3, "Required value was null."

    if-lt v0, v1, :cond_7

    invoke-virtual {p1}, Landroid/widget/EditText;->getTextSelectHandle()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    if-eqz v0, :cond_6

    invoke-virtual {p1}, Landroid/widget/EditText;->getTextSelectHandleLeft()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    goto :goto_1

    :cond_1
    move-object v1, v2

    :goto_1
    if-eqz v1, :cond_5

    invoke-virtual {p1}, Landroid/widget/EditText;->getTextSelectHandleRight()Landroid/graphics/drawable/Drawable;

    move-result-object v4

    if-eqz v4, :cond_2

    invoke-virtual {v4}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    :cond_2
    if-eqz v2, :cond_4

    if-eqz p2, :cond_3

    new-instance v3, Landroid/graphics/BlendModeColorFilter;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-static {}, Lr1/n;->k()Landroid/graphics/BlendMode;

    move-result-object v3

    new-instance v4, Landroid/graphics/BlendModeColorFilter;

    invoke-direct {v4, p2, v3}, Landroid/graphics/BlendModeColorFilter;-><init>(ILandroid/graphics/BlendMode;)V

    invoke-virtual {v0, v4}, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    invoke-virtual {v1, v4}, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    invoke-virtual {v2, v4}, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    goto :goto_2

    :cond_3
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->clearColorFilter()V

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->clearColorFilter()V

    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->clearColorFilter()V

    :goto_2
    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setTextSelectHandle(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p1, v1}, Landroid/widget/EditText;->setTextSelectHandleLeft(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p1, v2}, Landroid/widget/EditText;->setTextSelectHandleRight(Landroid/graphics/drawable/Drawable;)V

    return-void

    :cond_4
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_5
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_6
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_7
    const/16 v1, 0x1c

    if-ne v0, v1, :cond_8

    goto/16 :goto_7

    :cond_8
    sget-object v0, Lcom/facebook/react/views/textinput/ReactTextInputManager;->DRAWABLE_HANDLE_RESOURCES:[Ljava/lang/String;

    array-length v0, v0

    const/4 v1, 0x0

    :goto_3
    if-ge v1, v0, :cond_e

    :try_start_0
    const-class v4, Ldr/f;

    sget-object v5, Lcom/facebook/react/views/textinput/ReactTextInputManager;->DRAWABLE_HANDLE_RESOURCES:[Ljava/lang/String;

    aget-object v5, v5, v1

    invoke-virtual {v4, v5}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    invoke-virtual {v4, p1}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v4

    if-nez v4, :cond_9

    goto :goto_7

    :cond_9
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-virtual {v6, v4}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    if-eqz v4, :cond_a

    invoke-virtual {v4}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v4

    goto :goto_4

    :cond_a
    move-object v4, v2

    :goto_4
    if-eqz v4, :cond_d

    if-eqz p2, :cond_b

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v6

    sget-object v7, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v4, v6, v7}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    goto :goto_5

    :cond_b
    invoke-virtual {v4}, Landroid/graphics/drawable/Drawable;->clearColorFilter()V

    :goto_5
    const-class v6, Landroid/widget/TextView;

    const-string v7, "mEditor"

    invoke-virtual {v6, v7}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    invoke-virtual {v6, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    if-eqz v6, :cond_c

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v7

    sget-object v8, Lcom/facebook/react/views/textinput/ReactTextInputManager;->DRAWABLE_HANDLE_FIELDS:[Ljava/lang/String;

    aget-object v8, v8, v1

    invoke-virtual {v7, v8}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    invoke-virtual {v7, v6, v4}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_6

    :cond_c
    new-instance v4, Ljava/lang/IllegalStateException;

    invoke-direct {v4, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v4

    :cond_d
    new-instance v4, Ljava/lang/IllegalStateException;

    invoke-direct {v4, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v4
    :try_end_0
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :goto_6
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_e
    :goto_7
    return-void
.end method

.method public final setSubmitBehavior(Ldr/f;Ljava/lang/String;)V
    .locals 1
    .annotation runtime Liq/a;
        name = "submitBehavior"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ldr/f;->setSubmitBehavior(Ljava/lang/String;)V

    return-void
.end method

.method public final setTextAlign(Ldr/f;Ljava/lang/String;)V
    .locals 5
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "WrongConstant"
        }
    .end annotation

    .annotation runtime Liq/a;
        name = "textAlign"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "justify"

    invoke-virtual {v0, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x3

    const/4 v2, 0x1

    const/16 v3, 0x1a

    if-eqz v0, :cond_1

    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt p2, v3, :cond_0

    invoke-virtual {p1, v2}, Landroid/widget/EditText;->setJustificationMode(I)V

    :cond_0
    invoke-virtual {p1, v1}, Ldr/f;->setGravityHorizontal$ReactAndroid_release(I)V

    return-void

    :cond_1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v4, 0x0

    if-lt v0, v3, :cond_2

    invoke-virtual {p1, v4}, Landroid/widget/EditText;->setJustificationMode(I)V

    :cond_2
    if-eqz p2, :cond_6

    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v0, "right"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_0

    :cond_3
    const/4 p2, 0x5

    invoke-virtual {p1, p2}, Ldr/f;->setGravityHorizontal$ReactAndroid_release(I)V

    return-void

    :sswitch_1
    const-string v0, "left"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    goto :goto_0

    :cond_4
    invoke-virtual {p1, v1}, Ldr/f;->setGravityHorizontal$ReactAndroid_release(I)V

    return-void

    :sswitch_2
    const-string v0, "auto"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    goto :goto_0

    :sswitch_3
    const-string v0, "center"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    :goto_0
    const-string v0, "Invalid textAlign: "

    invoke-virtual {v0, p2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-string v0, "ReactNative"

    invoke-static {v0, p2}, Lam/a;->r(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1, v4}, Ldr/f;->setGravityHorizontal$ReactAndroid_release(I)V

    return-void

    :cond_5
    invoke-virtual {p1, v2}, Ldr/f;->setGravityHorizontal$ReactAndroid_release(I)V

    return-void

    :cond_6
    invoke-virtual {p1, v4}, Ldr/f;->setGravityHorizontal$ReactAndroid_release(I)V

    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        -0x514d33ab -> :sswitch_3
        0x2dddaf -> :sswitch_2
        0x32a007 -> :sswitch_1
        0x677c21c -> :sswitch_0
    .end sparse-switch
.end method

.method public final setTextAlignVertical(Ldr/f;Ljava/lang/String;)V
    .locals 2
    .annotation runtime Liq/a;
        name = "textAlignVertical"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    if-eqz p2, :cond_3

    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result v1

    sparse-switch v1, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v1, "auto"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    goto :goto_0

    :sswitch_1
    const-string v1, "top"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    const/16 p2, 0x30

    invoke-virtual {p1, p2}, Ldr/f;->setGravityVertical$ReactAndroid_release(I)V

    return-void

    :sswitch_2
    const-string v1, "center"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    :cond_1
    const/16 p2, 0x10

    invoke-virtual {p1, p2}, Ldr/f;->setGravityVertical$ReactAndroid_release(I)V

    return-void

    :sswitch_3
    const-string v1, "bottom"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    :goto_0
    const-string v1, "Invalid textAlignVertical: "

    invoke-virtual {v1, p2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-string v1, "ReactNative"

    invoke-static {v1, p2}, Lam/a;->r(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ldr/f;->setGravityVertical$ReactAndroid_release(I)V

    return-void

    :cond_2
    const/16 p2, 0x50

    invoke-virtual {p1, p2}, Ldr/f;->setGravityVertical$ReactAndroid_release(I)V

    return-void

    :cond_3
    invoke-virtual {p1, v0}, Ldr/f;->setGravityVertical$ReactAndroid_release(I)V

    return-void

    :sswitch_data_0
    .sparse-switch
        -0x527265d5 -> :sswitch_3
        -0x514d33ab -> :sswitch_2
        0x1c155 -> :sswitch_1
        0x2dddaf -> :sswitch_0
    .end sparse-switch
.end method

.method public final setTextContentType(Ldr/f;Ljava/lang/String;)V
    .locals 3
    .annotation runtime Liq/a;
        name = "autoComplete"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x2

    if-nez p2, :cond_0

    invoke-direct {p0, p1, v0}, Lcom/facebook/react/views/textinput/ReactTextInputManager;->setImportantForAutofill(Ldr/f;I)V

    return-void

    :cond_0
    const-string v1, "off"

    invoke-virtual {v1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-direct {p0, p1, v0}, Lcom/facebook/react/views/textinput/ReactTextInputManager;->setImportantForAutofill(Ldr/f;I)V

    return-void

    :cond_1
    sget-object v1, Lcom/facebook/react/views/textinput/ReactTextInputManager;->REACT_PROPS_AUTOFILL_HINTS_MAP:Ljava/util/Map;

    invoke-interface {v1, p2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    invoke-interface {v1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    if-eqz p2, :cond_2

    const/4 v1, 0x0

    aput-object p2, v0, v1

    invoke-direct {p0, p1, v0}, Lcom/facebook/react/views/textinput/ReactTextInputManager;->setAutofillHints(Ldr/f;[Ljava/lang/String;)V

    return-void

    :cond_2
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Required value was null."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3
    const-string v1, "Invalid autoComplete: "

    invoke-virtual {v1, p2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-string v1, "ReactNative"

    invoke-static {v1, p2}, Lam/a;->r(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, p1, v0}, Lcom/facebook/react/views/textinput/ReactTextInputManager;->setImportantForAutofill(Ldr/f;I)V

    return-void
.end method

.method public final setTextDecorationLine(Ldr/f;Ljava/lang/String;)V
    .locals 5
    .annotation runtime Liq/a;
        name = "textDecorationLine"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/widget/TextView;->getPaintFlags()I

    move-result v0

    and-int/lit8 v0, v0, -0x19

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setPaintFlags(I)V

    if-nez p2, :cond_0

    goto/16 :goto_5

    :cond_0
    const-string v0, " "

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    const-string v1, "compile(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->h(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v1, 0x0

    invoke-static {v1}, Lh80/p;->O0(I)V

    invoke-virtual {v0, p2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lu1/e;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    goto :goto_0

    :cond_1
    new-instance v2, Ljava/util/ArrayList;

    const/16 v3, 0xa

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    move v3, v1

    :cond_2
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->start()I

    move-result v4

    invoke-virtual {p2, v3, v4}, Ljava/lang/String;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->end()I

    move-result v3

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v4

    if-nez v4, :cond_2

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p2, v3, v0}, Ljava/lang/String;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object p2, v2

    :goto_0
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    invoke-interface {p2, v0}, Ljava/util/List;->listIterator(I)Ljava/util/ListIterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/ListIterator;->hasPrevious()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v0}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_3

    goto :goto_1

    :cond_3
    invoke-interface {v0}, Ljava/util/ListIterator;->nextIndex()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-static {p2, v0}, Lx40/p;->v1(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object p2

    goto :goto_2

    :cond_4
    sget-object p2, Lx40/r;->d:Lx40/r;

    :goto_2
    new-array v0, v1, [Ljava/lang/String;

    invoke-interface {p2, v0}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [Ljava/lang/String;

    array-length v0, p2

    :goto_3
    if-ge v1, v0, :cond_7

    aget-object v2, p2, v1

    const-string v3, "underline"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-virtual {p1}, Landroid/widget/TextView;->getPaintFlags()I

    move-result v2

    or-int/lit8 v2, v2, 0x8

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setPaintFlags(I)V

    goto :goto_4

    :cond_5
    const-string v3, "line-through"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-virtual {p1}, Landroid/widget/TextView;->getPaintFlags()I

    move-result v2

    or-int/lit8 v2, v2, 0x10

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setPaintFlags(I)V

    :cond_6
    :goto_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_7
    :goto_5
    return-void
.end method

.method public final setUnderlineColor(Ldr/f;Ljava/lang/Integer;)V
    .locals 3
    .annotation runtime Liq/a;
        customType = "Color"
        name = "underlineColorAndroid"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    if-nez p1, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v0

    if-eqz v0, :cond_2

    :try_start_0
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_1

    move-object p1, v0

    goto :goto_0

    :cond_1
    const-string v0, "Required value was null."

    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v0

    sget-object v1, Lcom/facebook/react/views/textinput/ReactTextInputManager;->TAG:Ljava/lang/String;

    const-string v2, "NullPointerException when setting underlineColorAndroid for TextInput"

    invoke-static {v1, v2, v0}, Lam/a;->h(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_2
    :goto_0
    if-nez p2, :cond_3

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->clearColorFilter()V

    goto :goto_1

    :cond_3
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    sget-object v0, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p1, p2, v0}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    :goto_1
    return-void
.end method

.method public final showKeyboardOnFocus(Ldr/f;Z)V
    .locals 1
    .annotation runtime Liq/a;
        defaultBoolean = true
        name = "showSoftInputOnFocus"
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setShowSoftInputOnFocus(Z)V

    return-void
.end method

.method public bridge synthetic updateExtraData(Landroid/view/View;Ljava/lang/Object;)V
    .locals 0

    check-cast p1, Ldr/f;

    invoke-virtual {p0, p1, p2}, Lcom/facebook/react/views/textinput/ReactTextInputManager;->updateExtraData(Ldr/f;Ljava/lang/Object;)V

    return-void
.end method

.method public updateExtraData(Ldr/f;Ljava/lang/Object;)V
    .locals 3

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "extraData"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of v0, p2, Lbr/c;

    if-eqz v0, :cond_2

    invoke-virtual {p1}, Landroid/widget/TextView;->getSelectionStart()I

    move-result v0

    invoke-virtual {p1}, Landroid/widget/TextView;->getSelectionEnd()I

    move-result v1

    if-ne v0, v1, :cond_1

    invoke-virtual {p1}, Landroidx/appcompat/widget/b;->getText()Landroid/text/Editable;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p1}, Landroid/widget/TextView;->getSelectionStart()I

    move-result v1

    sub-int/2addr v0, v1

    move-object v1, p2

    check-cast v1, Lbr/c;

    iget-object v1, v1, Lbr/c;->a:Landroid/text/Spannable;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    sub-int/2addr v1, v0

    :goto_1
    move v0, v1

    goto :goto_2

    :cond_1
    const/4 v1, -0x1

    goto :goto_1

    :goto_2
    check-cast p2, Lbr/c;

    invoke-virtual {p1, p2}, Ldr/f;->i(Lbr/c;)V

    iget p2, p2, Lbr/c;->b:I

    iget v2, p1, Ldr/f;->M:I

    if-lt p2, v2, :cond_2

    invoke-virtual {p1, v1, v0}, Ldr/f;->h(II)V

    :cond_2
    return-void
.end method

.method public bridge synthetic updateState(Landroid/view/View;Lcom/facebook/react/uimanager/e0;Lcom/facebook/react/uimanager/StateWrapper;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Ldr/f;

    invoke-virtual {p0, p1, p2, p3}, Lcom/facebook/react/views/textinput/ReactTextInputManager;->updateState(Ldr/f;Lcom/facebook/react/uimanager/e0;Lcom/facebook/react/uimanager/StateWrapper;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public updateState(Ldr/f;Lcom/facebook/react/uimanager/e0;Lcom/facebook/react/uimanager/StateWrapper;)Ljava/lang/Object;
    .locals 1

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "props"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "stateWrapper"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Ldr/f;->s0:Landroid/text/method/QwertyKeyListener;

    invoke-virtual {p1}, Ldr/f;->getStateWrapper()Lcom/facebook/react/uimanager/StateWrapper;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p1, v0, v0, v0, v0}, Landroid/view/View;->setPadding(IIII)V

    :cond_0
    invoke-virtual {p1, p3}, Ldr/f;->setStateWrapper(Lcom/facebook/react/uimanager/StateWrapper;)V

    invoke-interface {p3}, Lcom/facebook/react/uimanager/StateWrapper;->getStateDataMapBuffer()Lcom/facebook/react/common/mapbuffer/ReadableMapBuffer;

    move-result-object p3

    if-eqz p3, :cond_1

    invoke-virtual {p0, p1, p2, p3}, Lcom/facebook/react/views/textinput/ReactTextInputManager;->getReactTextUpdate(Ldr/f;Lcom/facebook/react/uimanager/e0;Lto/d;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method
