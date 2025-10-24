<template>
  <div>
    <h2>Vue自定义聚焦指令示例</h2>
    <input v-focus type="text" placeholder="这个输入框会自动获得焦点" />
    <br><br>
    <input type="text" placeholder="这个输入框不会自动获得焦点" />
    <br><br>
    <input v-focus-once type="text" placeholder="这个输入框只在首次渲染时获得焦点" />
  </div>
</template>

<script>
export default {
  name: 'FocusDirectiveDemo',
  directives: {
    // 自定义聚焦指令 - 每次插入到DOM时都聚焦
    focus: {
      mounted(el) {
        el.focus();
      }
    },
    // 自定义聚焦指令 - 只在首次插入到DOM时聚焦
    focusOnce: {
      mounted(el, binding) {
        // 只在初始渲染时聚焦
        if (!binding.instance._focusOnceInitialized) {
          el.focus();
          binding.instance._focusOnceInitialized = true;
        }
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