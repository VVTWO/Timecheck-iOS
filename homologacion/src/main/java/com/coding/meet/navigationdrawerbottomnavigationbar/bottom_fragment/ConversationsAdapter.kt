package com.coding.meet.navigationdrawerbottomnavigationbar.bottom_fragment

import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import android.widget.ImageView
import android.widget.TextView
import androidx.recyclerview.widget.RecyclerView
import com.coding.meet.navigationdrawerbottomnavigationbar.R

class ConversationsAdapter(
    private val conversations: List<ChatFragment.Conversation>,
    private val onItemClick: (ChatFragment.Conversation) -> Unit
) : RecyclerView.Adapter<ConversationsAdapter.ConversationViewHolder>() {

    override fun onCreateViewHolder(parent: ViewGroup, viewType: Int): ConversationViewHolder {
        val view = LayoutInflater.from(parent.context)
            .inflate(R.layout.item_conversation, parent, false)
        return ConversationViewHolder(view)
    }

    override fun onBindViewHolder(holder: ConversationViewHolder, position: Int) {
        holder.bind(conversations[position])
    }

    override fun getItemCount() = conversations.size

    inner class ConversationViewHolder(itemView: View) : RecyclerView.ViewHolder(itemView) {
        private val userName: TextView = itemView.findViewById(R.id.userName)
        private val lastMessage: TextView = itemView.findViewById(R.id.lastMessage)
        private val messageTime: TextView = itemView.findViewById(R.id.messageTime)
        private val unreadBadge: View = itemView.findViewById(R.id.unreadBadge)
        private val unreadCount: TextView = itemView.findViewById(R.id.unreadCount)

        fun bind(conversation: ChatFragment.Conversation) {
            // Mostrar inicial del nombre
            val initial = conversation.userName.firstOrNull()?.toString()?.uppercase() ?: "?"
            itemView.findViewById<TextView>(R.id.avatarInitial).text = initial
            
            userName.text = conversation.userName
            lastMessage.text = conversation.lastMessage
            messageTime.text = conversation.time

            // Mostrar/ocultar badge de mensajes no leídos
            if (conversation.unreadCount > 0) {
                unreadBadge.visibility = View.VISIBLE
                unreadCount.text = if (conversation.unreadCount > 9) "9+" else conversation.unreadCount.toString()
            } else {
                unreadBadge.visibility = View.GONE
            }

            itemView.setOnClickListener {
                onItemClick(conversation)
            }
        }
    }
}