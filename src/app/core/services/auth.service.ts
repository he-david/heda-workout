import { Injectable } from '@angular/core';
import { BehaviorSubject, Observable } from 'rxjs';
import { User } from '../models/user.model';

@Injectable({
  providedIn: 'root'
})
export class AuthService {
  private currentUserSubject = new BehaviorSubject<User | null>(null);
  public currentUser$ = this.currentUserSubject.asObservable();

  constructor() {
    this.loadUserFromStorage();
  }

  get currentUser(): User | null {
    return this.currentUserSubject.value;
  }

  async login(email: string, password: string): Promise<User> {
    // TODO: Implement actual authentication
    const mockUser: User = {
      id: '1',
      email,
      displayName: email.split('@')[0],
      fitnessGoals: [],
      experienceLevel: 'beginner',
      preferences: {
        defaultRestTime: 90,
        units: 'metric',
        theme: 'auto',
        notifications: {
          workoutReminders: true,
          restTimerAlerts: true,
          progressUpdates: true
        }
      },
      createdAt: new Date(),
      updatedAt: new Date()
    };

    this.setCurrentUser(mockUser);
    return mockUser;
  }

  async register(email: string, password: string, displayName: string): Promise<User> {
    // TODO: Implement actual registration
    const newUser: User = {
      id: Date.now().toString(),
      email,
      displayName,
      fitnessGoals: [],
      experienceLevel: 'beginner',
      preferences: {
        defaultRestTime: 90,
        units: 'metric',
        theme: 'auto',
        notifications: {
          workoutReminders: true,
          restTimerAlerts: true,
          progressUpdates: true
        }
      },
      createdAt: new Date(),
      updatedAt: new Date()
    };

    this.setCurrentUser(newUser);
    return newUser;
  }

  async logout(): Promise<void> {
    this.currentUserSubject.next(null);
    localStorage.removeItem('currentUser');
  }

  isAuthenticated(): boolean {
    return this.currentUser !== null;
  }

  private setCurrentUser(user: User): void {
    this.currentUserSubject.next(user);
    localStorage.setItem('currentUser', JSON.stringify(user));
  }

  private loadUserFromStorage(): void {
    const stored = localStorage.getItem('currentUser');
    if (stored) {
      try {
        const user = JSON.parse(stored);
        this.currentUserSubject.next(user);
      } catch (error) {
        console.error('Error loading user from storage:', error);
        localStorage.removeItem('currentUser');
      }
    }
  }
}