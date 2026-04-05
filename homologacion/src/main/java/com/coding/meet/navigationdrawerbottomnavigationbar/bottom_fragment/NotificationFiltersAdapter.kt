package com.coding.meet.navigationdrawerbottomnavigationbar.bottom_fragment

import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import android.widget.ImageView
import android.widget.TextView
import androidx.recyclerview.widget.RecyclerView
import com.coding.meet.navigationdrawerbottomnavigationbar.R
import com.google.android.material.card.MaterialCardView

data class NotificationFilter(
    val title: String,
    val count: Int,
    val iconRes: Int,
    val isSelected: Boolean = false,
    val onClick: () -> Unit
)

class NotificationFiltersAdapter(private val filters: List<NotificationFilter>) :
    RecyclerView.Adapter<NotificationFiltersAdapter.ViewHolder>() {

    class ViewHolder(view: View) : RecyclerView.ViewHolder(view) {
        val iconBackground: MaterialCardView = view.findViewById(R.id.iconBackground)
        val icon: ImageView = view.findViewById(R.id.ivIcon)
        val title: TextView = view.findViewById(R.id.tvTitle)
        val count: TextView = view.findViewById(R.id.tvCount)
    }

    override fun onCreateViewHolder(parent: ViewGroup, viewType: Int): ViewHolder {
        val view = LayoutInflater.from(parent.context)
            .inflate(R.layout.item_notification_filter, parent, false)
        return ViewHolder(view)
    }

    override fun onBindViewHolder(holder: ViewHolder, position: Int) {
        val filter = filters[position]
        
        holder.icon.setImageResource(filter.iconRes)
        holder.title.text = filter.title
        holder.count.text = filter.count.toString()
        
        holder.itemView.setOnClickListener { filter.onClick() }
    }

    override fun getItemCount() = filters.size
}