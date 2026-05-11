// Script JavaScript para manipulação do DOM
// Altera o texto de um elemento pelo seu ID

function alterarTextoElemento(id, novoTexto) {
    const elemento = document.getElementById(id);
    
    if (elemento) {
        elemento.textContent = novoTexto;
        console.log(`Texto alterado com sucesso para: "${novoTexto}"`);
        return true;
    } else {
        console.error(`Elemento com ID "${id}" não encontrado.`);
        return false;
    }
}

// Exemplo de uso:
// alterarTextoElemento('meuElemento', 'Novo texto do elemento');

// Também pode ser usado com querySelector para mais flexibilidade
function alterarTextoComSeletor(seletor, novoTexto) {
    const elemento = document.querySelector(seletor);
    
    if (elemento) {
        elemento.textContent = novoTexto;
        console.log(`Texto alterado com sucesso usando seletor "${seletor}"`);
        return true;
    } else {
        console.error(`Nenhum elemento encontrado com o seletor "${seletor}".`);
        return false;
    }
}

// Exemplo de uso com querySelector:
// alterarTextoComSeletor('.minha-classe', 'Texto alterado pela classe');
// alterarTextoComSeletor('#titulo', 'Título atualizado');
