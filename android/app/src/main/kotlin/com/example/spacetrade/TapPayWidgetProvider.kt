package com.example.spacetrade

import android.appwidget.AppWidgetManager
import android.content.Context
import android.content.SharedPreferences
import android.widget.RemoteViews
import es.antonborri.home_widget.HomeWidgetLaunchIntent
import es.antonborri.home_widget.HomeWidgetProvider

/**
 * Draws the TapPay home screen widget. Called by Android whenever the widget
 * must be redrawn, including after Flutter calls HomeWidget.updateWidget.
 */
class TapPayWidgetProvider : HomeWidgetProvider() {

    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray,
        widgetData: SharedPreferences,
    ) {
        appWidgetIds.forEach { widgetId ->
            val views = RemoteViews(context.packageName, R.layout.tappay_widget)

            // "balance" is written by HomeWidgetSyncService on the Flutter side.
            views.setTextViewText(
                R.id.widget_balance,
                widgetData.getString("balance", "TapPay"),
            )

            // Tapping anywhere on the widget opens the app.
            views.setOnClickPendingIntent(
                R.id.widget_root,
                HomeWidgetLaunchIntent.getActivity(context, MainActivity::class.java),
            )

            appWidgetManager.updateAppWidget(widgetId, views)
        }
    }
}
