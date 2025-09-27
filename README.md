# Wamdha v2

## Live Demo
- **URL:** https://drive.google.com/file/d/1h1nRgHixDDM8uq8smidIyLFnn9OnhHc3/view?usp=sharing
- **Demo Video:** https://youtu.be/FbnbJ5h0zb4?feature=shared

## What I Built
- Feature 1: User Authentication & Profiles  
  Implemented login/signup using AWS Amplify Auth. Users can sign in, sign up, and their data is securely stored in the backend.  
- Feature 2: Home Page with Categories  
  Books are displayed under New, Hot, and History categories, efficiently fetched with caching to reduce redundant requests.  
- Feature 3: Caching System  
  Integrated Hive for offline-first support. Once a book or thumbnail is loaded, it is cached to ensure smooth navigation between pages.  
- Feature 4: Theme & Reading Preferences  
  Added light/dark theme toggle and customizable reading settings via Provider state management.  
- Feature 5: Profile with Stats & Achievements  
  Tracks reading minutes, number of pages read, and achievements such as First Book Read and Striker (10 Hours of Reading).  

## Before/After Comparison
| MVP Version | V2 Version |
| Problem: Only basic book listing with no caching. Data was reloaded on every navigation. | Solution: Implemented Hive-based caching. Data loads instantly when navigating between pages. |
<img width="426" height="862" alt="image" src="https://github.com/user-attachments/assets/02180e07-780d-4eaa-8bf9-d6f9de0aeeab" />

<img width="307" height="660" alt="image" src="https://github.com/user-attachments/assets/3414c752-6766-43fd-81d9-8c4ac152a18f" />

| Problem: No user personalization or achievements. | Solution: Added stats tracking and achievement system synced with backend. |
<img width="422" height="862" alt="image" src="https://github.com/user-attachments/assets/c75023b7-485e-4ae9-b7eb-718cfe113fe7" />

<img width="423" height="861" alt="image" src="https://github.com/user-attachments/assets/67660646-172e-45ed-b612-cfc74b63996e" />

| Problem: Limited settings. | Solution: Added expandable settings page with theme toggle and preferences. |
<img width="422" height="862" alt="image" src="https://github.com/user-attachments/assets/3850b944-1649-4b1b-9cf6-5b576b526231" />

<img width="418" height="862" alt="image" src="https://github.com/user-attachments/assets/ce8ea286-2d68-4ff5-b05b-4614ab863691" />

## Technical Stack
- Frontend:  
  Flutter, Single Codebase for Multiple Platforms & Native-like Performance with Consistent UI  
- Backend:  
  AWS Amplify, Simplified Backend Provisioning and Management  
- Key Libraries:  
  - shared_preferences: Storing Key-Value data in Local File  
  - hive: Cache Management System  
  - amplify_flutter: Allows Connection to AWS Amplify  
  - provider: App State Management System  

## Biggest Challenge
Implementing Cache system was difficult. The applicaton code was not built to accept implementing cache system later. Therefore, building the system required refactoring several files. The cache system was sucessfully implemented after 3 weeks of work and research.
