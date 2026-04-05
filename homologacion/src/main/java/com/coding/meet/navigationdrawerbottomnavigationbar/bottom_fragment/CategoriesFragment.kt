package com.coding.meet.navigationdrawerbottomnavigationbar.bottom_fragment

import android.os.Bundle
import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import android.widget.TextView
import android.widget.Toast
import androidx.fragment.app.Fragment
import com.coding.meet.navigationdrawerbottomnavigationbar.R

class CategoriesFragment : Fragment() {

    override fun onCreateView(
        inflater: LayoutInflater, container: ViewGroup?,
        savedInstanceState: Bundle?
    ): View? {
        return inflater.inflate(R.layout.fragment_categories, container, false)
    }

    override fun onViewCreated(view: View, savedInstanceState: Bundle?) {
        super.onViewCreated(view, savedInstanceState)
        setupCategories(view)
    }

    private fun setupCategories(view: View) {
        // Reportes
        setupCategoryItem(view, R.id.categoryMonthlyReport, "📊", "Reporte Mensual", "Ver estadísticas del mes")
        setupCategoryItem(view, R.id.categoryWeeklyReport, "📈", "Reporte Semanal", "Ver estadísticas de la semana")
        
        // Configuración
        setupCategoryItem(view, R.id.categorySchedule, "⏰", "Horarios", "Configurar horarios de trabajo")
        setupCategoryItem(view, R.id.categoryPermissions, "🔐", "Permisos", "Gestionar permisos de acceso")
        
        // Solicitudes
        setupCategoryItem(view, R.id.categoryVacations, "🏖️", "Vacaciones", "Solicitar días de vacaciones")
        setupCategoryItem(view, R.id.categorySickLeave, "🏥", "Incapacidad", "Reportar incapacidad médica")
        
        // Herramientas
        setupCategoryItem(view, R.id.categoryExport, "📤", "Exportar", "Exportar datos de asistencia")
        setupCategoryItem(view, R.id.categoryBackup, "💾", "Respaldo", "Crear respaldo de datos")
    }

    private fun setupCategoryItem(view: View, itemId: Int, icon: String, title: String, description: String) {
        val categoryView = view.findViewById<View>(itemId)
        val iconView = categoryView.findViewById<TextView>(R.id.categoryIcon)
        val titleView = categoryView.findViewById<TextView>(R.id.categoryTitle)
        
        iconView.text = icon
        titleView.text = title
        
        categoryView.setOnClickListener {
            Toast.makeText(requireContext(), description, Toast.LENGTH_SHORT).show()
        }
    }
}