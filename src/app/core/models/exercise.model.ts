export interface Exercise {
  id: string;
  name: string;
  category: ExerciseCategory;
  muscleGroups: MuscleGroup[];
  equipment: Equipment[];
  difficulty: Difficulty;
  instructions: string[];
  tips: string[];
  imageUrl?: string;
  videoUrl?: string;
  isCustom: boolean;
  createdBy?: string;
  createdAt: Date;
  updatedAt: Date;
}

export interface ExerciseCategory {
  id: string;
  name: string;
  description: string;
}

export interface MuscleGroup {
  id: string;
  name: string;
  isPrimary: boolean;
}

export interface Equipment {
  id: string;
  name: string;
  category: 'bodyweight' | 'free_weights' | 'machines' | 'cardio' | 'other';
}

export type Difficulty = 'beginner' | 'intermediate' | 'advanced';

export interface ExerciseSearchFilters {
  categories?: string[];
  muscleGroups?: string[];
  equipment?: string[];
  difficulty?: Difficulty[];
  isCustom?: boolean;
  searchTerm?: string;
}