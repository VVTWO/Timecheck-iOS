package com.coding.meet.navigationdrawerbottomnavigationbar.bottom_fragment

import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import android.widget.ImageView
import android.widget.TextView
import androidx.recyclerview.widget.RecyclerView
import com.coding.meet.navigationdrawerbottomnavigationbar.R

data class FrequentContact(
    val name: String,
    val isOnline: Boolean,
    val onClick: () -> Unit
)

class FrequentContactsAdapter(private val contacts: List<FrequentContact>) :
    RecyclerView.Adapter<FrequentContactsAdapter.ViewHolder>() {

    class ViewHolder(view: View) : RecyclerView.ViewHolder(view) {
        val avatar: ImageView = view.findViewById(R.id.ivAvatar)
        val name: TextView = view.findViewById(R.id.tvName)
        val onlineIndicator: View = view.findViewById(R.id.onlineIndicator)
    }

    override fun onCreateViewHolder(parent: ViewGroup, viewType: Int): ViewHolder {
        val view = LayoutInflater.from(parent.context)
            .inflate(R.layout.item_frequent_contact, parent, false)
        return ViewHolder(view)
    }

    override fun onBindViewHolder(holder: ViewHolder, position: Int) {
        val contact = contacts[position]
        
        holder.name.text = contact.name
        holder.onlineIndicator.visibility = if (contact.isOnline) View.VISIBLE else View.GONE
        
        holder.itemView.setOnClickListener { contact.onClick() }
    }

    override fun getItemCount() = contacts.size
}