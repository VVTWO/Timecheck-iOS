package com.coding.meet.navigationdrawerbottomnavigationbar.bottom_fragment

import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import android.widget.ImageView
import android.widget.TextView
import androidx.recyclerview.widget.RecyclerView
import com.coding.meet.navigationdrawerbottomnavigationbar.R

class NotificationsAdapter(
    private val notifications: List<NotificationsFragment.Notification>,
    private val onItemClick: (NotificationsFragment.Notification) -> Unit
) : RecyclerView.Adapter<NotificationsAdapter.NotificationViewHolder>() {

    override fun onCreateViewHolder(parent: ViewGroup, viewType: Int): NotificationViewHolder {
        val view = LayoutInflater.from(parent.context)
            .inflate(R.layout.item_notification, parent, false)
        return NotificationViewHolder(view)
    }

    override fun onBindViewHolder(holder: NotificationViewHolder, position: Int) {
        holder.bind(notifications[position])
    }

    override fun getItemCount() = notifications.size

    inner class NotificationViewHolder(itemView: View) : RecyclerView.ViewHolder(itemView) {
        private val notificationIcon: ImageView = itemView.findViewById(R.id.notificationIcon)
        private val notificationTitle: TextView = itemView.findViewById(R.id.notificationTitle)
        private val notificationMessage: TextView = itemView.findViewById(R.id.notificationMessage)
        private val notificationTime: TextView = itemView.findViewById(R.id.notificationTime)
        private val unreadIndicator: View = itemView.findViewById(R.id.unreadIndicator)

        fun bind(notification: NotificationsFragment.Notification) {
            notificationIcon.setImageResource(notification.iconRes)
            notificationTitle.text = notification.title
            notificationMessage.text = notification.message
            notificationTime.text = notification.time

            // Mostrar/ocultar indicador de no leída
            unreadIndicator.visibility = if (notification.isUnread) View.VISIBLE else View.GONE

            itemView.setOnClickListener {
                onItemClick(notification)
            }
        }
    }
}