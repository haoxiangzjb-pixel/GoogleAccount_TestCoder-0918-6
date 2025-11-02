import { Component, OnInit } from '@angular/core';

interface User {
  id: number;
  name: string;
  email: string;
  phone: string;
  website: string;
  address: {
    street: string;
    suite: string;
    city: string;
    zipcode: string;
  };
  company: {
    name: string;
  };
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="user-profile">
      <h2>User Profile</h2>
      <div *ngIf="user" class="profile-card">
        <h3>{{ user.name }}</h3>
        <p><strong>Email:</strong> {{ user.email }}</p>
        <p><strong>Phone:</strong> {{ user.phone }}</p>
        <p><strong>Website:</strong> {{ user.website }}</p>
        <p><strong>Address:</strong> {{ user.address.street }}, {{ user.address.city }} {{ user.address.zipcode }}</p>
        <p><strong>Company:</strong> {{ user.company.name }}</p>
      </div>
      <div *ngIf="!user" class="loading">
        Loading user profile...
      </div>
    </div>
  `,
  styles: [`
    .user-profile {
      max-width: 600px;
      margin: 20px auto;
      padding: 20px;
      border: 1px solid #ddd;
      border-radius: 8px;
      font-family: Arial, sans-serif;
    }
    
    .profile-card h3 {
      color: #333;
      margin-bottom: 15px;
    }
    
    .profile-card p {
      margin: 8px 0;
      padding: 5px 0;
    }
    
    .loading {
      text-align: center;
      color: #666;
      font-style: italic;
    }
  `]
})
export class UserProfileComponent implements OnInit {
  user: User | null = null;

  ngOnInit(): void {
    // Simulating loading user data (in a real app, this would come from a service)
    this.loadUserProfile();
  }

  loadUserProfile(): void {
    // Mock user data
    this.user = {
      id: 1,
      name: 'John Doe',
      email: 'john.doe@example.com',
      phone: '1-234-567-8900',
      website: 'johndoe.example.com',
      address: {
        street: '123 Main St',
        suite: 'Apt 4B',
        city: 'New York',
        zipcode: '10001'
      },
      company: {
        name: 'Example Corp'
      }
    };
  }
}