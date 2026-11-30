package com.asdamar.ministerofwar

import android.app.Activity
import android.content.pm.ActivityInfo
import android.os.Bundle
import android.view.Gravity
import android.widget.LinearLayout
import android.widget.TextView

class MainActivity : Activity() {
    companion object {
        init {
            System.loadLibrary("ministerofwar")
        }
    }

    private external fun nativeEngineInfo(): String

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        requestedOrientation = ActivityInfo.SCREEN_ORIENTATION_LANDSCAPE

        val root = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            gravity = Gravity.CENTER
            setBackgroundColor(0xFF111316.toInt())
            setPadding(48, 48, 48, 48)
        }

        val title = TextView(this).apply {
            text = "وزير الحرب — Minister of War"
            textSize = 24f
            setTextColor(0xFFF0B15D.toInt())
            gravity = Gravity.CENTER
        }

        val status = TextView(this).apply {
            text = nativeEngineInfo()
            textSize = 14f
            setTextColor(0xFFE0DDD5.toInt())
            gravity = Gravity.CENTER
            setPadding(0, 24, 0, 0)
        }

        root.addView(title)
        root.addView(status)
        setContentView(root)
    }
}
