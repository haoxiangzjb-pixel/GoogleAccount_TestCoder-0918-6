package com.example.toastapp

import android.os.Bundle
import android.widget.Toast
import androidx.appcompat.app.AppCompatActivity

class ToastActivity : AppCompatActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        // Set a simple layout or you can set your own layout
        setContentView(android.R.layout.simple_list_item_1)
        
        // Display a toast message
        val toastMessage = "Hello from Toast Activity!"
        Toast.makeText(this, toastMessage, Toast.LENGTH_SHORT).show()
    }
}