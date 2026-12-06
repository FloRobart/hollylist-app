package fr.florobart.hollylist

import android.content.Intent
import android.os.Build
import android.os.Bundle
import android.view.WindowManager
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel

/* Called by system_share_device.dart, to open the share menu of Android */
private const val SHARE_CHANNEL = "fr.florobart.hollylist/share"
private const val SHARE_TEXT_METHOD = "shareText"

class MainActivity : FlutterActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        hidePreviewInRecentApplications()
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, SHARE_CHANNEL)
            .setMethodCallHandler { call, result -> handleShareCall(call, result) }
    }

    /**
     * Hides the preview of the pages in the list of the recent applications: the code is not asked
     * there, and the gifts would be visible. Before Android 13, this also forbids the screenshots.
     */
    private fun hidePreviewInRecentApplications() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            setRecentsScreenshotEnabled(false)
            return
        }

        window.addFlags(WindowManager.LayoutParams.FLAG_SECURE)
    }

    private fun handleShareCall(call: MethodCall, result: MethodChannel.Result) {
        if (call.method != SHARE_TEXT_METHOD) {
            result.notImplemented()
            return
        }

        val text = call.argument<String>("text")
        if (text.isNullOrEmpty()) {
            result.error("missing_text", "Nothing to share", null)
            return
        }

        val title = call.argument<String>("title")
        shareText(text, title)
        result.success(null)
    }

    /**
     * Opens the share menu of Android: the user chooses the application (messages, email…)
     * that sends the text.
     */
    private fun shareText(text: String, title: String?) {
        val sendIntent = Intent(Intent.ACTION_SEND).apply {
            type = "text/plain"
            putExtra(Intent.EXTRA_TEXT, text)

            /* Shown at the top of the menu, and used as the subject by the email applications */
            putExtra(Intent.EXTRA_TITLE, title)
            putExtra(Intent.EXTRA_SUBJECT, title)
        }

        startActivity(Intent.createChooser(sendIntent, title))
    }
}
