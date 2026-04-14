<template>
  <div>
    <h2>Lista de Usuários</h2>
    
    <!-- Campo de busca -->
    <input 
      v-model="filtro" 
      type="text" 
      placeholder="Buscar por nome..."
    />
    
    <!-- Lista filtrada -->
    <ul>
      <li v-for="usuario in usuariosFiltrados" :key="usuario.id">
        {{ usuario.nome }} - {{ usuario.email }}
      </li>
    </ul>
    
    <p v-if="usuariosFiltrados.length === 0">
      Nenhum usuário encontrado.
    </p>
  </div>
</template>

<script>
export default {
  name: 'ListaUsuarios',
  
  data() {
    return {
      filtro: '',
      usuarios: [
        { id: 1, nome: 'Ana Silva', email: 'ana@email.com' },
        { id: 2, nome: 'Bruno Santos', email: 'bruno@email.com' },
        { id: 3, nome: 'Carla Oliveira', email: 'carla@email.com' },
        { id: 4, nome: 'Daniel Costa', email: 'daniel@email.com' },
        { id: 5, nome: 'Elena Ferreira', email: 'elena@email.com' }
      ]
    }
  },
  
  computed: {
    /**
     * Propriedade computada que filtra a lista de usuários
     * com base no texto digitado no campo de busca
     */
    usuariosFiltrados() {
      if (!this.filtro.trim()) {
        return this.usuarios
      }
      
      const termoBusca = this.filtro.toLowerCase().trim()
      
      return this.usuarios.filter(usuario => 
        usuario.nome.toLowerCase().includes(termoBusca) ||
        usuario.email.toLowerCase().includes(termoBusca)
      )
    }
  }
}
</script>

<style scoped>
div {
  font-family: Arial, sans-serif;
  max-width: 600px;
  margin: 20px auto;
  padding: 20px;
}

input {
  width: 100%;
  padding: 10px;
  margin-bottom: 20px;
  border: 1px solid #ddd;
  border-radius: 4px;
  font-size: 16px;
}

ul {
  list-style-type: none;
  padding: 0;
}

li {
  padding: 10px;
  margin-bottom: 8px;
  background-color: #f9f9f9;
  border-radius: 4px;
  border-left: 4px solid #42b983;
}

p {
  color: #666;
  font-style: italic;
}
</style>
