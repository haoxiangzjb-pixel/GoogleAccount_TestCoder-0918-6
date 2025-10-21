import { Component, Input } from '@angular/core';

export interface UserProfile {
  id: number;
  firstName: string;
  lastName: string;
  email: string;
  phone: string;
  avatar: string;
  bio: string;
  joinDate: Date;
  isActive: boolean;
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="user-profile-card">
      <div class="profile-header">
        <img [src]="user.avatar" [alt]="'Avatar of ' + user.firstName + ' ' + user.lastName" class="avatar">
        <div class="user-info">
          <h2>{{ user.firstName }} {{ user.lastName }}</h2>
          <p class="email">{{ user.email }}</p>
          <p class="phone">{{ user.phone }}</p>
        </div>
      </div>
      
      <div class="profile-details">
        <p class="bio">{{ user.bio }}</p>
        
        <div class="info-row">
          <span class="label">Member since:</span>
          <span class="value">{{ user.joinDate | date:'longDate' }}</span>
        </div>
        
        <div class="info-row">
          <span class="label">Status:</span>
          <span class="status" [class.active]="user.isActive" [class.inactive]="!user.isActive">
            {{ user.isActive ? 'Active' : 'Inactive' }}
          </span>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .user-profile-card {
      border: 1px solid #ddd;
      border-radius: 8px;
      padding: 20px;
      max-width: 500px;
      box-shadow: 0 2px 4px rgba(0,0,0,0.1);
      font-family: Arial, sans-serif;
    }
    
    .profile-header {
      display: flex;
      align-items: center;
      margin-bottom: 20px;
    }
    
    .avatar {
      width: 80px;
      height: 80px;
      border-radius: 50%;
      margin-right: 15px;
      object-fit: cover;
    }
    
    .user-info h2 {
      margin: 0 0 5px 0;
      color: #333;
    }
    
    .email, .phone {
      margin: 3px 0;
      color: #666;
    }
    
    .profile-details .bio {
      color: #555;
      line-height: 1.5;
      margin-bottom: 15px;
    }
    
    .info-row {
      display: flex;
      margin-bottom: 8px;
    }
    
    .label {
      font-weight: bold;
      min-width: 100px;
      color: #333;
    }
    
    .status {
      padding: 2px 8px;
      border-radius: 4px;
      font-size: 0.9em;
    }
    
    .status.active {
      background-color: #d4edda;
      color: #155724;
    }
    
    .status.inactive {
      background-color: #f8d7da;
      color: #721c24;
    }
  `]
})
export class UserProfileComponent {
  @Input() user!: UserProfile;
}