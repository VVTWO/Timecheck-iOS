package com.coding.meet.navigationdrawerbottomnavigationbar.qr

import android.app.Dialog
import android.graphics.Bitmap
import android.graphics.Color
import android.os.Bundle
import android.view.View
import android.view.ViewGroup
import android.widget.FrameLayout
import android.widget.ImageView
import android.widget.TextView
import androidx.core.os.bundleOf
import androidx.core.view.ViewCompat
import androidx.core.view.WindowInsetsCompat
import androidx.core.view.doOnLayout
import com.coding.meet.navigationdrawerbottomnavigationbar.R
import androidx.fragment.app.DialogFragment
import com.google.android.material.card.MaterialCardView
import com.google.zxing.BarcodeFormat
import com.google.zxing.EncodeHintType
import com.google.zxing.MultiFormatWriter
import com.google.zxing.common.BitMatrix
import com.google.zxing.qrcode.decoder.ErrorCorrectionLevel
import kotlin.math.roundToInt

class QrBottomSheet : DialogFragment() {

    companion object {
        fun newInstance(
            name: String,
            lastName: String,
            position: String,
            id: String,
            validUntil: String
        ) = QrBottomSheet().apply {
            arguments = bundleOf(
                "name" to name,
                "lastName" to lastName,
                "position" to position,
                "id" to id,
                "valid" to validUntil
            )
        }
    }

    override fun onCreateDialog(savedInstanceState: Bundle?): Dialog {
        val dialog = Dialog(requireContext(), android.R.style.Theme_Translucent_NoTitleBar)
        val view = layoutInflater.inflate(R.layout.bottomsheet_qr, null)
        dialog.setContentView(view)
        
        dialog.window?.apply {
            setBackgroundDrawableResource(android.R.color.transparent)
            setDimAmount(0.8f)
            statusBarColor = requireContext().getColor(R.color.orange_primary)
            navigationBarColor = requireContext().getColor(R.color.orange_primary)
        }
        
        // Cerrar al tocar fuera del card
        view.setOnClickListener {
            dismiss()
        }
        
        // Evitar que se cierre al tocar el card
        view.findViewById<MaterialCardView>(R.id.cardQr).setOnClickListener { }

        val name = requireArguments().getString("name").orEmpty()
        val lastName = requireArguments().getString("lastName").orEmpty()
        val position = requireArguments().getString("position").orEmpty()
        val id = requireArguments().getString("id").orEmpty()
        val valid = requireArguments().getString("valid").orEmpty()

        view.findViewById<TextView>(R.id.tvName).text = name
        view.findViewById<TextView>(R.id.tvLastName).text = lastName
        view.findViewById<TextView>(R.id.tvPosition).text = "Puesto: $position"
        view.findViewById<TextView>(R.id.tvId).text = "ID: $id"
        view.findViewById<TextView>(R.id.tvValid).text = "Vigencia: $valid"

        val qrPayload = "ID:$id|NOMBRE:$name $lastName|PUESTO:$position|VIGENCIA:$valid"
        view.findViewById<ImageView>(R.id.ivQR).setImageBitmap(generateQR(qrPayload, 900))

        return dialog
    }

    override fun onStart() {
        super.onStart()
        dialog?.window?.apply {
            statusBarColor = requireContext().getColor(R.color.orange_primary)
            navigationBarColor = requireContext().getColor(R.color.orange_primary)
        }
        
        // Animación simple de entrada
        val cardQr = dialog?.findViewById<MaterialCardView>(R.id.cardQr)
        cardQr?.apply {
            alpha = 0f
            scaleX = 0.8f
            scaleY = 0.8f
            animate()
                .alpha(1f)
                .scaleX(1f)
                .scaleY(1f)
                .setDuration(250)
                .setInterpolator(android.view.animation.OvershootInterpolator())
                .start()
        }
    }

    private fun generateQR(text: String, size: Int): Bitmap {
        val hints = mapOf(
            EncodeHintType.MARGIN to 1,
            EncodeHintType.ERROR_CORRECTION to ErrorCorrectionLevel.M
        )
        val matrix = MultiFormatWriter().encode(text, BarcodeFormat.QR_CODE, size, size, hints)
        return toBitmap(matrix)
    }

    private fun toBitmap(matrix: BitMatrix): Bitmap {
        val w = matrix.width
        val h = matrix.height
        val bmp = Bitmap.createBitmap(w, h, Bitmap.Config.RGB_565)
        for (x in 0 until w) {
            for (y in 0 until h) {
                bmp.setPixel(x, y, if (matrix[x, y]) Color.BLACK else Color.WHITE)
            }
        }
        return bmp
    }

    private fun dp(value: Int): Int =
        (value * resources.displayMetrics.density).roundToInt()
    

}
