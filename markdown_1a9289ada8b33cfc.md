```python
import os

def saudacao(nome):
    return f'Olá, {nome}!'

print(saudacao('Mundo'))
```

```javascript
const saudacao = (nome) => {
    return `Olá, ${nome}!`;
};

console.log(saudacao('Mundo'));
```

```sql
SELECT nome, email
FROM usuarios
WHERE ativo = true
ORDER BY nome ASC;
```

```bash
#!/bin/bash
echo "Olá, Mundo!"
for i in {1..5}; do
    echo "Contando: $i"
done
```

```json
{
  "nome": "Exemplo",
  "ativo": true,
  "tags": ["markdown", "codigo", "exemplo"]
}
```

```css
.container {
    display: flex;
    justify-content: center;
    align-items: center;
    background-color: #f0f0f0;
}
```
