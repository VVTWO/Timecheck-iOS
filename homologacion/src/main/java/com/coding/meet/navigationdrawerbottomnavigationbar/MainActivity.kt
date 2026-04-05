package com.coding.meet.navigationdrawerbottomnavigationbar

import androidx.appcompat.app.AppCompatActivity
import android.os.Bundle
import android.view.MenuItem
import android.widget.ImageView
import android.widget.TextView
import android.widget.Toast
import androidx.activity.OnBackPressedCallback
import androidx.appcompat.app.ActionBarDrawerToggle
import androidx.appcompat.widget.Toolbar
import androidx.core.view.GravityCompat
import androidx.drawerlayout.widget.DrawerLayout
import androidx.fragment.app.Fragment
import com.coding.meet.navigationdrawerbottomnavigationbar.nav_fragment.HomeFragment
import com.coding.meet.navigationdrawerbottomnavigationbar.nav_fragment.ProfileFragment
import com.coding.meet.navigationdrawerbottomnavigationbar.nav_fragment.SettingFragment
import com.coding.meet.navigationdrawerbottomnavigationbar.bottom_fragment.CategoriesFragment
import com.coding.meet.navigationdrawerbottomnavigationbar.bottom_fragment.AttendanceFragment
import com.coding.meet.navigationdrawerbottomnavigationbar.bottom_fragment.NotificationsFragment
import com.coding.meet.navigationdrawerbottomnavigationbar.bottom_fragment.ChatFragment
import com.google.android.material.navigation.NavigationView
import com.google.android.material.bottomnavigation.BottomNavigationView

class MainActivity : AppCompatActivity(),NavigationView.OnNavigationItemSelectedListener {

    private val onBackPressedCallback = object : OnBackPressedCallback(true){
        override fun handleOnBackPressed() {
            onBackPressedMethod()
        }

    }

    private fun onBackPressedMethod() {
        if (drawerLayout.isDrawerOpen(GravityCompat.START)){
            drawerLayout.closeDrawer(GravityCompat.START)
        }else{
            finish()
        }
    }

    private lateinit var drawerLayout: DrawerLayout
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        
        // Configurar barra de estado morada
        window.statusBarColor = getColor(R.color.purple_primary)
        
        setContentView(R.layout.activity_main)
        onBackPressedDispatcher.addCallback(this,onBackPressedCallback)

        val toolbar = findViewById<Toolbar>(R.id.toolbar)
        setSupportActionBar(toolbar)
        supportActionBar?.setDisplayShowTitleEnabled(false)

        drawerLayout = findViewById(R.id.drawerLayout)

        val navigationView = findViewById<NavigationView>(R.id.navigationView)
        val header = navigationView.getHeaderView(0)
        val userNameTxt = header.findViewById<TextView>(R.id.userNameTxt)
        val positionTxt = header.findViewById<TextView>(R.id.positionTxt)
        val emailTxt = header.findViewById<TextView>(R.id.emailTxt)
        val profileImg = header.findViewById<ImageView>(R.id.profileImg)
        
        // Establecer datos del perfil
        userNameTxt.text = "MARLEN MIRANDA"
        positionTxt.text = "Psicólogo Organizacional"
        emailTxt.text = "marlen.miranda@empresa.com"


        navigationView.setNavigationItemSelectedListener(this)

        val toggle = ActionBarDrawerToggle(
            this,drawerLayout,toolbar,R.string.open_drawer,R.string.close_drawer)

        drawerLayout.addDrawerListener(toggle)
        toggle.syncState()

        // Setup Bottom Navigation
        val bottomNavigation = findViewById<BottomNavigationView>(R.id.bottomNavigation)
        bottomNavigation.setOnItemSelectedListener { item ->
            when(item.itemId) {
                R.id.bottom_home -> {
                    replaceFragment(HomeFragment())
                    true
                }
                R.id.bottom_category -> {
                    replaceFragment(CategoriesFragment())
                    true
                }
                R.id.bottom_history -> {
                    replaceFragment(AttendanceFragment())
                    true
                }
                R.id.bottom_notification -> {
                    replaceFragment(NotificationsFragment())
                    true
                }
                R.id.bottom_cart -> {
                    replaceFragment(ChatFragment())
                    true
                }
                else -> false
            }
        }

        /// Default Navigation bar Tab Selected
        replaceFragment(HomeFragment())
        navigationView.setCheckedItem(R.id.nav_home)
        bottomNavigation.selectedItemId = R.id.bottom_home
    }

    private fun replaceFragment(fragment: Fragment) {
        supportFragmentManager
            .beginTransaction()
            .replace(R.id.navFragment,fragment)
            .commit()
    }

    override fun onNavigationItemSelected(item: MenuItem): Boolean {
        when(item.itemId){
            R.id.nav_home -> {
                replaceFragment(HomeFragment())
            }
            R.id.nav_profile -> {
                replaceFragment(ProfileFragment())
            }
            R.id.nav_setting -> {
                replaceFragment(SettingFragment())
            }
            R.id.nav_share -> {
                Toast.makeText(this,"Share Clicked",Toast.LENGTH_LONG).show()
            }
            R.id.nav_logout -> {
                Toast.makeText(this,"Logout Clicked",Toast.LENGTH_LONG).show()
            }
        }
        drawerLayout.closeDrawer(GravityCompat.START)
        return true
    }
}