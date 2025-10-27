<template>
  <div>
    <h2>Vue Focus Directive Example</h2>
    <input v-focus type="text" placeholder="This input will be focused on mount" />
    <br><br>
    <input type="text" placeholder="This input will NOT be focused" />
    <br><br>
    <input v-focus-with-delay type="text" placeholder="This input will be focused with a delay" />
  </div>
</template>

<script>
export default {
  name: 'FocusDirectiveExample',
  directives: {
    // Basic focus directive
    focus: {
      mounted(el) {
        el.focus();
      }
    },
    // Focus directive with options (e.g., delay)
    'focus-with-delay': {
      mounted(el, binding) {
        const delay = binding.value || 500; // Default to 500ms if no value provided
        setTimeout(() => {
          el.focus();
        }, delay);
      }
    }
  }
}
</script>

<style scoped>
input {
  padding: 8px;
  margin: 5px;
  border: 1px solid #ccc;
  border-radius: 4px;
}
</style>