package fr.florobart.hollylist

import android.os.Build
import android.os.Bundle
import android.view.WindowManager
import io.flutter.embedding.android.FlutterActivity

class MainActivity : FlutterActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        hidePreviewInRecentApplications()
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
}
