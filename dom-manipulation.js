// Função para gerar nome de arquivo aleatório
function generateRandomFileName(extension = 'txt') {
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
    let result = '';
    for (let i = 0; i < 10; i++) {
        result += chars.charAt(Math.floor(Math.random() * chars.length));
    }
    return `${result}.${extension}`;
}

// Função para manipular o DOM
function changeText() {
    // Altera o texto do título
    const titleElement = document.getElementById('main-title');
    if (titleElement) {
        titleElement.textContent = 'Texto Alterado!';
    }
    
    // Altera o texto do parágrafo
    const paragraphElement = document.getElementById('main-paragraph');
    if (paragraphElement) {
        paragraphElement.textContent = 'Este é o novo texto após a manipulação do DOM!';
    }
    
    // Obtém o conteúdo atualizado do documento
    const updatedContent = document.documentElement.outerHTML;
    
    // Gera um nome de arquivo aleatório
    const fileName = generateRandomFileName('html');
    
    // Cria um Blob com o conteúdo
    const blob = new Blob([updatedContent], { type: 'text/html' });
    
    // Cria um link para download
    const link = document.createElement('a');
    link.href = URL.createObjectURL(blob);
    link.download = fileName;
    
    // Simula o clique no link para fazer o download
    document.body.appendChild(link);
    link.click();
    document.body.removeChild(link);
    
    // Libera o objeto URL
    URL.revokeObjectURL(link.href);
    
    console.log(`Arquivo salvo como: ${fileName}`);
}

// Adiciona evento de clique ao botão
document.addEventListener('DOMContentLoaded', function() {
    const button = document.getElementById('change-text-btn');
    if (button) {
        button.addEventListener('click', changeText);
    } else {
        console.error('Botão não encontrado!');
    }
});

// Função para alterar texto automaticamente (caso queira testar sem interação do usuário)
function autoChangeText() {
    // Altera o texto do título
    const titleElement = document.getElementById('main-title');
    if (titleElement) {
        titleElement.textContent = 'Texto Alterado Automaticamente!';
    }
    
    // Altera o texto do parágrafo
    const paragraphElement = document.getElementById('main-paragraph');
    if (paragraphElement) {
        paragraphElement.textContent = 'Este é o novo texto após a manipulação automática do DOM!';
    }
    
    // Obtém o conteúdo atualizado do documento
    const updatedContent = document.documentElement.outerHTML;
    
    // Gera um nome de arquivo aleatório
    const fileName = generateRandomFileName('html');
    
    // Cria um Blob com o conteúdo
    const blob = new Blob([updatedContent], { type: 'text/html' });
    
    // Cria um link para download
    const link = document.createElement('a');
    link.href = URL.createObjectURL(blob);
    link.download = fileName;
    
    // Simula o clique no link para fazer o download
    document.body.appendChild(link);
    link.click();
    document.body.removeChild(link);
    
    // Libera o objeto URL
    URL.revokeObjectURL(link.href);
    
    console.log(`Arquivo salvo como: ${fileName}`);
}