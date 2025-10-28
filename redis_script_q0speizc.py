import redis
import random
import string

def set_redis_key():
    # Connect to Redis (assuming default localhost:6379)
    try:
        r = redis.Redis(host='localhost', port=6379, db=0, decode_responses=True)
        
        # Generate a random key and value
        random_key = 'key_' + ''.join(random.choices(string.ascii_letters + string.digits, k=10))
        random_value = 'value_' + ''.join(random.choices(string.ascii_letters + string.digits, k=15))
        
        # Set the key-value in Redis
        r.set(random_key, random_value)
        
        print(f"Set key: {random_key} with value: {random_value}")
        
        # Verify the value was set
        retrieved_value = r.get(random_key)
        print(f"Retrieved value for {random_key}: {retrieved_value}")
        
        return random_key, random_value
        
    except redis.ConnectionError:
        print("Could not connect to Redis. Please ensure Redis is running.")
        return None, None

if __name__ == "__main__":
    set_redis_key()