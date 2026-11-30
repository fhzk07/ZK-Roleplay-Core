package br.com.zkrp.launcher

import android.app.Activity
import android.os.Bundle
import android.content.ClipData
import android.content.ClipboardManager
import android.content.Context
import android.graphics.Color
import android.graphics.Typeface
import android.view.Gravity
import android.widget.Button
import android.widget.LinearLayout
import android.widget.TextView
import android.widget.Toast

class MainActivity : Activity() {
    private val serverAddress = "179.198.105.167:8582"

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)

        window.statusBarColor = Color.rgb(12, 8, 18)
        window.navigationBarColor = Color.rgb(12, 8, 18)

        val root = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            gravity = Gravity.CENTER
            setPadding(28, 36, 28, 36)
            setBackgroundColor(Color.rgb(12, 8, 18))
        }

        val logo = TextView(this).apply {
            text = "ZK RP"
            textSize = 42f
            setTextColor(Color.rgb(190, 90, 255))
            typeface = Typeface.create("sans-serif-black", Typeface.BOLD)
            gravity = Gravity.CENTER
        }

        val subtitle = TextView(this).apply {
            text = "BRASIL  •  ROLEPLAY"
            textSize = 14f
            letterSpacing = 0.18f
            setTextColor(Color.LTGRAY)
            gravity = Gravity.CENTER
        }

        val status = TextView(this).apply {
            text = "SEU MUNDO. SUA HISTÓRIA."
            textSize = 15f
            setTextColor(Color.WHITE)
            gravity = Gravity.CENTER
            setPadding(0, 42, 0, 12)
        }

        val server = TextView(this).apply {
            text = "SERVIDOR\n$serverAddress"
            textSize = 17f
            setTextColor(Color.WHITE)
            gravity = Gravity.CENTER
            setPadding(18, 20, 18, 20)
            setBackgroundColor(Color.rgb(35, 22, 48))
        }

        val copyButton = Button(this).apply {
            text = "COPIAR IP DO SERVIDOR"
            setOnClickListener {
                val clipboard = getSystemService(Context.CLIPBOARD_SERVICE) as ClipboardManager
                clipboard.setPrimaryClip(ClipData.newPlainText("IP ZK RP", serverAddress))
                Toast.makeText(this@MainActivity, "IP copiado!", Toast.LENGTH_SHORT).show()
            }
        }

        val note = TextView(this).apply {
            text = "O acesso ao jogo será integrado após validarmos a compatibilidade com o cliente GTA multiplayer Android."
            textSize = 13f
            setTextColor(Color.LTGRAY)
            gravity = Gravity.CENTER
            setPadding(8, 28, 8, 0)
        }

        root.addView(logo)
        root.addView(subtitle)
        root.addView(status)
        root.addView(server)
        root.addView(copyButton)
        root.addView(note)
        setContentView(root)
    }
}
