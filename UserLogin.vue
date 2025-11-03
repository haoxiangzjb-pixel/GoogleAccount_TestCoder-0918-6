<template>
  <div class="login-container">
    <div class="login-card">
      <h2 class="login-title">Вход в аккаунт</h2>
      <form @submit.prevent="onSubmit" class="login-form">
        <div class="input-group">
          <label for="username">Имя пользователя или Email</label>
          <input
            id="username"
            v-model="username"
            type="text"
            placeholder="Введите имя пользователя или email"
            required
            class="form-input"
          />
        </div>

        <div class="input-group">
          <label for="password">Пароль</label>
          <input
            id="password"
            v-model="password"
            type="password"
            placeholder="Введите пароль"
            required
            class="form-input"
          />
        </div>

        <div class="checkbox-group">
          <label class="checkbox-label">
            <input
              v-model="rememberMe"
              type="checkbox"
              class="checkbox-input"
            />
            Запомнить меня
          </label>
        </div>

        <button
          type="submit"
          :disabled="loading"
          class="login-button"
        >
          <span v-if="!loading">Войти</span>
          <span v-else>Вход...</span>
        </button>

        <div v-if="errorMessage" class="error-message">
          {{ errorMessage }}
        </div>
      </form>
    </div>
  </div>
</template>

<script>
export default {
  name: 'UserLogin',
  data() {
    return {
      username: '',
      password: '',
      rememberMe: false,
      loading: false,
      errorMessage: ''
    }
  },
  methods: {
    async onSubmit() {
      this.loading = true;
      this.errorMessage = '';

      try {
        // Simulate authentication process
        await new Promise(resolve => setTimeout(resolve, 1500));
        
        // Here you would normally make an API call to authenticate the user
        console.log('Login attempt with:', {
          username: this.username,
          password: this.password,
          rememberMe: this.rememberMe
        });

        // For demonstration purposes, we'll consider any non-empty credentials as valid
        if (this.username && this.password) {
          alert(`Успешный вход! Добро пожаловать, ${this.username}!`);
        } else {
          this.errorMessage = 'Пожалуйста, введите действительные учетные данные.';
        }
      } catch (error) {
        this.errorMessage = 'Ошибка входа. Пожалуйста, попробуйте снова.';
        console.error('Login error:', error);
      } finally {
        this.loading = false;
      }
    }
  }
}
</script>

<style scoped>
.login-container {
  display: flex;
  justify-content: center;
  align-items: center;
  min-height: 100vh;
  background-color: #f0f2f5;
  padding: 20px;
}

.login-card {
  background: white;
  border-radius: 8px;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
  padding: 30px;
  width: 100%;
  max-width: 400px;
}

.login-title {
  text-align: center;
  margin-bottom: 24px;
  color: #1d1d1d;
  font-size: 24px;
  font-weight: 600;
}

.login-form {
  display: flex;
  flex-direction: column;
}

.input-group {
  margin-bottom: 16px;
}

.input-group label {
  display: block;
  margin-bottom: 6px;
  font-weight: 500;
  color: #333;
}

.form-input {
  width: 100%;
  padding: 12px;
  border: 1px solid #ddd;
  border-radius: 4px;
  font-size: 16px;
  box-sizing: border-box;
}

.form-input:focus {
  outline: none;
  border-color: #007bff;
  box-shadow: 0 0 0 2px rgba(0, 123, 255, 0.25);
}

.checkbox-group {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 20px;
}

.checkbox-label {
  display: flex;
  align-items: center;
  font-size: 14px;
  cursor: pointer;
}

.checkbox-input {
  margin-right: 8px;
}

.login-button {
  background-color: #007bff;
  color: white;
  border: none;
  border-radius: 4px;
  padding: 12px;
  font-size: 16px;
  cursor: pointer;
  transition: background-color 0.2s;
}

.login-button:hover:not(:disabled) {
  background-color: #0069d9;
}

.login-button:disabled {
  background-color: #6c757d;
  cursor: not-allowed;
}

.error-message {
  margin-top: 16px;
  padding: 12px;
  background-color: #f8d7da;
  color: #721c24;
  border: 1px solid #f5c6cb;
  border-radius: 4px;
  text-align: center;
}
</style>