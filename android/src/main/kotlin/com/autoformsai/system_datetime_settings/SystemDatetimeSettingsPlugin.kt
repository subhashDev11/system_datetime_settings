package com.autoformsai.system_datetime_settings

// TrueTime imports
import android.content.Context
import android.content.Intent
import android.provider.Settings
//import com.instacart.library.truetime.TrueTimeRx
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.common.MethodChannel.MethodCallHandler
import io.flutter.plugin.common.MethodChannel.Result
//import io.reactivex.android.schedulers.AndroidSchedulers
//import io.reactivex.disposables.Disposable
//import io.reactivex.functions.Consumer
//import io.reactivex.schedulers.Schedulers
//import java.util.Date


/** SystemDatetimeSettingsPlugin */
class SystemDatetimeSettingsPlugin :
    FlutterPlugin,
    MethodCallHandler {

    private lateinit var channel: MethodChannel
    private lateinit var context: Context
//    private var trueTimeDisposable: Disposable? = null

    override fun onAttachedToEngine(flutterPluginBinding: FlutterPlugin.FlutterPluginBinding) {
        channel = MethodChannel(flutterPluginBinding.binaryMessenger, "system_datetime_settings")
        channel.setMethodCallHandler(this)
        context = flutterPluginBinding.applicationContext
    }

    override fun onMethodCall(call: MethodCall, result: Result) {
        when (call.method) {
            "isAutomaticTimeEnabled" -> {
                val isAutoTime = Settings.Global.getInt(
                    context.contentResolver,
                    Settings.Global.AUTO_TIME,
                    0
                ) == 1
                result.success(isAutoTime)
            }

            "openDateTimeSettings" -> {
                val intent = Intent(Settings.ACTION_DATE_SETTINGS)
                intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
                context.startActivity(intent)
                result.success(null)
            }
//
//            "initializeTrueTime" -> {
//                val ntpHost = call.argument<String>("ntpHost") ?: "time.google.com"
//                val timeout = call.argument<Int>("timeout") ?: 5000
//                val logging = call.argument<Boolean>("logging") ?: false
//                val retryCount = call.argument<Int>("retryCount") ?: 5
//
//
//                trueTimeDisposable = TrueTimeRx.build()
//                    .withConnectionTimeout(timeout)
//                    .withRetryCount(retryCount)
//                    .withLoggingEnabled(logging)
//                    .initializeRx(ntpHost)
//                    .subscribeOn(Schedulers.io())
//                    .observeOn(AndroidSchedulers.mainThread())
//                    .subscribe(
//                        object : Consumer<Date?> {
//                            override fun accept(date: Date?) {
//                                if (!TrueTimeRx.isInitialized()) {
//                                    return
//                                }
//                                result.success(true)
//                            }
//                        },
//                        Consumer<Throwable?> { t ->
//                            result.error(
//                                "Error initializing TrueTime",
//                                t?.message,
//                                false
//                            )
//                        })
//            }
//
//            "getTrueTime" -> {
//                if (!TrueTimeRx.isInitialized()) {
//                    result.error("TRUETIME_NOT_INITIALIZED", "Call initializeTrueTime first", null)
//                    return
//                }
//
//                try {
//                    val date = TrueTimeRx.now()
//                    result.success(date.time)
//                } catch (e: Exception) {
//                    result.error("TRUETIME_ERROR", e.localizedMessage, null)
//                }
//            }

            else -> result.notImplemented()
        }
    }

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        //trueTimeDisposable?.dispose()
        channel.setMethodCallHandler(null)
    }
}
