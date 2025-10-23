import psycopg2
from psycopg2 import sql
import os
from typing import Optional

class PostgreSQLConnection:
    """
    A class to handle PostgreSQL database connections using psycopg2
    """
    
    def __init__(self, host: str = "localhost", database: str = "postgres", 
                 user: str = "postgres", password: str = "", port: int = 5432):
        """
        Initialize connection parameters
        """
        self.host = host
        self.database = database
        self.user = user
        self.password = password
        self.port = port
        self.connection = None
        self.cursor = None
    
    def connect(self) -> bool:
        """
        Establish connection to PostgreSQL database
        """
        try:
            self.connection = psycopg2.connect(
                host=self.host,
                database=self.database,
                user=self.user,
                password=self.password,
                port=self.port
            )
            self.cursor = self.connection.cursor()
            print("Successfully connected to PostgreSQL database")
            return True
        except psycopg2.Error as e:
            print(f"Error connecting to PostgreSQL: {e}")
            return False
        except Exception as e:
            print(f"Unexpected error occurred: {e}")
            return False
    
    def execute_query(self, query: str, params: Optional[tuple] = None):
        """
        Execute a SELECT query
        """
        try:
            if params:
                self.cursor.execute(query, params)
            else:
                self.cursor.execute(query)
            return self.cursor.fetchall()
        except psycopg2.Error as e:
            print(f"Error executing query: {e}")
            return None
    
    def execute_command(self, command: str, params: Optional[tuple] = None):
        """
        Execute an INSERT, UPDATE, or DELETE command
        """
        try:
            if params:
                self.cursor.execute(command, params)
            else:
                self.cursor.execute(command)
            self.connection.commit()
            return True
        except psycopg2.Error as e:
            print(f"Error executing command: {e}")
            self.connection.rollback()
            return False
    
    def close_connection(self):
        """
        Close the database connection
        """
        if self.cursor:
            self.cursor.close()
        if self.connection:
            self.connection.close()
        print("PostgreSQL connection closed")


def main():
    """
    Example usage of the PostgreSQLConnection class
    """
    # You can set these values from environment variables for security
    db_host = os.getenv('DB_HOST', 'localhost')
    db_name = os.getenv('DB_NAME', 'postgres')
    db_user = os.getenv('DB_USER', 'postgres')
    db_password = os.getenv('DB_PASSWORD', '')  # In production, use environment variables
    db_port = int(os.getenv('DB_PORT', 5432))
    
    # Create connection instance
    db = PostgreSQLConnection(
        host=db_host,
        database=db_name,
        user=db_user,
        password=db_password,
        port=db_port
    )
    
    # Connect to the database
    if db.connect():
        # Example: Execute a simple query
        result = db.execute_query("SELECT version();")
        if result:
            print("Database version:", result[0][0])
        
        # Close the connection
        db.close_connection()
    else:
        print("Failed to connect to the database")


if __name__ == "__main__":
    main()