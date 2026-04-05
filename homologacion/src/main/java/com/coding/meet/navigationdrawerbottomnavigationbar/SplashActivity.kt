package com.coding.meet.navigationdrawerbottomnavigationbar

import android.content.Intent
import android.os.Bundle
import android.os.Handler
import android.os.Looper
import androidx.appcompat.app.AppCompatActivity

class SplashActivity : AppCompatActivity() {

    private companion object {
        const val SPLASH_DELAY = 2500L // 2.5 segundos
    }

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_splash)

        // Ocultar la barra de estado para pantalla completa
        window.statusBarColor = getColor(R.color.purple_primary)

        // Navegar a MainActivity después del delay
        Handler(Looper.getMainLooper()).postDelayed({
            startActivity(Intent(this, MainActivity::class.java))
            finish()
        }, SPLASH_DELAY)
    }
}