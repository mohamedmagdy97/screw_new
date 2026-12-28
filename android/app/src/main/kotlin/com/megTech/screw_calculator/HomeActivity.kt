package com.megTech.screw_calculator // the module's `namespace`

import android.content.ComponentName
import android.content.pm.PackageManager
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

/**
 * The app's one screen (it was called MainActivity). Phones open it through one of the `activity-alias`es in
 * the manifest, one per launcher icon: `.MainActivity` (the normal icon) or `.Icon<Season>`.
 * Exactly one is enabled at a time.
 */
class HomeActivity : FlutterActivity() {
    private val seasons = listOf("ramadan", "eid", "shamnesim", "newyear", "backtoschool", "coast")

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "app/season_icon")
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "current" -> result.success(seasons.firstOrNull { isOn(alias(it)) })
                    "show" -> {
                        val season = call.arguments as String?
                        if (season != null && season !in seasons) {
                            result.error("unknown", season, null)
                        } else {
                            show(season)
                            result.success(null)
                        }
                    }
                    else -> result.notImplemented()
                }
            }
    }

    /** The class name starts with the `namespace`, the first argument is the applicationId (flavors differ). */
    private fun alias(season: String?) = ComponentName(
        packageName,
        "com.megTech.screw_calculator." + if (season == null) "MainActivity" else "Icon" + season.replaceFirstChar { it.uppercase() },
    )

    private fun isOn(c: ComponentName) =
        packageManager.getComponentEnabledSetting(c) == PackageManager.COMPONENT_ENABLED_STATE_ENABLED

    /** The new icon first, then the others off: the phone never sees the app without an icon. */
    private fun show(season: String?) {
        set(alias(season), PackageManager.COMPONENT_ENABLED_STATE_ENABLED)
        for (other in listOf<String?>(null) + seasons) {
            if (other != season) set(alias(other), PackageManager.COMPONENT_ENABLED_STATE_DISABLED)
        }
    }

    private fun set(c: ComponentName, state: Int) {
        if (packageManager.getComponentEnabledSetting(c) != state) {
            packageManager.setComponentEnabledSetting(c, state, PackageManager.DONT_KILL_APP)
        }
    }
}
