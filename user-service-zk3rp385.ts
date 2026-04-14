import { Injectable } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Observable } from 'rxjs';

export interface User {
  id: number;
  name: string;
  email: string;
  username: string;
  phone: string;
  website: string;
  address?: {
    street: string;
    suite: string;
    city: string;
    zipcode: string;
  };
  company?: {
    name: string;
    catchPhrase: string;
    bs: string;
  };
}

@Injectable({
  providedIn: 'root'
})
export class UserService {
  private apiUrl = 'https://jsonplaceholder.typicode.com/users';

  constructor(private http: HttpClient) {}

  /**
   * Получает список всех пользователей
   */
  getUsers(): Observable<User[]> {
    return this.http.get<User[]>(this.apiUrl);
  }

  /**
   * Получает пользователя по ID
   * @param id - идентификатор пользователя
   */
  getUserById(id: number): Observable<User> {
    return this.http.get<User>(`${this.apiUrl}/${id}`);
  }

  /**
   * Генерирует случайное имя файла
   * @returns строка со случайным именем файла
   */
  generateRandomFileName(): string {
    const chars = 'abcdefghijklmnopqrstuvwxyz0123456789';
    let result = '';
    for (let i = 0; i < 8; i++) {
      result += chars.charAt(Math.floor(Math.random() * chars.length));
    }
    return `data-${result}.json`;
  }

  /**
   * Сохраняет данные в файл со случайным именем
   * @param data - данные для сохранения
   * @returns объект с именем файла и данными
   */
  saveDataToFile<T>(data: T): { fileName: string; data: T } {
    const fileName = this.generateRandomFileName();
    
    // В браузере мы не можем напрямую сохранять файлы на диск
    // Этот метод возвращает имя файла и данные для последующего скачивания
    // Для реального сохранения нужно использовать Blob и создать ссылку для скачивания
    
    console.log(`Data saved to file: ${fileName}`);
    
    return {
      fileName,
      data
    };
  }

  /**
   * Скачивает данные как файл со случайным именем
   * @param data - данные для скачивания
   */
  downloadDataAsFile<T>(data: T): void {
    const { fileName } = this.saveDataToFile(data);
    const jsonString = JSON.stringify(data, null, 2);
    const blob = new Blob([jsonString], { type: 'application/json' });
    
    const url = window.URL.createObjectURL(blob);
    const link = document.createElement('a');
    link.href = url;
    link.download = fileName;
    link.click();
    
    window.URL.revokeObjectURL(url);
  }

  /**
   * Получает пользователей и сохраняет их в файл со случайным именем
   * @returns Observable с результатом сохранения
   */
  getUsersAndSaveToFile(): Observable<{ fileName: string; data: User[] }> {
    return new Observable(observer => {
      this.getUsers().subscribe({
        next: (users) => {
          const result = this.saveDataToFile(users);
          observer.next(result);
          observer.complete();
        },
        error: (error) => {
          observer.error(error);
        }
      });
    });
  }
}
