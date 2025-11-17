import { Component, OnInit } from '@angular/core';

interface User {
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

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="profile-container">
      <div class="profile-card">
        <h2>User Profile</h2>
        <div *ngIf="user" class="user-details">
          <div class="profile-header">
            <h3>{{ user.name }}</h3>
            <p class="username">@{{ user.username }}</p>
          </div>
          
          <div class="contact-info">
            <p><strong>Email:</strong> {{ user.email }}</p>
            <p><strong>Phone:</strong> {{ user.phone }}</p>
            <p><strong>Website:</strong> {{ user.website }}</p>
          </div>
          
          <div class="address-info" *ngIf="user.address">
            <h4>Address</h4>
            <p>{{ user.address.street }}, {{ user.address.suite }}</p>
            <p>{{ user.address.city }}, {{ user.address.zipcode }}</p>
          </div>
          
          <div class="company-info" *ngIf="user.company">
            <h4>Company</h4>
            <p>{{ user.company.name }}</p>
            <p>{{ user.company.catchPhrase }}</p>
            <p>{{ user.company.bs }}</p>
          </div>
        </div>
        
        <div *ngIf="!user" class="loading">
          <p>Loading user profile...</p>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .profile-container {
      display: flex;
      justify-content: center;
      padding: 20px;
    }
    
    .profile-card {
      background: white;
      border-radius: 8px;
      box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
      padding: 20px;
      max-width: 500px;
      width: 100%;
    }
    
    .profile-header h3 {
      margin: 0 0 5px 0;
      color: #333;
    }
    
    .username {
      color: #666;
      font-style: italic;
      margin: 0 0 15px 0;
    }
    
    .contact-info p, 
    .address-info p, 
    .company-info p {
      margin: 8px 0;
    }
    
    .address-info h4, 
    .company-info h4 {
      margin: 15px 0 5px 0;
      color: #444;
      border-bottom: 1px solid #eee;
      padding-bottom: 5px;
    }
    
    .loading {
      text-align: center;
      padding: 20px;
      color: #666;
    }
  `]
})
export class UserProfileComponent implements OnInit {
  user: User | null = null;

  ngOnInit(): void {
    // In a real application, this would come from a service
    this.user = {
      id: 1,
      name: 'John Doe',
      email: 'john.doe@example.com',
      username: 'johndoe',
      phone: '(123) 456-7890',
      website: 'johndoe.example.com',
      address: {
        street: 'Kulas Light',
        suite: 'Apt. 556',
        city: 'Gwenborough',
        zipcode: '92998-3874'
      },
      company: {
        name: 'Romaguera-Crona',
        catchPhrase: 'Multi-layered client-server neural-net',
        bs: 'harness real-time e-markets'
      }
    };
  }
}