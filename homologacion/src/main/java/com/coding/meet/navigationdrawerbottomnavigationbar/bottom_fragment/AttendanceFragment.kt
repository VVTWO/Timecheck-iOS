package com.coding.meet.navigationdrawerbottomnavigationbar.bottom_fragment

import android.os.Bundle
import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import android.widget.ImageView
import android.widget.TextView
import androidx.fragment.app.Fragment
import com.coding.meet.navigationdrawerbottomnavigationbar.R
import java.util.*

class AttendanceFragment : Fragment() {

    private lateinit var currentMonthYear: TextView
    private lateinit var btnPreviousMonth: ImageView
    private lateinit var btnNextMonth: ImageView
    private lateinit var selectedDayInfo: TextView
    private lateinit var displayEntryTime: TextView
    private lateinit var displayExitTime: TextView
    private lateinit var displayStatus: TextView
    private lateinit var presentCount: TextView
    private lateinit var lateCount: TextView
    private lateinit var absentCount: TextView
    private var currentCalendar = Calendar.getInstance()
    
    override fun onCreateView(
        inflater: LayoutInflater, container: ViewGroup?,
        savedInstanceState: Bundle?
    ): View? {
        return inflater.inflate(R.layout.fragment_attendance, container, false)
    }

    override fun onViewCreated(view: View, savedInstanceState: Bundle?) {
        super.onViewCreated(view, savedInstanceState)
        setupViews(view)
        setupCalendar(view)
    }
    
    private fun setupViews(view: View) {
        currentMonthYear = view.findViewById(R.id.currentMonthYear)
        btnPreviousMonth = view.findViewById(R.id.btnPreviousMonth)
        btnNextMonth = view.findViewById(R.id.btnNextMonth)
        selectedDayInfo = view.findViewById(R.id.selectedDayInfo)
        displayEntryTime = view.findViewById(R.id.displayEntryTime)
        displayExitTime = view.findViewById(R.id.displayExitTime)
        displayStatus = view.findViewById(R.id.displayStatus)
        presentCount = view.findViewById(R.id.presentCount)
        lateCount = view.findViewById(R.id.lateCount)
        absentCount = view.findViewById(R.id.absentCount)
        
        btnPreviousMonth.setOnClickListener {
            currentCalendar.add(Calendar.MONTH, -1)
            updateCalendar(view)
        }
        
        btnNextMonth.setOnClickListener {
            currentCalendar.add(Calendar.MONTH, 1)
            updateCalendar(view)
        }
    }

    private fun setupCalendar(view: View) {
        updateCalendar(view)
    }
    
    private fun updateCalendar(view: View) {
        // Actualizar título del mes
        val monthNames = arrayOf(
            "Enero", "Febrero", "Marzo", "Abril", "Mayo", "Junio",
            "Julio", "Agosto", "Septiembre", "Octubre", "Noviembre", "Diciembre"
        )
        val monthName = monthNames[currentCalendar.get(Calendar.MONTH)]
        val year = currentCalendar.get(Calendar.YEAR)
        currentMonthYear.text = "$monthName $year"
        
        // Datos hardcodeados simples
        val attendanceData = getHardcodedData()
        updateStatistics(attendanceData)

        // Configurar días del calendario
        val dayIds = arrayOf(
            R.id.day1, R.id.day2, R.id.day3, R.id.day4, R.id.day5, R.id.day6, R.id.day7,
            R.id.day8, R.id.day9, R.id.day10, R.id.day11, R.id.day12, R.id.day13, R.id.day14,
            R.id.day15, R.id.day16, R.id.day17, R.id.day18, R.id.day19, R.id.day20, R.id.day21,
            R.id.day22, R.id.day23, R.id.day24, R.id.day25, R.id.day26, R.id.day27, R.id.day28,
            R.id.day29, R.id.day30, R.id.day31, R.id.day32, R.id.day33, R.id.day34, R.id.day35
        )

        // Calcular días del mes actual
        val tempCalendar = currentCalendar.clone() as Calendar
        tempCalendar.set(Calendar.DAY_OF_MONTH, 1)
        val daysInMonth = tempCalendar.getActualMaximum(Calendar.DAY_OF_MONTH)
        val startDayOfWeek = (tempCalendar.get(Calendar.DAY_OF_WEEK) - 1) % 7

        for (i in dayIds.indices) {
            val dayView = view.findViewById<View>(dayIds[i])
            val dayNumber = dayView.findViewById<TextView>(R.id.dayNumber)
            val indicator = dayView.findViewById<View>(R.id.attendanceIndicator)

            val dayOfMonth = i - startDayOfWeek + 1

            if (dayOfMonth in 1..daysInMonth) {
                dayNumber.text = dayOfMonth.toString()
                dayView.visibility = View.VISIBLE

                // Configurar indicador de asistencia
                val record = attendanceData[dayOfMonth]
                if (record != null) {
                    indicator.visibility = View.VISIBLE
                    indicator.setBackgroundResource(
                        when (record.type) {
                            "PRESENT" -> R.drawable.attendance_present
                            "LATE" -> R.drawable.attendance_late
                            "ABSENT" -> R.drawable.attendance_absent
                            else -> R.drawable.attendance_present
                        }
                    )
                } else {
                    indicator.visibility = View.GONE
                }

                // Click listener para mostrar detalles
                dayView.setOnClickListener {
                    showDaySchedule(dayOfMonth, record, monthName)
                }
            } else {
                dayView.visibility = View.INVISIBLE
            }
        }
    }
    
