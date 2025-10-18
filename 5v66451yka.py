#!/usr/bin/env python3
"""
This script creates a SQLite table in a database file.
"""

import sqlite3

def create_database_and_table():
    """Create a SQLite database and a sample table."""
    # Connect to SQLite database (it will be created if it doesn't exist)
    conn = sqlite3.connect('sample_database.db')
    
    # Create a cursor object
    cursor = conn.cursor()
    
    # Create a sample table
    cursor.execute('''
        CREATE TABLE IF NOT EXISTS users (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            email TEXT UNIQUE NOT NULL,
            age INTEGER,
            created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        )
    ''')
    
    # Commit the changes
    conn.commit()
    
    # Close the connection
    conn.close()
    
    print("Database and table created successfully!")

if __name__ == "__main__":
    create_database_and_table()