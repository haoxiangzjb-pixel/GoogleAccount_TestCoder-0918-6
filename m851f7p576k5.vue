<template>
  <div class="login-container">
    <form @submit.prevent="onSubmit" class="login-form">
      <h2>Вход в систему</h2>
      
      <div class="form-group">
        <label for="email">Email:</label>
        <input
          type="email"
          id="email"
          v-model="email"
          required
          placeholder="Введите ваш email"
          class="form-control"
        />
      </div>
      
      <div class="form-group">
        <label for="password">Пароль:</label>
        <input
          type="password"
          id="password"
          v-model="password"
          required
          placeholder="Введите ваш пароль"
          class="form-control"
        />
      </div>
      
      <div class="form-group">
        <button type="submit" :disabled="!isValid" class="btn-login">
          Войти
        </button>
      </div>
      
      <div class="form-group">
        <p v-if="error" class="error-message">{{ error }}</p>
      </div>
    </form>
  </div>
</template>

<script>
export default {
  name: 'LoginForm',
  data() {
    return {
      email: '',
      password: '',
      error: ''
    }
  },
  computed: {
    isValid() {
      // Проверяем, что email и пароль не пустые
      return this.email.trim() !== '' && this.password.trim() !== ''
    }
  },
  methods: {
    async onSubmit() {
      // Сброс ошибки при новой попытке входа
      this.error = ''
      
      try {
        // Здесь можно добавить логику для отправки данных на сервер
        console.log('Попытка входа с:', { email: this.email, password: this.password })
        
        // Имитация асинхронного запроса
        await new Promise(resolve => setTimeout(resolve, 1000))
        
        // Пример валидации (в реальном приложении проверка будет на сервере)
        if (this.email === 'admin@example.com' && this.password === 'password') {
          console.log('Успешный вход!')
          // Здесь можно выполнить перенаправление или сохранить токен
        } else {
          this.error = 'Неверный email или пароль'
        }
      } catch (err) {
        this.error = 'Произошла ошибка при попытке входа'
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
  background-color: #f5f5f5;
}

.login-form {
  background: white;
  padding: 2rem;
  border-radius: 8px;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
  width: 100%;
  max-width: 400px;
}

.form-group {
  margin-bottom: 1rem;
}

label {
  display: block;
  margin-bottom: 0.5rem;
  font-weight: bold;
}

.form-control {
  width: 100%;
  padding: 0.75rem;
  border: 1px solid #ddd;
  border-radius: 4px;
  font-size: 1rem;
  box-sizing: border-box;
}

.btn-login {
  width: 100%;
  padding: 0.75rem;
  background-color: #007bff;
  color: white;
  border: none;
  border-radius: 4px;
  font-size: 1rem;
  cursor: pointer;
}

.btn-login:hover:not(:disabled) {
  background-color: #0056b3;
}

.btn-login:disabled {
  background-color: #cccccc;
  cursor: not-allowed;
}

.error-message {
  color: #dc3545;
  text-align: center;
  margin-top: 0.5rem;
}
</style>