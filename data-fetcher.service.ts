import { Injectable } from '@angular/core';
import { HttpClient, HttpHeaders } from '@angular/common/http';
import { Observable } from 'rxjs';

export interface DataResponse {
  // Define your data structure here based on your API response
  [key: string]: any;
}

@Injectable({
  providedIn: 'root'
})
export class DataFetcherService {
  private baseUrl = 'https://api.example.com'; // Replace with your actual API base URL

  constructor(private http: HttpClient) { }

  /**
   * GET request method
   * @param endpoint API endpoint to fetch data from
   */
  getData<T = DataResponse>(endpoint: string): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.get<T>(url);
  }

  /**
   * POST request method
   * @param endpoint API endpoint to send data to
   * @param data Data to send in the request body
   */
  postData<T = DataResponse>(endpoint: string, data: any): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    const headers = new HttpHeaders({
      'Content-Type': 'application/json'
    });
    return this.http.post<T>(url, data, { headers });
  }

  /**
   * PUT request method
   * @param endpoint API endpoint to update data at
   * @param data Data to send in the request body
   */
  putData<T = DataResponse>(endpoint: string, data: any): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    const headers = new HttpHeaders({
      'Content-Type': 'application/json'
    });
    return this.http.put<T>(url, data, { headers });
  }

  /**
   * DELETE request method
   * @param endpoint API endpoint to delete data from
   */
  deleteData<T = DataResponse>(endpoint: string): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.delete<T>(url);
  }

  /**
   * Custom request with headers
   * @param endpoint API endpoint to make request to
   * @param options Custom options for the request
   */
  customRequest<T = DataResponse>(endpoint: string, options?: any): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.request<T>(options?.method || 'GET', url, options);
  }
}