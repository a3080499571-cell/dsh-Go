package io.github.ccch1mneyyy.vmengine

import android.app.Activity
import android.os.Bundle
import android.view.Gravity
import android.widget.TextView

/** M1 stub: will host the VM display screen later. */
class VmActivity : Activity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        val tv = TextView(this).apply {
            text = "Android VM Engine (M1 stub)\n\n引擎尚未移植；后续版本将在这里显示虚拟机画面。"
            gravity = Gravity.CENTER
            textSize = 16f
        }
        setContentView(tv)
    }
}
