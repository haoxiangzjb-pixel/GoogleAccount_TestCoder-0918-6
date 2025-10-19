#!/usr/bin/env python3
"""
MySQL SELECT Query Script
This script connects to a MySQL database and executes a SELECT query.
"""

import mysql.connector
from mysql.connector import Error
import os
from typing import List, Tuple, Optional


def connect_to_mysql(
    host: str = "localhost",
    database: str = "testdb",
    user: str = "root",
    password: str = ""
) -> Optional[mysql.connector.connection.MySQLConnection]:
    """
    Establish a connection to MySQL database
    
    Args:
        host: MySQL server host
        database: Database name
        user: MySQL username
        password: MySQL password
    
    Returns:
        MySQL connection object or None if connection fails
    """
    connection = None
    try:
        connection = mysql.connector.connect(
            host=host,
            database=database,
            user=user,
            password=password
        )
        
        if connection.is_connected():
            print(f"Successfully connected to MySQL database: {database}")
            return connection
    except Error as e:
        print(f"Error while connecting to MySQL: {e}")
        return None


def execute_select_query(connection: mysql.connector.connection.MySQLConnection, query: str) -> List[Tuple]:
    """
    Execute a SELECT query and return the results
    
    Args:
        connection: MySQL connection object
        query: SQL SELECT query string
    
    Returns:
        List of tuples containing query results
    """
    cursor = connection.cursor()
    try:
        cursor.execute(query)
        results = cursor.fetchall()
        return results
    except Error as e:
        print(f"Error executing query: {e}")
        return []
    finally:
        cursor.close()


def get_column_names(connection: mysql.connector.connection.MySQLConnection, query: str) -> List[str]:
    """
    Get column names for a SELECT query
    
    Args:
        connection: MySQL connection object
        query: SQL SELECT query string
    
    Returns:
        List of column names
    """
    cursor = connection.cursor()
    try:
        cursor.execute(query)
        column_names = [i[0] for i in cursor.description]
        return column_names
    except Error as e:
        print(f"Error getting column names: {e}")
        return []
    finally:
        cursor.close()


def main():
    """
    Main function to demonstrate MySQL SELECT query execution
    """
    # Database connection parameters (can be set via environment variables)
    db_config = {
        'host': os.getenv('MYSQL_HOST', 'localhost'),
        'database': os.getenv('MYSQL_DATABASE', 'testdb'),
        'user': os.getenv('MYSQL_USER', 'root'),
        'password': os.getenv('MYSQL_PASSWORD', '')
    }
    
    # Connect to MySQL
    connection = connect_to_mysql(**db_config)
    
    if connection:
        try:
            # Example SELECT query - you can modify this as needed
            select_query = "SELECT * FROM users LIMIT 10;"  # Modify table name as needed
            
            # Get column names
            columns = get_column_names(connection, select_query)
            print(f"Columns: {columns}")
            
            # Execute the SELECT query
            results = execute_select_query(connection, select_query)
            
            # Display results
            print(f"\nQuery Results ({len(results)} rows):")
            print("-" * 50)
            for row in results:
                print(row)
                
        except Exception as e:
            print(f"An error occurred: {e}")
        finally:
            # Close the connection
            if connection.is_connected():
                connection.close()
                print("\nMySQL connection closed.")


if __name__ == "__main__":
    main()