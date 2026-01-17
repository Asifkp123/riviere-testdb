//package com.example.riviere
//
//import io.flutter.embedding.android.FlutterActivity
//
//class MainActivity: FlutterActivity()



package com.example.riviere

import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.content.IntentFilter
import android.os.Build
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.EventChannel
import io.flutter.plugin.common.MethodChannel
import java.util.*
import java.io.DataOutputStream

class MainActivity: FlutterActivity() {

    private val METHOD_CHANNEL = "com.riviere/date_monitor"
    private val EVENT_CHANNEL = "com.riviere/date_events"
    private var dateChangeReceiver: BroadcastReceiver? = null
    private var eventSink: EventChannel.EventSink? = null
    private var isAppInitiatedChange = false // ✅ Track app changes

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        // Method Channel
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, METHOD_CHANNEL)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "startMonitoring" -> {
                        startDateMonitoring()
                        result.success(true)
                    }
                    "stopMonitoring" -> {
                        stopDateMonitoring()
                        result.success(true)
                    }
                    "getSystemTime" -> {
                        result.success(System.currentTimeMillis())
                    }
                    // ✅✅✅ THIS IS THE IMPORTANT METHOD ✅✅✅
                    "setSystemDate" -> {
                        val year = call.argument<Int>("year")
                        val month = call.argument<Int>("month")
                        val day = call.argument<Int>("day")
                        val hour = call.argument<Int>("hour") ?: 0
                        val minute = call.argument<Int>("minute") ?: 0

                        if (year != null && month != null && day != null) {
                            // Mark as app-initiated BEFORE changing
                            isAppInitiatedChange = true

                            // Change system date
                            val success = setSystemDateWithRoot(year, month, day, hour, minute)

                            result.success(success)

                            // Reset flag after 3 seconds if failed
                            if (!success) {
                                android.os.Handler(mainLooper).postDelayed({
                                    isAppInitiatedChange = false
                                }, 3000)
                            }
                        } else {
                            result.error("INVALID_ARGUMENT", "Missing date parameters", null)
                        }
                    }
                    else -> result.notImplemented()
                }
            }

        // Event Channel
        EventChannel(flutterEngine.dartExecutor.binaryMessenger, EVENT_CHANNEL)
            .setStreamHandler(object : EventChannel.StreamHandler {
                override fun onListen(arguments: Any?, events: EventChannel.EventSink?) {
                    eventSink = events
                }

                override fun onCancel(arguments: Any?) {
                    eventSink = null
                }
            })
    }

    private fun startDateMonitoring() {
        if (dateChangeReceiver != null) {
            return
        }

        dateChangeReceiver = object : BroadcastReceiver() {
            override fun onReceive(context: Context?, intent: Intent?) {
                // ✅ Only send event if NOT app-initiated
                if (!isAppInitiatedChange) {
                    when (intent?.action) {
                        Intent.ACTION_TIME_CHANGED -> {
                            sendDateChangeEvent("TIME_CHANGED")
                        }
                        Intent.ACTION_DATE_CHANGED -> {
                            sendDateChangeEvent("DATE_CHANGED")
                        }
                        Intent.ACTION_TIMEZONE_CHANGED -> {
                            sendDateChangeEvent("TIMEZONE_CHANGED")
                        }
                    }
                } else {
                    android.util.Log.d("DateMonitor", "✅ App changed date - ignoring")
                    // Reset flag after broadcast received
                    android.os.Handler(mainLooper).postDelayed({
                        isAppInitiatedChange = false
                        android.util.Log.d("DateMonitor", "Flag reset")
                    }, 2000)
                }
            }
        }

        val filter = IntentFilter().apply {
            addAction(Intent.ACTION_TIME_CHANGED)
            addAction(Intent.ACTION_DATE_CHANGED)
            addAction(Intent.ACTION_TIMEZONE_CHANGED)
        }

        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            registerReceiver(dateChangeReceiver, filter, Context.RECEIVER_NOT_EXPORTED)
        } else {
            registerReceiver(dateChangeReceiver, filter)
        }
    }

    private fun stopDateMonitoring() {
        dateChangeReceiver?.let {
            try {
                unregisterReceiver(it)
            } catch (e: Exception) {
                // Already unregistered
            }
            dateChangeReceiver = null
        }
    }

    private fun sendDateChangeEvent(type: String) {
        val data = mapOf(
            "type" to type,
            "timestamp" to System.currentTimeMillis()
        )
        eventSink?.success(data)
    }

    // ✅✅✅ THIS CHANGES THE PHONE DATE ✅✅✅
    private fun setSystemDateWithRoot(year: Int, month: Int, day: Int, hour: Int, minute: Int): Boolean {
        return try {
            android.util.Log.d("DateChange", "🔧 Attempting to change date to: $year-$month-$day $hour:$minute")

            val calendar = Calendar.getInstance().apply {
                set(Calendar.YEAR, year)
                set(Calendar.MONTH, month - 1) // Month is 0-indexed
                set(Calendar.DAY_OF_MONTH, day)
                set(Calendar.HOUR_OF_DAY, hour)
                set(Calendar.MINUTE, minute)
                set(Calendar.SECOND, 0)
            }

            val timeInMillis = calendar.timeInMillis
            val timestamp = timeInMillis / 1000 // Convert to seconds

            android.util.Log.d("DateChange", "📅 Timestamp: $timestamp")

            // Method 1: Try using 'su' (requires root)
            try {
                val process = Runtime.getRuntime().exec("su")
                val os = DataOutputStream(process.outputStream)

                // Set date using timestamp
                os.writeBytes("date @$timestamp\n")
                os.writeBytes("exit\n")
                os.flush()
                os.close()

                val exitCode = process.waitFor()

                if (exitCode == 0) {
                    android.util.Log.d("DateChange", "✅ Date changed successfully via ROOT")
                    return true
                } else {
                    android.util.Log.e("DateChange", "❌ Root command failed with exit code: $exitCode")
                }
            } catch (e: Exception) {
                android.util.Log.e("DateChange", "❌ Root method failed: ${e.message}")
            }

            // Method 2: Try using AlarmManager (may work on some devices)
            try {
                val alarmManager = getSystemService(Context.ALARM_SERVICE) as android.app.AlarmManager
                alarmManager.setTime(timeInMillis)
                android.util.Log.d("DateChange", "✅ Date changed via AlarmManager")
                return true
            } catch (e: Exception) {
                android.util.Log.e("DateChange", "❌ AlarmManager method failed: ${e.message}")
            }

            android.util.Log.e("DateChange", "❌ All methods failed - device may not have root or permission")
            false

        } catch (e: Exception) {
            android.util.Log.e("DateChange", "❌ Exception: ${e.message}")
            e.printStackTrace()
            false
        }
    }

    override fun onDestroy() {
        stopDateMonitoring()
        super.onDestroy()
    }
}}