package com.example.telemedicine_kiosk

import android.app.Activity
import android.app.ActivityManager
import android.content.Context
import android.os.Bundle
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity: FlutterActivity() {
    private val CHANNEL = "kiosk_mode"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler { call, result ->
            when (call.method) {
                "enableKioskMode" -> {
                    enableKioskMode()
                    result.success(null)
                }
                "disableKioskMode" -> {
                    disableKioskMode()
                    result.success(null)
                }
                "isKioskModeEnabled" -> {
                    result.success(isKioskModeEnabled())
                }
                else -> {
                    result.notImplemented()
                }
            }
        }
    }

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        // Enable kiosk mode when app starts
        enableKioskMode()
    }

    private fun enableKioskMode() {
        try {
            startLockTask()
        } catch (e: Exception) {
            e.printStackTrace()
        }
    }

    private fun disableKioskMode() {
        try {
            stopLockTask()
        } catch (e: Exception) {
            e.printStackTrace()
        }
    }

    private fun isKioskModeEnabled(): Boolean {
        return try {
            val activityManager = getSystemService(Context.ACTIVITY_SERVICE) as ActivityManager
            activityManager.isInLockTaskMode
        } catch (e: Exception) {
            false
        }
    }

    override fun onBackPressed() {
        // Disable back button in kiosk mode
        // Do nothing to prevent user from exiting
    }

    override fun onUserLeaveHint() {
        // Prevent user from leaving the app
        // Do nothing to keep app in foreground
    }
}
