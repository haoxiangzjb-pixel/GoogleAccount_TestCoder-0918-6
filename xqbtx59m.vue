<template>
  <div class="counter-container">
    <button @click="increment" class="counter-button">
      Click me!
    </button>
    <p class="counter-display">
      Count: {{ count }}
    </p>
  </div>
</template>

<script>
export default {
  name: 'ClickCounter',
  data() {
    return {
      count: 0
    };
  },
  methods: {
    increment() {
      this.count++;
    }
  }
};
</script>

<style scoped>
.counter-container {
  text-align: center;
  padding: 20px;
  font-family: Arial, sans-serif;
}

.counter-button {
  background-color: #42b983;
  color: white;
  border: none;
  padding: 12px 24px;
  font-size: 16px;
  border-radius: 5px;
  cursor: pointer;
  transition: background-color 0.3s;
}

.counter-button:hover {
  background-color: #369970;
}

.counter-display {
  margin-top: 15px;
  font-size: 18px;
  color: #333;
}
</style>
