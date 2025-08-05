export interface User {
  id: string;
  email: string;
  displayName: string;
  photoURL?: string;
  fitnessGoals: FitnessGoal[];
  experienceLevel: ExperienceLevel;
  preferences: UserPreferences;
  createdAt: Date;
  updatedAt: Date;
}

export interface UserPreferences {
  defaultRestTime: number; // seconds
  units: 'metric' | 'imperial';
  theme: 'light' | 'dark' | 'auto';
  notifications: NotificationSettings;
}

export interface NotificationSettings {
  workoutReminders: boolean;
  restTimerAlerts: boolean;
  progressUpdates: boolean;
}

export interface FitnessGoal {
  id: string;
  type: 'strength' | 'endurance' | 'weight_loss' | 'muscle_gain' | 'general_fitness';
  target: number;
  unit: string;
  targetDate?: Date;
  isActive: boolean;
}

export type ExperienceLevel = 'beginner' | 'intermediate' | 'advanced';