#!/usr/bin/env python3
"""
MySQL SELECT Query Script

This script connects to a MySQL database and executes a SELECT query.
"""

import mysql.connector
from mysql.connector import Error
import os


def connect_and_query():
    """
    Connect to MySQL database and execute a SELECT query
    """
    connection = None
    cursor = None
    
    try:
        # Database connection parameters
        # You can set these as environment variables for security
        host = os.getenv('DB_HOST', 'localhost')
        database = os.getenv('DB_NAME', 'your_database')
        user = os.getenv('DB_USER', 'your_username')
        password = os.getenv('DB_PASSWORD', 'your_password')
        port = int(os.getenv('DB_PORT', 3306))
        
        # Establish connection
        connection = mysql.connector.connect(
            host=host,
            database=database,
            user=user,
            password=password,
            port=port
        )
        
        if connection.is_connected():
            print(f"Successfully connected to MySQL database: {database}")
            
            # Create cursor object
            cursor = connection.cursor()
            
            # Example SELECT query - replace this with your actual query
            select_query = "SELECT * FROM your_table LIMIT 10;"  # Modify this query as needed
            
            # Execute the SELECT query
            cursor.execute(select_query)
            
            # Fetch all records
            records = cursor.fetchall()
            
            # Get column names
            column_names = [desc[0] for desc in cursor.description]
            print(f"Columns: {column_names}")
            
            # Print the records
            print(f"Total number of rows: {cursor.rowcount}")
            for row in records:
                print(row)
                
    except Error as e:
        print(f"Error while connecting to MySQL: {e}")
        
    finally:
        # Close connections
        if connection and connection.is_connected():
            if cursor:
                cursor.close()
            connection.close()
            print("MySQL connection is closed")


def connect_and_query_with_where():
    """
    Connect to MySQL database and execute a SELECT query with WHERE clause
    """
    connection = None
    cursor = None
    
    try:
        # Database connection parameters
        host = os.getenv('DB_HOST', 'localhost')
        database = os.getenv('DB_NAME', 'your_database')
        user = os.getenv('DB_USER', 'your_username')
        password = os.getenv('DB_PASSWORD', 'your_password')
        port = int(os.getenv('DB_PORT', 3306))
        
        # Establish connection
        connection = mysql.connector.connect(
            host=host,
            database=database,
            user=user,
            password=password,
            port=port
        )
        
        if connection.is_connected():
            print(f"\nConnected to MySQL database: {database} for WHERE query")
            
            # Create cursor object
            cursor = connection.cursor()
            
            # Example SELECT query with WHERE clause
            select_query = "SELECT * FROM your_table WHERE id > %s LIMIT 5;"  # Modify as needed
            value = (0,)  # Modify the parameter value as needed
            
            # Execute the SELECT query with parameters
            cursor.execute(select_query, value)
            
            # Fetch all records
            records = cursor.fetchall()
            
            # Get column names
            column_names = [desc[0] for desc in cursor.description]
            print(f"Columns: {column_names}")
            
            # Print the records
            print(f"Total number of rows: {cursor.rowcount}")
            for row in records:
                print(row)
                
    except Error as e:
        print(f"Error while connecting to MySQL: {e}")
        
    finally:
        # Close connections
        if connection and connection.is_connected():
            if cursor:
                cursor.close()
            connection.close()
            print("MySQL connection for WHERE query is closed")


if __name__ == "__main__":
    print("Executing MySQL SELECT query...")
    
    # Execute the basic SELECT query
    connect_and_query()
    
    # Execute the SELECT query with WHERE clause
    connect_and_query_with_where()