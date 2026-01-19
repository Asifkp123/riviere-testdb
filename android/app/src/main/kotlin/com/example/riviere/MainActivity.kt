//package com.example.riviere
//
//import io.flutter.embedding.android.FlutterActivity
//
//class MainActivity: FlutterActivity()
package com.example.riviere

import android.app.AlarmManager
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.content.IntentFilter
import android.os.Build
import android.provider.Settings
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
    private var isAppInitiatedChange = false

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
                    "setSystemDate" -> {
                        val year = call.argument<Int>("year")
                        val month = call.argument<Int>("month")
                        val day = call.argument<Int>("day")
                        val hour = call.argument<Int>("hour") ?: 0
                        val minute = call.argument<Int>("minute") ?: 0

                        if (year != null && month != null && day != null) {
                            isAppInitiatedChange = true
                            val success = setSystemDateWithRoot(year, month, day, hour, minute)
                            result.success(success)

                            if (!success) {
                                android.os.Handler(mainLooper).postDelayed({
                                    isAppInitiatedChange = false
                                }, 3000)
                            }
                        } else {
                            result.error("INVALID_ARGUMENT", "Missing date parameters", null)
                        }
                    }
                    "openDateSettings" -> {
                        openDateTimeSettings()
                        result.success(true)
                    }
                    "isDeviceRooted" -> {
                        val isRooted = checkIfDeviceRooted()
                        result.success(isRooted)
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
        if (dateChangeReceiver != null) return

        dateChangeReceiver = object : BroadcastReceiver() {
            override fun onReceive(context: Context?, intent: Intent?) {
                if (!isAppInitiatedChange) {
                    when (intent?.action) {
                        Intent.ACTION_TIME_CHANGED -> sendDateChangeEvent("TIME_CHANGED")
                        Intent.ACTION_DATE_CHANGED -> sendDateChangeEvent("DATE_CHANGED")
                        Intent.ACTION_TIMEZONE_CHANGED -> sendDateChangeEvent("TIMEZONE_CHANGED")
                    }
                } else {
                    android.util.Log.d("DateMonitor", "✅ App changed date - ignoring")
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
                android.util.Log.e("DateMonitor", "Already unregistered")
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

    private fun checkIfDeviceRooted(): Boolean {
        return try {
            val process = Runtime.getRuntime().exec("su")
            process.destroy()
            android.util.Log.d("RootCheck", "✅ Device is ROOTED")
            true
        } catch (e: Exception) {
            android.util.Log.d("RootCheck", "❌ Device is NOT rooted")
            false
        }
    }

    private fun openDateTimeSettings() {
        try {
            val intent = Intent(Settings.ACTION_DATE_SETTINGS)
            intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
            startActivity(intent)
            android.util.Log.d("DateChange", "⚙️ Opened date settings")
        } catch (e: Exception) {
            android.util.Log.e("DateChange", "Cannot open settings: ${e.message}")
        }
    }

    private fun setSystemDateWithRoot(year: Int, month: Int, day: Int, hour: Int, minute: Int): Boolean {
        return try {
            android.util.Log.d("DateChange", "🔧 Attempting to change date to: $year-$month-$day $hour:$minute")

            val calendar = Calendar.getInstance().apply {
                set(Calendar.YEAR, year)
                set(Calendar.MONTH, month - 1)
                set(Calendar.DAY_OF_MONTH, day)
                set(Calendar.HOUR_OF_DAY, hour)
                set(Calendar.MINUTE, minute)
                set(Calendar.SECOND, 0)
            }

            val timeInMillis = calendar.timeInMillis
            val timestamp = timeInMillis / 1000

            // Method 1: ROOT command
            if (tryRootMethod(timestamp)) {
                android.util.Log.d("DateChange", "✅ Date changed via ROOT")
                broadcastTimeChange()
                return true
            }

            // Method 2: AlarmManager (for system apps)
            if (tryAlarmManagerMethod(timeInMillis)) {
                android.util.Log.d("DateChange", " Date changed via AlarmManager")
                broadcastTimeChange()
                return true
            }

            // Method 3: Settings (try disabling auto-time)
            if (trySettingsMethod(timeInMillis)) {
                android.util.Log.d("DateChange", "✅ Date changed via Settings")
                broadcastTimeChange()
                return true
            }

            android.util.Log.e("DateChange", "❌ All methods failed")
            false

        } catch (e: Exception) {
            android.util.Log.e("DateChange", "❌ Exception: ${e.message}")
            e.printStackTrace()
            false
        }
    }

    private fun tryRootMethod(timestamp: Long): Boolean {
        return try {
            val process = Runtime.getRuntime().exec("su")
            val os = DataOutputStream(process.outputStream)

            os.writeBytes("settings put global auto_time 0\n")
            os.writeBytes("date @$timestamp\n")
            os.writeBytes("exit\n")
            os.flush()
            os.close()

            val exitCode = process.waitFor()
            exitCode == 0
        } catch (e: Exception) {
            android.util.Log.e("DateChange", "ROOT failed: ${e.message}")
            false
        }
    }

    private fun tryAlarmManagerMethod(timeInMillis: Long): Boolean {
        return try {

            Settings.Global.putInt(contentResolver, Settings.Global.AUTO_TIME, 0)

            val alarmManager = getSystemService(Context.ALARM_SERVICE) as AlarmManager
            alarmManager.setTime(timeInMillis)
            true
        } catch (e: Exception) {
            android.util.Log.e("DateChange", "AlarmManager failed: ${e.message}")
            false
        }
    }

    private fun trySettingsMethod(timeInMillis: Long): Boolean {
        return try {
            Settings.Global.putInt(contentResolver, Settings.Global.AUTO_TIME, 0)
            android.os.SystemClock.setCurrentTimeMillis(timeInMillis)
            true
        } catch (e: Exception) {
            android.util.Log.e("DateChange", "Settings method failed: ${e.message}")
            false
        }
    }

    private fun broadcastTimeChange() {
        try {
            val intent = Intent(Intent.ACTION_TIME_CHANGED)
            sendBroadcast(intent)
        } catch (e: Exception) {
            android.util.Log.e("DateChange", "Broadcast failed: ${e.message}")
        }
    }

    override fun onDestroy() {
        stopDateMonitoring()
        super.onDestroy()
    }
}