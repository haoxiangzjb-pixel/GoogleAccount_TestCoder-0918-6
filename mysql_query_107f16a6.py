import mysql.connector
import uuid
import os

def execute_mysql_select():
    """
    Executes a SELECT query on MySQL database
    """
    try:
        # Establish connection to MySQL
        connection = mysql.connector.connect(
            host=os.getenv('DB_HOST', 'localhost'),
            user=os.getenv('DB_USER', 'root'),
            password=os.getenv('DB_PASSWORD', ''),
            database=os.getenv('DB_NAME', 'testdb')
        )
        
        if connection.is_connected():
            cursor = connection.cursor()
            
            # Execute a SELECT query (example - you can modify this query as needed)
            select_query = "SELECT * FROM information_schema.tables LIMIT 10;"
            cursor.execute(select_query)
            
            # Fetch all records
            records = cursor.fetchall()
            
            print("Records from the SELECT query:")
            for row in records:
                print(row)
                
            # Get column names
            column_names = [desc[0] for desc in cursor.description]
            print("\nColumn names:", column_names)
            
    except mysql.connector.Error as e:
        print(f"Error while connecting to MySQL: {e}")
        
    finally:
        # Close connections
        if connection.is_connected():
            cursor.close()
            connection.close()
            print("MySQL connection is closed")

if __name__ == "__main__":
    execute_mysql_select()