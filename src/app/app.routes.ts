import { Routes } from '@angular/router';

export const routes: Routes = [
  {
    path: '',
    redirectTo: '/workouts',
    pathMatch: 'full',
  },
  {
    path: 'auth',
    children: [
      {
        path: 'login',
        loadComponent: () =>
          import('./features/auth/login/login.component').then(
            (c) => c.LoginComponent
          ),
      },
      {
        path: 'register',
        loadComponent: () =>
          import('./features/auth/register/register.component').then(
            (c) => c.RegisterComponent
          ),
      },
      {
        path: '',
        redirectTo: 'login',
        pathMatch: 'full',
      },
    ],
  },
  {
    path: 'workouts',
    children: [
      {
        path: '',
        loadComponent: () =>
          import(
            './features/workouts/workout-list/workout-list.component'
          ).then((c) => c.WorkoutListComponent),
      },
      {
        path: ':id',
        loadComponent: () =>
          import(
            './features/workouts/workout-detail/workout-detail.component'
          ).then((c) => c.WorkoutDetailComponent),
      },
    ],
  },
  {
    path: 'exercises',
    children: [
      {
        path: '',
        loadComponent: () =>
          import(
            './features/exercises/exercise-list/exercise-list.component'
          ).then((c) => c.ExerciseListComponent),
      },
      {
        path: ':id',
        loadComponent: () =>
          import(
            './features/exercises/exercise-detail/exercise-detail.component'
          ).then((c) => c.ExerciseDetailComponent),
      },
    ],
  },
  {
    path: 'profile',
    loadComponent: () =>
      import('./features/profile/profile/profile.component').then(
        (c) => c.ProfileComponent
      ),
  },
  {
    path: '**',
    redirectTo: '/workouts',
  },
];
