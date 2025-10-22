import { Component, Input } from '@angular/core';

export interface UserProfile {
  id?: number;
  firstName: string;
  lastName: string;
  email: string;
  phone?: string;
  avatar?: string;
  bio?: string;
  joinDate?: Date;
  isActive?: boolean;
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="user-profile-card">
      <div class="profile-header">
        <img 
          *ngIf="user.avatar" 
          [src]="user.avatar" 
          alt="{{user.firstName}} {{user.lastName}}" 
          class="avatar"
        >
        <div *ngIf="!user.avatar" class="default-avatar">
          {{user.firstName.charAt(0)}}{{user.lastName.charAt(0)}}
        </div>
        <div class="user-info">
          <h2>{{user.firstName}} {{user.lastName}}</h2>
          <p *ngIf="user.email" class="email">{{user.email}}</p>
          <p *ngIf="user.phone" class="phone">{{user.phone}}</p>
        </div>
      </div>
      
      <div class="profile-details" *ngIf="user.bio || user.joinDate">
        <div *ngIf="user.bio" class="bio">
          <h3>About</h3>
          <p>{{user.bio}}</p>
        </div>
        
        <div *ngIf="user.joinDate" class="join-date">
          <h3>Member Since</h3>
          <p>{{user.joinDate | date}}</p>
        </div>
      </div>
      
      <div class="status" *ngIf="user.isActive !== undefined">
        <span [class]="'status-indicator ' + (user.isActive ? 'active' : 'inactive')">
          {{user.isActive ? 'Active' : 'Inactive'}}
        </span>
      </div>
    </div>
  `,
  styles: [`
    .user-profile-card {
      border: 1px solid #ddd;
      border-radius: 8px;
      padding: 20px;
      max-width: 400px;
      box-shadow: 0 2px 4px rgba(0,0,0,0.1);
      background-color: white;
    }
    
    .profile-header {
      display: flex;
      align-items: center;
      margin-bottom: 15px;
    }
    
    .avatar {
      width: 60px;
      height: 60px;
      border-radius: 50%;
      margin-right: 15px;
      object-fit: cover;
    }
    
    .default-avatar {
      width: 60px;
      height: 60px;
      border-radius: 50%;
      background-color: #007bff;
      color: white;
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 24px;
      font-weight: bold;
      margin-right: 15px;
    }
    
    .user-info h2 {
      margin: 0 0 5px 0;
      font-size: 1.5em;
    }
    
    .email, .phone {
      margin: 3px 0;
      color: #666;
    }
    
    .profile-details h3 {
      margin: 15px 0 5px 0;
      font-size: 1.1em;
      color: #333;
    }
    
    .bio p {
      margin: 0;
      color: #555;
      line-height: 1.5;
    }
    
    .join-date p {
      margin: 0;
      color: #777;
    }
    
    .status {
      margin-top: 15px;
      text-align: right;
    }
    
    .status-indicator {
      padding: 4px 8px;
      border-radius: 4px;
      font-size: 0.85em;
      font-weight: bold;
    }
    
    .active {
      background-color: #d4edda;
      color: #155724;
    }
    
    .inactive {
      background-color: #f8d7da;
      color: #721c24;
    }
  `]
})
export class UserProfileComponent {
  @Input() user: UserProfile = {
    firstName: 'John',
    lastName: 'Doe',
    email: 'john.doe@example.com',
    phone: '+1 (555) 123-4567',
    bio: 'Software developer with a passion for creating amazing user experiences.',
    joinDate: new Date('2022-01-15'),
    isActive: true
  };
}