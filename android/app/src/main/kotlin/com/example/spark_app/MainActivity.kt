package com.example.spark_app

import android.content.Context
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    private val channelName = "spark/growth_profile"
    private val preferencesName = "spark_growth_profile"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            "spark/account",
        ).setMethodCallHandler { call, result ->
            val preferences = getSharedPreferences("spark_account", Context.MODE_PRIVATE)
            when (call.method) {
                "loadAccount" -> {
                    if (!preferences.getBoolean("signedIn", false)) {
                        result.success(null)
                        return@setMethodCallHandler
                    }
                    result.success(
                        mapOf(
                            "phone" to preferences.getString("phone", "").orEmpty(),
                            "nickname" to preferences.getString("nickname", "").orEmpty(),
                        ),
                    )
                }

                "saveAccount" -> {
                    val arguments = call.arguments as? Map<*, *>
                    preferences.edit()
                        .putBoolean("signedIn", true)
                        .putString("phone", arguments?.get("phone") as? String ?: "")
                        .putString("nickname", arguments?.get("nickname") as? String ?: "")
                        .apply()
                    result.success(null)
                }

                else -> result.notImplemented()
            }
        }
        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            channelName,
        ).setMethodCallHandler { call, result ->
            val preferences = getSharedPreferences(preferencesName, Context.MODE_PRIVATE)
            when (call.method) {
                "loadProfile" -> {
                    if (!preferences.getBoolean("completed", false)) {
                        result.success(null)
                        return@setMethodCallHandler
                    }
                    val commitments = preferences
                        .getString("commitments", "")
                        .orEmpty()
                        .split("\u001F")
                        .filter { it.isNotBlank() }
                    result.success(
                        mapOf(
                            "futureSelf" to preferences.getString("futureSelf", "").orEmpty(),
                            "commitments" to commitments,
                            "desiredChange" to preferences
                                .getString("desiredChange", "")
                                .orEmpty(),
                            "createdAt" to preferences.getString("createdAt", "").orEmpty(),
                        ),
                    )
                }

                "saveProfile" -> {
                    val arguments = call.arguments as? Map<*, *>
                    val commitments = (arguments?.get("commitments") as? List<*>)
                        ?.filterIsInstance<String>()
                        .orEmpty()
                    preferences.edit()
                        .putBoolean("completed", true)
                        .putString("futureSelf", arguments?.get("futureSelf") as? String ?: "")
                        .putString("commitments", commitments.joinToString("\u001F"))
                        .putString(
                            "desiredChange",
                            arguments?.get("desiredChange") as? String ?: "",
                        )
                        .putString("createdAt", arguments?.get("createdAt") as? String ?: "")
                        .apply()
                    result.success(null)
                }

                else -> result.notImplemented()
            }
        }
    }
}