    private fun getHardcodedData(): Map<Int, SimpleRecord> {
        // Datos que siempre se muestran, sin importar mes/año
        return mapOf(
            1 to SimpleRecord("PRESENT", "8:00 AM", "5:00 PM"),
            2 to SimpleRecord("PRESENT", "7:58 AM", "5:02 PM"),
            3 to SimpleRecord("LATE", "8:15 AM", "5:00 PM"),
            4 to SimpleRecord("PRESENT", "8:02 AM", "5:05 PM"),
            5 to SimpleRecord("PRESENT", "7:55 AM", "4:58 PM"),
            8 to SimpleRecord("PRESENT", "8:00 AM", "5:00 PM"),
            9 to SimpleRecord("PRESENT", "7:59 AM", "5:01 PM"),
            10 to SimpleRecord("LATE", "8:12 AM", "5:00 PM"),
            11 to SimpleRecord("PRESENT", "8:00 AM", "5:00 PM"),
            12 to SimpleRecord("PRESENT", "7:57 AM", "4:59 PM"),
            15 to SimpleRecord("PRESENT", "8:03 AM", "5:02 PM"),
            16 to SimpleRecord("ABSENT", "", ""),
            17 to SimpleRecord("PRESENT", "8:00 AM", "5:00 PM"),
            18 to SimpleRecord("PRESENT", "7:58 AM", "5:01 PM"),
            19 to SimpleRecord("PRESENT", "8:01 AM", "5:00 PM"),
            22 to SimpleRecord("PRESENT", "7:59 AM", "5:02 PM"),
            23 to SimpleRecord("LATE", "8:18 AM", "5:00 PM"),
            24 to SimpleRecord("PRESENT", "8:00 AM", "5:00 PM"),
            26 to SimpleRecord("PRESENT", "8:02 AM", "5:01 PM"),
            29 to SimpleRecord("PRESENT", "8:00 AM", "5:00 PM"),
            30 to SimpleRecord("PRESENT", "7:58 AM", "5:02 PM"),
            31 to SimpleRecord("PRESENT", "8:01 AM", "5:00 PM")
        )
    }

    private fun showDaySchedule(day: Int, record: SimpleRecord?, monthName: String) {
        selectedDayInfo.text = "Día $day de $monthName"
        
        if (record != null) {
            when (record.type) {
                "PRESENT" -> {
                    displayEntryTime.text = record.entryTime
                    displayExitTime.text = record.exitTime
                    displayStatus.text = "✅ Asistencia correcta"
                }
                "LATE" -> {
                    displayEntryTime.text = record.entryTime
                    displayExitTime.text = record.exitTime
                    displayStatus.text = "⚠️ Retardo"
                }
                "ABSENT" -> {
                    displayEntryTime.text = "--:--"
                    displayExitTime.text = "--:--"
                    displayStatus.text = "❌ Falta"
                }
            }
        } else {
            displayEntryTime.text = "--:--"
            displayExitTime.text = "--:--"
            displayStatus.text = "📅 Sin registro"
        }
    }
    
    private fun updateStatistics(attendanceData: Map<Int, SimpleRecord>) {
        var presentCount = 0
        var lateCount = 0
        var absentCount = 0
        
        attendanceData.values.forEach { record ->
            when (record.type) {
                "PRESENT" -> presentCount++
                "LATE" -> lateCount++
                "ABSENT" -> absentCount++
            }
        }
        
        this.presentCount.text = presentCount.toString()
        this.lateCount.text = lateCount.toString()
        this.absentCount.text = absentCount.toString()
    }
    
    data class SimpleRecord(
        val type: String,
        val entryTime: String,
        val exitTime: String
    )
}