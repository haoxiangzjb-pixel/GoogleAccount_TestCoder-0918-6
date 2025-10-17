import { Component, Input } from '@angular/core';

interface User {
  id: number;
  name: string;
  email: string;
  username: string;
  phone: string;
  website: string;
  company: {
    name: string;
    catchPhrase: string;
    bs: string;
  };
  address: {
    street: string;
    suite: string;
    city: string;
    zipcode: string;
    geo: {
      lat: string;
      lng: string;
    };
  };
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="profile-container">
      <div class="profile-card">
        <h2>User Profile</h2>
        <div *ngIf="user" class="user-details">
          <h3>{{ user.name }}</h3>
          <p><strong>Username:</strong> {{ user.username }}</p>
          <p><strong>Email:</strong> {{ user.email }}</p>
          <p><strong>Phone:</strong> {{ user.phone }}</p>
          <p><strong>Website:</strong> {{ user.website }}</p>
          
          <div class="address-section">
            <h4>Address</h4>
            <p>{{ user.address.street }}, {{ user.address.suite }}</p>
            <p>{{ user.address.city }}, {{ user.address.zipcode }}</p>
            <p>Coordinates: ({{ user.address.geo.lat }}, {{ user.address.geo.lng }})</p>
          </div>
          
          <div class="company-section">
            <h4>Company</h4>
            <p>{{ user.company.name }}</p>
            <p>Catchphrase: {{ user.company.catchPhrase }}</p>
            <p>BS: {{ user.company.bs }}</p>
          </div>
        </div>
        <div *ngIf="!user" class="no-user">
          <p>No user data available</p>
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
      background: #fff;
      border-radius: 8px;
      box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
      padding: 20px;
      max-width: 500px;
      width: 100%;
    }
    
    .user-details h3 {
      margin-top: 0;
      color: #333;
    }
    
    .user-details p {
      margin: 8px 0;
      color: #555;
    }
    
    .address-section, .company-section {
      margin-top: 15px;
      padding-top: 15px;
      border-top: 1px solid #eee;
    }
    
    .address-section h4, .company-section h4 {
      margin-bottom: 8px;
      color: #444;
    }
    
    .no-user {
      text-align: center;
      color: #888;
      font-style: italic;
    }
  `]
})
export class UserProfileComponent {
  @Input() user: User | null = null;
}