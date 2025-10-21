import { Component, Input } from '@angular/core';

export interface UserProfile {
  id: number;
  name: string;
  email: string;
  username: string;
  phone: string;
  website: string;
  company?: {
    name: string;
    catchPhrase?: string;
    bs?: string;
  };
  address?: {
    street: string;
    suite: string;
    city: string;
    zipcode: string;
    geo?: {
      lat: string;
      lng: string;
    };
  };
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="user-profile">
      <h2>User Profile</h2>
      <div *ngIf="user" class="profile-card">
        <h3>{{ user.name }}</h3>
        <p><strong>ID:</strong> {{ user.id }}</p>
        <p><strong>Username:</strong> {{ user.username }}</p>
        <p><strong>Email:</strong> {{ user.email }}</p>
        <p><strong>Phone:</strong> {{ user.phone }}</p>
        <p><strong>Website:</strong> {{ user.website }}</p>
        
        <div *ngIf="user.address" class="address-section">
          <h4>Address</h4>
          <p>{{ user.address.street }}, {{ user.address.suite }}</p>
          <p>{{ user.address.city }}, {{ user.address.zipcode }}</p>
          <div *ngIf="user.address.geo" class="geo">
            <p><strong>Coordinates:</strong> ({{ user.address.geo.lat }}, {{ user.address.geo.lng }})</p>
          </div>
        </div>
        
        <div *ngIf="user.company" class="company-section">
          <h4>Company</h4>
          <p>{{ user.company.name }}</p>
          <p *ngIf="user.company.catchPhrase"><em>{{ user.company.catchPhrase }}</em></p>
          <p *ngIf="user.company.bs"><em>{{ user.company.bs }}</em></p>
        </div>
      </div>
      <div *ngIf="!user" class="no-user">
        <p>No user data available</p>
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
      margin-top: 0;
    }
    
    .profile-card p {
      margin: 8px 0;
    }
    
    .address-section, .company-section {
      margin-top: 15px;
      padding-top: 15px;
      border-top: 1px solid #eee;
    }
    
    .no-user {
      text-align: center;
      color: #666;
    }
    
    .geo {
      font-size: 0.9em;
      color: #777;
    }
  `]
})
export class UserProfileComponent {
  @Input() user: UserProfile | null = null;
}