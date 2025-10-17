<template>
  <div>
    <h2>Vue自定义聚焦指令示例</h2>
    <input v-focus type="text" placeholder="这个输入框会自动获得焦点" />
    <br><br>
    <input type="text" placeholder="这个输入框不会自动获得焦点" />
    <br><br>
    <input v-focus-on-demand type="text" placeholder="点击按钮使此输入框获得焦点" ref="focusInput" />
    <br><br>
    <button @click="triggerFocus">点击聚焦上面的输入框</button>
  </div>
</template>

<script>
export default {
  name: 'FocusDirective',
  directives: {
    // 全局聚焦指令
    focus: {
      mounted(el) {
        el.focus();
      }
    },
    // 条件聚焦指令
    focusOnDemand: {
      mounted(el, binding) {
        // 指令挂载时并不聚焦，只在需要时聚焦
        if (binding.value) {
          el.focus();
        }
      },
      updated(el, binding) {
        // 当绑定值更新时，根据值决定是否聚焦
        if (binding.value) {
          el.focus();
        }
      }
    }
  },
  methods: {
    triggerFocus() {
      // 通过ref手动聚焦
      this.$refs.focusInput.focus();
    }
  }
}
</script>

<style scoped>
div {
  padding: 20px;
  font-family: Arial, sans-serif;
}

input {
  padding: 8px;
  margin: 5px;
  border: 1px solid #ccc;
  border-radius: 4px;
}

button {
  padding: 8px 15px;
  background-color: #007bff;
  color: white;
  border: none;
  border-radius: 4px;
  cursor: pointer;
}

button:hover {
  background-color: #0056b3;
}
</style>