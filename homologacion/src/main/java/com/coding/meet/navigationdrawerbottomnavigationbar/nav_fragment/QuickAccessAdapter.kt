package com.coding.meet.navigationdrawerbottomnavigationbar.nav_fragment

import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import android.widget.ImageView
import android.widget.TextView
import androidx.recyclerview.widget.RecyclerView
import com.coding.meet.navigationdrawerbottomnavigationbar.R
import com.google.android.material.card.MaterialCardView

data class QuickAccessItem(
    val title: String,
    val description: String,
    val iconRes: Int,
    val backgroundColor: Int,
    val onClick: () -> Unit
)

class QuickAccessAdapter(private val items: List<QuickAccessItem>) :
    RecyclerView.Adapter<QuickAccessAdapter.ViewHolder>() {

    class ViewHolder(view: View) : RecyclerView.ViewHolder(view) {
        val iconBackground: MaterialCardView = view.findViewById(R.id.iconBackground)
        val icon: ImageView = view.findViewById(R.id.ivIcon)
        val title: TextView = view.findViewById(R.id.tvTitle)
        val description: TextView = view.findViewById(R.id.tvDescription)
    }

    override fun onCreateViewHolder(parent: ViewGroup, viewType: Int): ViewHolder {
        val view = LayoutInflater.from(parent.context)
            .inflate(R.layout.item_quick_access, parent, false)
        return ViewHolder(view)
    }

    override fun onBindViewHolder(holder: ViewHolder, position: Int) {
        val item = items[position]
        
        holder.icon.setImageResource(item.iconRes)
        holder.title.text = item.title
        holder.description.text = item.description
        holder.iconBackground.setCardBackgroundColor(item.backgroundColor)
        
        holder.itemView.setOnClickListener { item.onClick() }
    }

    override fun getItemCount() = items.size
}