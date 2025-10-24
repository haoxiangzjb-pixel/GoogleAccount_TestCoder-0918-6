#!/usr/bin/env python3
"""
MySQL SELECT Query Script
This script connects to a MySQL database and executes a SELECT query.
"""

import mysql.connector
from mysql.connector import Error
import os
from dotenv import load_dotenv

# Load environment variables from .env file (if exists)
load_dotenv()

def connect_to_mysql():
    """
    Establish connection to MySQL database
    """
    try:
        # Database connection parameters can be set via environment variables
        # or directly in the code below
        connection = mysql.connector.connect(
            host=os.getenv('DB_HOST', 'localhost'),
            port=os.getenv('DB_PORT', 3306),
            database=os.getenv('DB_NAME', 'your_database'),
            user=os.getenv('DB_USER', 'your_username'),
            password=os.getenv('DB_PASSWORD', 'your_password')
        )
        
        if connection.is_connected():
            print("Successfully connected to MySQL database")
            return connection
            
    except Error as e:
        print(f"Error while connecting to MySQL: {e}")
        return None

def execute_select_query(connection, query):
    """
    Execute a SELECT query and return the results
    """
    try:
        cursor = connection.cursor()
        cursor.execute(query)
        
        # Fetch all rows from the executed query
        records = cursor.fetchall()
        
        # Get column names
        column_names = [desc[0] for desc in cursor.description]
        
        print(f"Query executed successfully. Found {len(records)} records.")
        print("Columns:", column_names)
        
        return records, column_names
        
    except Error as e:
        print(f"Error while executing SELECT query: {e}")
        return None, None

def main():
    """
    Main function to connect to MySQL and execute SELECT query
    """
    # Connect to MySQL database
    connection = connect_to_mysql()
    
    if connection is None:
        print("Failed to connect to database. Exiting.")
        return
    
    try:
        # Example SELECT query - modify as needed
        select_query = "SELECT * FROM your_table LIMIT 10;"  # Modify this query as needed
        
        # Execute the SELECT query
        records, columns = execute_select_query(connection, select_query)
        
        if records is not None:
            # Print the results
            print("\nQuery Results:")
            print("-" * 50)
            
            # Print column headers
            print(" | ".join(f"{col:15}" for col in columns))
            print("-" * 50)
            
            # Print each row
            for row in records:
                print(" | ".join(f"{str(val):15}" for val in row))
                
    finally:
        # Close the database connection
        if connection.is_connected():
            connection.close()
            print("\nMySQL connection is closed")

if __name__ == "__main__":
    main()