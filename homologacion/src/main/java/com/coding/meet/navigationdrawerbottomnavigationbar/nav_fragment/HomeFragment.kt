package com.coding.meet.navigationdrawerbottomnavigationbar.nav_fragment

import android.os.Bundle
import android.view.View
import android.widget.ImageView
import android.widget.TextView
import android.view.LayoutInflater
import android.view.ViewGroup
import android.widget.Toast
import androidx.core.content.ContextCompat
import androidx.fragment.app.Fragment
import androidx.recyclerview.widget.GridLayoutManager
import androidx.recyclerview.widget.LinearLayoutManager
import androidx.recyclerview.widget.RecyclerView
import com.coding.meet.navigationdrawerbottomnavigationbar.R
import com.coding.meet.navigationdrawerbottomnavigationbar.qr.QrBottomSheet

class HomeFragment : Fragment(R.layout.fragment_home) {

    override fun onViewCreated(view: View, savedInstanceState: Bundle?) {
        super.onViewCreated(view, savedInstanceState)

        // Configurar carrusel de accesos rápidos
        setupQuickAccessCarousel(view)

        val tiles = listOf(
            Tile("Herramientas", android.R.drawable.ic_menu_manage),
            Tile("Compensación", android.R.drawable.ic_menu_info_details),
            Tile("Mis talentos", android.R.drawable.ic_menu_myplaces),
            Tile("Funciones", android.R.drawable.ic_menu_agenda),
            Tile("Tareas", android.R.drawable.ic_menu_edit),
            Tile("Formador", android.R.drawable.ic_menu_my_calendar),
            Tile("Reclutalia", android.R.drawable.ic_menu_add),
            Tile("Principios", android.R.drawable.ic_menu_help),
            Tile("Indicadores", android.R.drawable.ic_menu_info_details),
        )

        val rv = view.findViewById<RecyclerView>(R.id.rvTiles)
        rv.layoutManager = GridLayoutManager(requireContext(), 2)
        rv.adapter = TileAdapter(tiles) { tile ->
            Toast.makeText(requireContext(), tile.title, Toast.LENGTH_SHORT).show()
        }

        view.findViewById<View>(R.id.btnQR)?.setOnClickListener {
            QrBottomSheet.newInstance(
                name = "MARLEN",
                lastName = "Miranda Landa",
                position = "Psicólogo Organizacional",
                id = "1151396",
                validUntil = "17/09/2025"
            ).show(parentFragmentManager, "qr")
        }
    }

    private fun setupQuickAccessCarousel(view: View) {
        val quickAccessItems = listOf(
            QuickAccessItem(
                title = "Registro",
                description = "Marcar entrada y salida",
                iconRes = R.drawable.ic_add_24,
                backgroundColor = ContextCompat.getColor(requireContext(), R.color.purple_primary)
            ) { Toast.makeText(requireContext(), "Registro de Asistencia", Toast.LENGTH_SHORT).show() },
            
            QuickAccessItem(
                title = "Herramientas",
                description = "Configuración y utilidades",
                iconRes = R.drawable.ic_settings_24,
                backgroundColor = ContextCompat.getColor(requireContext(), R.color.purple_light)
            ) { Toast.makeText(requireContext(), "Herramientas", Toast.LENGTH_SHORT).show() },
            
            QuickAccessItem(
                title = "Perfil",
                description = "Mi información personal",
                iconRes = R.drawable.ic_profile_24,
                backgroundColor = ContextCompat.getColor(requireContext(), R.color.purple_dark)
            ) { Toast.makeText(requireContext(), "Perfil", Toast.LENGTH_SHORT).show() },
            
            QuickAccessItem(
                title = "Reportes",
                description = "Historial de asistencia",
                iconRes = R.drawable.ic_arrow_right,
                backgroundColor = ContextCompat.getColor(requireContext(), R.color.jimIcon)
            ) { Toast.makeText(requireContext(), "Reportes", Toast.LENGTH_SHORT).show() }
        )

        val rvQuickAccess = view.findViewById<RecyclerView>(R.id.rvQuickAccess)
        rvQuickAccess.layoutManager = LinearLayoutManager(requireContext(), LinearLayoutManager.HORIZONTAL, false)
        rvQuickAccess.adapter = QuickAccessAdapter(quickAccessItems)
    }
}


data class Tile(val title: String, val iconRes: Int)

class TileAdapter(
    private val items: List<Tile>,
    private val onClick: (Tile) -> Unit
) : RecyclerView.Adapter<TileVH>() {
    override fun onCreateViewHolder(parent: ViewGroup, viewType: Int): TileVH {
        val v = LayoutInflater.from(parent.context).inflate(R.layout.item_tile, parent, false)
        return TileVH(v)
    }
    override fun onBindViewHolder(holder: TileVH, position: Int) = holder.bind(items[position], onClick)
    override fun getItemCount(): Int = items.size
}

class TileVH(itemView: View) : RecyclerView.ViewHolder(itemView) {
    fun bind(item: Tile, onClick: (Tile) -> Unit) {
        val iv = itemView.findViewById<ImageView>(R.id.ivIcon)
        val tv = itemView.findViewById<TextView>(R.id.tvTitle)
        iv.setImageResource(item.iconRes)
        tv.text = item.title
        
        itemView.setOnClickListener { 
            // Animación de click
            itemView.animate()
                .scaleX(0.95f)
                .scaleY(0.95f)
                .setDuration(100)
                .withEndAction {
                    itemView.animate()
                        .scaleX(1.0f)
                        .scaleY(1.0f)
                        .setDuration(100)
                        .start()
                    onClick(item)
                }
                .start()
        }
    }
}
