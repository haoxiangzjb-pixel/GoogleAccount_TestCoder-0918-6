import redis
import random
import string

# Create a Redis connection
r = redis.Redis(host='localhost', port=6379, db=0, decode_responses=True)

# Generate a random key and value
random_key = 'key_' + ''.join(random.choices(string.ascii_letters + string.digits, k=8))
random_value = 'value_' + ''.join(random.choices(string.ascii_letters + string.digits, k=10))

# Set the key-value in Redis
r.set(random_key, random_value)

print(f"Set key: {random_key} with value: {random_value}")

# Verify the value was set
retrieved_value = r.get(random_key)
print(f"Retrieved value for {random_key}: {retrieved_value}")