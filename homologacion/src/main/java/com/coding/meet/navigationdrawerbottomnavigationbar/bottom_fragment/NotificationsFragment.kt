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

class NotificationsFragment : Fragment() {

    private lateinit var notificationsAdapter: NotificationsAdapter
    private lateinit var filtersAdapter: NotificationFiltersAdapter

    override fun onCreateView(
        inflater: LayoutInflater, container: ViewGroup?,
        savedInstanceState: Bundle?
    ): View? {
        return inflater.inflate(R.layout.fragment_notifications, container, false)
    }

    override fun onViewCreated(view: View, savedInstanceState: Bundle?) {
        super.onViewCreated(view, savedInstanceState)
        setupFilters(view)
        setupNotifications(view)
        setupMarkAllButton(view)
    }

    private fun setupFilters(view: View) {
        val filters = listOf(
            NotificationFilter("Todas", 12, R.drawable.ic_settings_24, true) {
                Toast.makeText(requireContext(), "Mostrar todas", Toast.LENGTH_SHORT).show()
            },
            NotificationFilter("Asistencia", 5, R.drawable.ic_add_24, false) {
                Toast.makeText(requireContext(), "Filtrar asistencia", Toast.LENGTH_SHORT).show()
            },
            NotificationFilter("Recordatorios", 3, R.drawable.ic_arrow_right, false) {
                Toast.makeText(requireContext(), "Filtrar recordatorios", Toast.LENGTH_SHORT).show()
            },
            NotificationFilter("Sistema", 4, R.drawable.ic_profile_24, false) {
                Toast.makeText(requireContext(), "Filtrar sistema", Toast.LENGTH_SHORT).show()
            }
        )

        val rvFilters = view.findViewById<RecyclerView>(R.id.rvNotificationFilters)
        rvFilters.layoutManager = LinearLayoutManager(requireContext(), LinearLayoutManager.HORIZONTAL, false)
        filtersAdapter = NotificationFiltersAdapter(filters)
        rvFilters.adapter = filtersAdapter
    }

    private fun setupMarkAllButton(view: View) {
        view.findViewById<View>(R.id.btnMarkAllRead)?.setOnClickListener {
            Toast.makeText(requireContext(), "Todas marcadas como leídas", Toast.LENGTH_SHORT).show()
        }
    }

    private fun setupNotifications(view: View) {
        val recyclerView = view.findViewById<RecyclerView>(R.id.notificationsRecyclerView)
        
        val notifications = listOf(
            Notification(R.drawable.ic_add_24, "Recordatorio de Asistencia", "No olvides registrar tu entrada al llegar", "08:00", true),
            Notification(R.drawable.ic_arrow_right, "Retardo Registrado", "Se registró un retardo de 15 minutos hoy", "08:15", true),
            Notification(R.drawable.ic_settings_24, "Asistencia Confirmada", "Tu asistencia del día ha sido confirmada", "17:00", false),
            Notification(R.drawable.ic_profile_24, "Reporte Mensual", "Tu reporte de asistencia de diciembre está listo", "Ayer", false),
            Notification(R.drawable.ic_add_24, "Recordatorio de Salida", "Recuerda registrar tu salida antes de irte", "16:45", true),
            Notification(R.drawable.ic_settings_24, "Reunión Programada", "Reunión de equipo mañana a las 10:00 AM", "Ayer", false),
            Notification(R.drawable.ic_arrow_right, "Horario Actualizado", "Se actualizó tu horario de trabajo", "Lun", false),
            Notification(R.drawable.ic_profile_24, "Meta Cumplida", "¡Felicidades! 100% de asistencia este mes", "Dom", false),
            Notification(R.drawable.ic_settings_24, "Política Actualizada", "Nueva política de trabajo remoto disponible", "Sáb", false),
            Notification(R.drawable.ic_add_24, "Evaluación Pendiente", "Tienes una evaluación de desempeño pendiente", "Vie", true)
        )

        notificationsAdapter = NotificationsAdapter(notifications) { notification ->
            Toast.makeText(
                requireContext(),
                "Notificación: ${notification.title}",
                Toast.LENGTH_SHORT
            ).show()
        }

        recyclerView.layoutManager = LinearLayoutManager(requireContext())
        recyclerView.adapter = notificationsAdapter
    }

    data class Notification(
        val iconRes: Int,
        val title: String,
        val message: String,
        val time: String,
        val isUnread: Boolean
    )
}