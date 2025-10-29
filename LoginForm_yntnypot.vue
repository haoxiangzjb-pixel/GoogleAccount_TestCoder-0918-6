<template>
  <div class="login-container">
    <div class="login-form">
      <h2>Вход в систему</h2>
      <form @submit.prevent="login">
        <div class="form-group">
          <label for="email">Email:</label>
          <input 
            type="email" 
            id="email" 
            v-model="email" 
            placeholder="Введите ваш email"
            required
          />
        </div>
        
        <div class="form-group">
          <label for="password">Пароль:</label>
          <input 
            type="password" 
            id="password" 
            v-model="password" 
            placeholder="Введите ваш пароль"
            required
          />
        </div>
        
        <div class="form-group checkbox-group">
          <input 
            type="checkbox" 
            id="remember" 
            v-model="rememberMe"
          />
          <label for="remember">Запомнить меня</label>
        </div>
        
        <button type="submit" class="login-btn">Войти</button>
      </form>
      
      <div class="login-footer">
        <a href="#" @click.prevent="forgotPassword">Забыли пароль?</a>
        <p>Нет аккаунта? <a href="#" @click.prevent="signUp">Зарегистрироваться</a></p>
      </div>
    </div>
  </div>
</template>

<script>
export default {
  name: 'LoginForm',
  data() {
    return {
      email: '',
      password: '',
      rememberMe: false
    }
  },
  methods: {
    login() {
      // Валидация данных
      if (!this.email || !this.password) {
        alert('Пожалуйста, заполните все поля');
        return;
      }
      
      // Здесь будет логика аутентификации
      console.log('Попытка входа:', {
        email: this.email,
        password: this.password,
        rememberMe: this.rememberMe
      });
      
      // Пример: эмит события для родительского компонента
      this.$emit('login', {
        email: this.email,
        password: this.password,
        rememberMe: this.rememberMe
      });
    },
    forgotPassword() {
      // Логика восстановления пароля
      console.log('Восстановление пароля');
      this.$emit('forgot-password');
    },
    signUp() {
      // Логика регистрации
      console.log('Регистрация');
      this.$emit('sign-up');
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
  padding: 20px;
}

.login-form {
  background: white;
  border-radius: 8px;
  box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
  padding: 30px;
  width: 100%;
  max-width: 400px;
}

.login-form h2 {
  text-align: center;
  margin-bottom: 24px;
  color: #333;
}

.form-group {
  margin-bottom: 16px;
}

.form-group label {
  display: block;
  margin-bottom: 6px;
  font-weight: 500;
  color: #555;
}

.form-group input[type="email"],
.form-group input[type="password"] {
  width: 100%;
  padding: 12px;
  border: 1px solid #ddd;
  border-radius: 4px;
  font-size: 16px;
  box-sizing: border-box;
}

.form-group input:focus {
  outline: none;
  border-color: #007bff;
  box-shadow: 0 0 0 2px rgba(0, 123, 255, 0.25);
}

.checkbox-group {
  display: flex;
  align-items: center;
}

.checkbox-group input[type="checkbox"] {
  width: auto;
  margin-right: 8px;
}

.checkbox-group label {
  margin-bottom: 0;
  margin-left: 8px;
  cursor: pointer;
}

.login-btn {
  width: 100%;
  padding: 12px;
  background-color: #007bff;
  color: white;
  border: none;
  border-radius: 4px;
  font-size: 16px;
  cursor: pointer;
  transition: background-color 0.3s;
}

.login-btn:hover {
  background-color: #0069d9;
}

.login-footer {
  margin-top: 20px;
  text-align: center;
}

.login-footer a {
  color: #007bff;
  text-decoration: none;
}

.login-footer a:hover {
  text-decoration: underline;
}

.login-footer p {
  margin-top: 10px;
  color: #666;
}
</style>