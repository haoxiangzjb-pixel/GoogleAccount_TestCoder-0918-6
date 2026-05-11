# Exemplo de Blocos de Código em Markdown

Este arquivo demonstra blocos de código com sintaxe destacada em várias linguagens.

## Python

```python
def saudacao(nome):
    """Retorna uma mensagem de saudação personalizada."""
    return f"Olá, {nome}! Bem-vindo ao Python."

# Exemplo de uso
mensagem = saudacao("Desenvolvedor")
print(mensagem)
```

## JavaScript

```javascript
function calcularFatorial(n) {
    if (n === 0 || n === 1) {
        return 1;
    }
    return n * calcularFatorial(n - 1);
}

const resultado = calcularFatorial(5);
console.log(`Fatorial de 5 é: ${resultado}`);
```

## SQL

```sql
SELECT 
    u.nome,
    u.email,
    p.titulo AS projeto
FROM usuarios u
INNER JOIN projetos p ON u.id = p.usuario_id
WHERE u.ativo = TRUE
ORDER BY u.nome ASC;
```

## Bash

```bash
#!/bin/bash

# Script de exemplo para listar arquivos
echo "Listando arquivos do diretório atual:"
ls -la

echo ""
echo "Contando linhas de todos os arquivos .md:"
wc -l *.md
```

## JSON

```json
{
    "projeto": "Exemplo Markdown",
    "versao": "1.0.0",
    "autor": "Desenvolvedor",
    "recursos": [
        "Sintaxe destacada",
        "Múltiplas linguagens",
        "Formatação limpa"
    ],
    "configuracao": {
        "tema": "escuro",
        "fonte": "monospace"
    }
}
```

## CSS

```css
.container {
    display: flex;
    justify-content: center;
    align-items: center;
    min-height: 100vh;
    background-color: #f0f0f0;
}

.botao {
    padding: 12px 24px;
    background-color: #007bff;
    color: white;
    border: none;
    border-radius: 6px;
    cursor: pointer;
    transition: background-color 0.3s ease;
}

.botao:hover {
    background-color: #0056b3;
}
```
