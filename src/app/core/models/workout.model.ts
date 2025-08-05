import { Exercise } from './exercise.model';

export interface Workout {
  id: string;
  name: string;
  description?: string;
  type: WorkoutType;
  duration: number; // minutes
  exercises: WorkoutExercise[];
  tags: string[];
  difficulty: 'beginner' | 'intermediate' | 'advanced';
  isTemplate: boolean;
  isCustom: boolean;
  createdBy?: string;
  createdAt: Date;
  updatedAt: Date;
}

export interface WorkoutExercise {
  id: string;
  exerciseId: string;
  exercise: Exercise;
  order: number;
  sets: WorkoutSet[];
  restTime: number; // seconds
  notes?: string;
}

export interface WorkoutSet {
  id: string;
  setNumber: number;
  targetReps?: number;
  targetWeight?: number;
  targetDuration?: number; // seconds for time-based exercises
  targetDistance?: number; // meters for distance-based exercises
  isWarmup: boolean;
  isDropset: boolean;
}

export interface WorkoutSession {
  id: string;
  workoutId: string;
  workout: Workout;
  userId: string;
  startTime: Date;
  endTime?: Date;
  exercises: WorkoutSessionExercise[];
  notes?: string;
  completed: boolean;
}

export interface WorkoutSessionExercise {
  id: string;
  workoutExerciseId: string;
  exerciseId: string;
  exercise: Exercise;
  sets: WorkoutSessionSet[];
  notes?: string;
  completed: boolean;
}

export interface WorkoutSessionSet {
  id: string;
  setNumber: number;
  actualReps?: number;
  actualWeight?: number;
  actualDuration?: number;
  actualDistance?: number;
  rpe?: number; // Rate of Perceived Exertion (1-10)
  restTime?: number;
  completed: boolean;
  skipped: boolean;
}

export type WorkoutType = 
  | 'push_pull_legs' 
  | 'upper_lower' 
  | 'full_body' 
  | 'cardio' 
  | 'strength' 
  | 'hypertrophy'
  | 'custom';