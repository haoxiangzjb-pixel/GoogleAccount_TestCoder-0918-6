import { Component, OnInit } from '@angular/core';

export interface UserProfile {
  id: number;
  firstName: string;
  lastName: string;
  email: string;
  phone: string;
  address: string;
  bio: string;
  avatar: string;
  joinDate: Date;
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="profile-container">
      <div class="profile-header">
        <img [src]="userProfile.avatar || 'https://via.placeholder.com/150'" 
             alt="{{userProfile.firstName}} {{userProfile.lastName}}" 
             class="profile-avatar">
        <div class="profile-basic-info">
          <h1>{{userProfile.firstName}} {{userProfile.lastName}}</h1>
          <p class="profile-email">{{userProfile.email}}</p>
          <p class="profile-join-date">Member since: {{userProfile.joinDate | date}}</p>
        </div>
      </div>
      
      <div class="profile-details">
        <div class="detail-item">
          <label>Phone:</label>
          <span>{{userProfile.phone}}</span>
        </div>
        <div class="detail-item">
          <label>Address:</label>
          <span>{{userProfile.address}}</span>
        </div>
        <div class="detail-item">
          <label>Bio:</label>
          <p class="bio">{{userProfile.bio}}</p>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .profile-container {
      max-width: 600px;
      margin: 20px auto;
      padding: 20px;
      border: 1px solid #ddd;
      border-radius: 8px;
      font-family: Arial, sans-serif;
    }
    
    .profile-header {
      display: flex;
      align-items: center;
      margin-bottom: 20px;
    }
    
    .profile-avatar {
      width: 100px;
      height: 100px;
      border-radius: 50%;
      margin-right: 20px;
    }
    
    .profile-basic-info h1 {
      margin: 0 0 10px 0;
      color: #333;
    }
    
    .profile-email {
      color: #666;
      margin: 5px 0;
    }
    
    .profile-join-date {
      color: #888;
      font-size: 0.9em;
    }
    
    .profile-details {
      margin-top: 20px;
    }
    
    .detail-item {
      margin-bottom: 15px;
      padding-bottom: 15px;
      border-bottom: 1px solid #eee;
    }
    
    .detail-item label {
      font-weight: bold;
      color: #555;
      display: inline-block;
      width: 100px;
    }
    
    .detail-item span {
      color: #333;
    }
    
    .bio {
      color: #555;
      line-height: 1.5;
    }
  `]
})
export class UserProfileComponent implements OnInit {
  userProfile: UserProfile = {
    id: 1,
    firstName: 'John',
    lastName: 'Doe',
    email: 'john.doe@example.com',
    phone: '+1 (555) 123-4567',
    address: '123 Main St, New York, NY 10001',
    bio: 'Software developer with 5 years of experience in web development. Passionate about creating user-friendly applications.',
    avatar: 'https://via.placeholder.com/150',
    joinDate: new Date('2022-01-15')
  };

  constructor() { }

  ngOnInit(): void {
  }
}