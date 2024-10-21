package com.media4.seriesapp

import io.flutter.embedding.android.FlutterActivity
import android.content.Intent
import android.net.Uri
import android.os.Bundle
import io.flutter.embedding.engine.dart.DartExecutor.DartEntrypoint

class MainActivity : FlutterActivity() {

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        handleIntent(intent) // Handle intent on app launch
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        setIntent(intent) // Make sure the new intent is set
        handleIntent(intent) // Handle new intents (deep links)
    }

    private fun handleIntent(intent: Intent) {
        if (Intent.ACTION_VIEW == intent.action) {
            val uri: Uri? = intent.data
            if (uri != null) {
                // Pass the deep link to Flutter via method channel, or let Flutter handle it via the existing engine
                println("Deep link received in MainActivity: $uri")
            }
        }
    }
}
