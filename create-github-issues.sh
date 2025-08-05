#!/bin/bash

# GitHub Issues Creation Script for Workout App
# Run this script after installing GitHub CLI (gh)

echo "Creating GitHub issues for Workout App..."

# Check if gh CLI is installed
if ! command -v gh &> /dev/null
then
    echo "GitHub CLI could not be found. Please install it first:"
    echo "brew install gh"
    echo "or visit: https://cli.github.com/"
    exit 1
fi

# Authentication check
if ! gh auth status &> /dev/null
then
    echo "Please authenticate with GitHub first:"
    echo "gh auth login"
    exit 1
fi

# High Priority Issues
echo "Creating high priority issues..."

gh issue create --title "Implement User Registration System" \
--body "## Description
Implement user registration functionality with email/password authentication.

## Acceptance Criteria
- [ ] User registration form with email, password, and display name fields
- [ ] Password strength validation
- [ ] Email format validation
- [ ] Unique email constraint checking
- [ ] Registration success/error feedback
- [ ] Automatic login after successful registration
- [ ] Form validation with real-time feedback

## Technical Requirements
- Update AuthService.register() method with real backend integration
- Implement form validation using Angular Reactive Forms
- Add password confirmation field
- Handle registration errors gracefully
- Store user session securely

## Related Files
- \`src/app/features/auth/register/register.component.ts\`
- \`src/app/core/services/auth.service.ts\`" \
--label "enhancement,authentication,high priority"

gh issue create --title "Implement User Login System" \
--body "## Description
Implement secure user login functionality with session management.

## Acceptance Criteria
- [ ] Login form with email and password fields
- [ ] Form validation and error handling
- [ ] \"Remember me\" functionality
- [ ] Password reset link
- [ ] Login success/error feedback
- [ ] Redirect to intended page after login
- [ ] Secure session management

## Technical Requirements
- Update AuthService.login() method with real backend integration
- Implement JWT token handling
- Add \"Forgot Password\" functionality
- Handle authentication errors
- Implement auto-logout on token expiry

## Related Files
- \`src/app/features/auth/login/login.component.ts\`
- \`src/app/core/services/auth.service.ts\`" \
--label "enhancement,authentication,high priority"

gh issue create --title "User Onboarding Flow" \
--body "## Description
Create guided onboarding experience for new users to set up their fitness profile.

## Acceptance Criteria
- [ ] Welcome screen with app overview
- [ ] Fitness goals selection
- [ ] Experience level assessment
- [ ] Equipment availability setup
- [ ] Initial preferences configuration
- [ ] Skip/complete onboarding options
- [ ] Progress indicator

## Technical Requirements
- Create multi-step onboarding wizard
- Implement progress tracking
- Add skip functionality
- Store onboarding completion state
- Integrate with user preferences" \
--label "enhancement,onboarding,ux,high priority"

gh issue create --title "Create Exercise Database Structure" \
--body "## Description
Build comprehensive exercise database with categories, muscle groups, and equipment requirements.

## Acceptance Criteria
- [ ] Exercise categories (strength, cardio, flexibility, etc.)
- [ ] Muscle group classifications
- [ ] Equipment requirements
- [ ] Exercise difficulty levels
- [ ] Instructions and form tips
- [ ] Exercise images/videos support
- [ ] Search and filtering capabilities

## Technical Requirements
- Design exercise data schema
- Populate initial exercise database
- Implement search indexing
- Add media storage capabilities
- Create exercise CRUD operations

## Related Files
- \`src/app/core/models/exercise.model.ts\`
- \`src/app/features/exercises/\`" \
--label "enhancement,exercise-database,backend,high priority"

gh issue create --title "Exercise List and Search" \
--body "## Description
Implement exercise browsing with advanced search and filtering capabilities.

## Acceptance Criteria
- [ ] Display exercises in categorized lists
- [ ] Search by exercise name
- [ ] Filter by muscle groups
- [ ] Filter by equipment available
- [ ] Filter by difficulty level
- [ ] Sort by popularity/alphabetical
- [ ] Infinite scroll/pagination
- [ ] Quick exercise preview

## Technical Requirements
- Implement search functionality
- Add advanced filtering options
- Create responsive exercise cards
- Implement virtual scrolling for performance
- Add exercise preview modal

## Related Files
- \`src/app/features/exercises/exercise-list/exercise-list.component.ts\`" \
--label "enhancement,exercise-database,search,high priority"

gh issue create --title "AI Workout Generator" \
--body "## Description
Implement intelligent workout generation based on user preferences and goals.

## Acceptance Criteria
- [ ] Generate workouts based on user goals
- [ ] Consider available equipment
- [ ] Respect user experience level
- [ ] Balance muscle groups
- [ ] Progressive overload implementation
- [ ] Workout duration preferences
- [ ] Exercise substitution logic

## Technical Requirements
- Design workout generation algorithm
- Implement progressive overload logic
- Add exercise substitution rules
- Create workout validation
- Implement A/B testing for algorithms" \
--label "enhancement,ai,workout-generation,high priority"

gh issue create --title "Manual Workout Builder" \
--body "## Description
Drag-and-drop workout builder for custom workout creation.

## Acceptance Criteria
- [ ] Drag-and-drop exercise selection
- [ ] Set/rep/weight configuration
- [ ] Rest time settings
- [ ] Exercise reordering
- [ ] Superset and circuit creation
- [ ] Workout notes and instructions
- [ ] Save and share workouts

## Technical Requirements
- Implement drag-and-drop functionality
- Create exercise configuration forms
- Add workout validation
- Implement superset/circuit logic
- Create workout sharing system

## Related Files
- \`src/app/features/workouts/workout-detail/workout-detail.component.ts\`" \
--label "enhancement,workout-creation,high priority"

gh issue create --title "Progressive Overload System" \
--body "## Description
Automatic progression system that increases weight/reps based on performance.

## Acceptance Criteria
- [ ] Track exercise performance history
- [ ] Calculate 1RM and training loads
- [ ] Suggest weight/rep progressions
- [ ] Handle plateau detection
- [ ] Deload week recommendations
- [ ] User-adjustable progression rates
- [ ] Progress visualization

## Technical Requirements
- Implement progression algorithms
- Add performance tracking
- Create plateau detection logic
- Implement 1RM calculations
- Add progression visualization charts" \
--label "enhancement,progressive-overload,algorithm,high priority"

gh issue create --title "Live Workout Interface" \
--body "## Description
Real-time workout tracking interface with timers and logging.

## Acceptance Criteria
- [ ] Live workout session interface
- [ ] Exercise-by-exercise progression
- [ ] Set completion tracking
- [ ] Rest timer with notifications
- [ ] Quick weight/rep adjustments
- [ ] Set skipping/adding functionality
- [ ] Emergency workout pause/resume

## Technical Requirements
- Create real-time workout component
- Implement timer functionality
- Add notification system
- Create quick adjustment UI
- Implement session state management
- Add offline workout capability

## Related Files
- \`src/app/features/workouts/workout-session/\`" \
--label "enhancement,workout-tracking,real-time,high priority"

gh issue create --title "Workout History and Logs" \
--body "## Description
Comprehensive workout history with detailed session logs.

## Acceptance Criteria
- [ ] Chronological workout history
- [ ] Detailed session summaries
- [ ] Exercise performance comparison
- [ ] Workout duration tracking
- [ ] Volume and intensity metrics
- [ ] Session notes and ratings
- [ ] Export workout data

## Technical Requirements
- Design workout session schema
- Implement history browsing
- Create performance comparison charts
- Add data export functionality
- Implement search and filtering

## Related Files
- \`src/app/core/models/workout.model.ts\`
- \`src/app/features/workouts/workout-history/\`" \
--label "enhancement,workout-history,high priority"

gh issue create --title "Progress Dashboard" \
--body "## Description
Comprehensive dashboard showing workout progress and trends.

## Acceptance Criteria
- [ ] Weekly/monthly progress overview
- [ ] Strength progression charts
- [ ] Volume trend analysis
- [ ] Consistency tracking
- [ ] Goal progress indicators
- [ ] Achievement badges
- [ ] Progress photo comparison

## Technical Requirements
- Implement charting library
- Create analytics calculations
- Design responsive dashboard
- Add goal tracking system
- Implement achievement system
- Create progress photo functionality

## Related Files
- \`src/app/features/analytics/\`" \
--label "enhancement,analytics,dashboard,high priority"

gh issue create --title "Bodyweight/Home Workout Mode" \
--body "## Description
Specialized mode for bodyweight and home workouts without equipment.

## Acceptance Criteria
- [ ] Bodyweight exercise database
- [ ] Equipment-free workout generation
- [ ] Progression schemes for bodyweight exercises
- [ ] Minimal equipment alternatives
- [ ] Space-conscious workout layouts
- [ ] Time-based workout options
- [ ] Beginner bodyweight programs

## Technical Requirements
- Curate bodyweight exercise database
- Implement bodyweight progressions
- Create space-aware workout layouts
- Add time-based workout options
- Implement beginner programs" \
--label "enhancement,bodyweight,home-workouts,high priority"

gh issue create --title "Comprehensive Unit Testing" \
--body "## Description
Achieve comprehensive unit test coverage across the application.

## Acceptance Criteria
- [ ] 90%+ code coverage
- [ ] Service layer testing
- [ ] Component testing
- [ ] Model validation testing
- [ ] Error handling testing
- [ ] Mock service implementations
- [ ] Automated test reporting

## Technical Requirements
- Set up Jest testing framework
- Create comprehensive test suites
- Implement test coverage reporting
- Add CI/CD test automation
- Create testing documentation" \
--label "testing,unit-tests,high priority"

gh issue create --title "End-to-End Testing" \
--body "## Description
Implement end-to-end testing for critical user journeys.

## Acceptance Criteria
- [ ] User registration/login flows
- [ ] Workout creation and execution
- [ ] Progress tracking scenarios
- [ ] Cross-device testing
- [ ] Performance testing
- [ ] Accessibility testing
- [ ] PWA functionality testing

## Technical Requirements
- Set up Playwright testing framework
- Create E2E test scenarios
- Implement cross-browser testing
- Add performance benchmarks
- Create accessibility tests" \
--label "testing,e2e-tests,high priority"

gh issue create --title "Production Deployment Setup" \
--body "## Description
Set up production deployment pipeline and hosting.

## Acceptance Criteria
- [ ] Production build optimization
- [ ] Hosting platform setup
- [ ] Domain configuration
- [ ] SSL certificate setup
- [ ] CDN configuration
- [ ] Environment configuration
- [ ] Monitoring and logging

## Technical Requirements
- Configure build pipeline
- Set up hosting (Vercel/Netlify/Firebase)
- Implement environment management
- Add monitoring tools
- Configure analytics
- Set up error tracking" \
--label "deployment,production,high priority"

echo "High priority issues created successfully!"
echo ""
echo "To create all issues (including medium and low priority), uncomment the sections below."
echo "Total estimated issues: 33"
echo ""
echo "You can view the complete list in GITHUB_ISSUES.md"