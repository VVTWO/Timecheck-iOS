package com.coding.meet.navigationdrawerbottomnavigationbar.bottom_fragment

import android.os.Bundle
import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import android.widget.Toast
import androidx.fragment.app.Fragment
import androidx.recyclerview.widget.LinearLayoutManager
import androidx.recyclerview.widget.RecyclerView
import com.coding.meet.navigationdrawerbottomnavigationbar.R

class ChatFragment : Fragment() {

    private lateinit var conversationsAdapter: ConversationsAdapter
    private lateinit var frequentContactsAdapter: FrequentContactsAdapter

    override fun onCreateView(
        inflater: LayoutInflater, container: ViewGroup?,
        savedInstanceState: Bundle?
    ): View? {
        return inflater.inflate(R.layout.fragment_chat, container, false)
    }

    override fun onViewCreated(view: View, savedInstanceState: Bundle?) {
        super.onViewCreated(view, savedInstanceState)
        setupFrequentContacts(view)
        setupConversations(view)
        setupNewChatButton(view)
    }

    private fun setupFrequentContacts(view: View) {
        val frequentContacts = listOf(
            FrequentContact("Ana García", true) {
                Toast.makeText(requireContext(), "Chat con Ana García", Toast.LENGTH_SHORT).show()
            },
            FrequentContact("Carlos Ruiz", true) {
                Toast.makeText(requireContext(), "Chat con Carlos Ruiz", Toast.LENGTH_SHORT).show()
            },
            FrequentContact("María López", false) {
                Toast.makeText(requireContext(), "Chat con María López", Toast.LENGTH_SHORT).show()
            },
            FrequentContact("Luis Martín", true) {
                Toast.makeText(requireContext(), "Chat con Luis Martín", Toast.LENGTH_SHORT).show()
            },
            FrequentContact("Sofia Chen", false) {
                Toast.makeText(requireContext(), "Chat con Sofia Chen", Toast.LENGTH_SHORT).show()
            }
        )

        val rvFrequentContacts = view.findViewById<RecyclerView>(R.id.rvFrequentContacts)
        rvFrequentContacts.layoutManager = LinearLayoutManager(requireContext(), LinearLayoutManager.HORIZONTAL, false)
        frequentContactsAdapter = FrequentContactsAdapter(frequentContacts)
        rvFrequentContacts.adapter = frequentContactsAdapter
    }

    private fun setupNewChatButton(view: View) {
        view.findViewById<View>(R.id.btnNewChat)?.setOnClickListener {
            Toast.makeText(requireContext(), "Nuevo Chat", Toast.LENGTH_SHORT).show()
        }
    }

    private fun setupConversations(view: View) {
        val recyclerView = view.findViewById<RecyclerView>(R.id.conversationsRecyclerView)
        
        val conversations = listOf(
            Conversation("Ana García", "Hola, ¿cómo estás? ¿Nos vemos...", "10:30", 3, true, 0),
            Conversation("Carlos Ruiz", "Perfecto, nos vemos mañana", "09:45", 0, true, 0),
            Conversation("María López", "¿Tienes los documentos listos?", "Ayer", 1, false, 0),
            Conversation("Equipo Desarrollo", "Nueva actualización disponible", "Ayer", 5, false, 0),
            Conversation("Luis Martín", "Gracias por la información", "Lun", 0, false, 0),
            Conversation("Sofia Chen", "¿Podemos revisar el proyecto?", "Lun", 2, true, 0),
            Conversation("Recursos Humanos", "Recordatorio: Reunión mensual", "Dom", 0, false, 0),
            Conversation("Pedro Sánchez", "Todo listo para la presentación", "Dom", 0, false, 0),
            Conversation("Grupo Marketing", "Nuevas estrategias propuestas", "Sáb", 7, false, 0),
            Conversation("Elena Vega", "¡Excelente trabajo en el proyecto!", "Vie", 0, true, 0)
        )

        conversationsAdapter = ConversationsAdapter(conversations) { conversation ->
            // Abrir chat individual
            openChatDetail(conversation)
        }

        recyclerView.layoutManager = LinearLayoutManager(requireContext())
        recyclerView.adapter = conversationsAdapter
    }

    private fun openChatDetail(conversation: Conversation) {
        Toast.makeText(
            requireContext(),
            "Abriendo chat con ${conversation.userName}",
            Toast.LENGTH_SHORT
        ).show()
    }

    data class Conversation(
        val userName: String,
        val lastMessage: String,
        val time: String,
        val unreadCount: Int,
        val isOnline: Boolean,
        val avatarRes: Int
    )
}