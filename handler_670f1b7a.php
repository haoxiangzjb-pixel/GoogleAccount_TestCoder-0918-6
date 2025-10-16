<?php
// Обработчик формы
if ($_POST) {
    // Пример обработки данных формы
    $name = isset($_POST['name']) ? htmlspecialchars($_POST['name']) : '';
    $email = isset($_POST['email']) ? htmlspecialchars($_POST['email']) : '';
    
    // Здесь можно добавить дополнительную обработку данных
    // Например, сохранение в файл или базу данных
    
    // Простой пример сохранения в текстовый файл
    $data = "Имя: $name\nEmail: $email\n---\n";
    file_put_contents('form_data.txt', $data, FILE_APPEND | LOCK_EX);
    
    echo "Данные формы успешно обработаны и сохранены!";
} else {
    echo "Данные формы не были отправлены методом POST.";
}
?>