# User List App

## Overview

This task is intentionally small and designed to take **60 – 75 minutes**. It will be assessed as a commercial grade application. You will fix and extend a tiny SwiftUI feature that interacts with a real public API.

## UserList App

The user list app is a small app that:

- Renders a list of users
- Fetches data from the public API:
    **https://jsonplaceholder.typicode.com/users**
- Shows loading, success, and error states
- Contains bugs

## Your Tasks

### 1. Fix the Existing Bugs

- The list should display user data
- Loading and error states behave properly

SOLUTION
1. Fix forced unwarpping of URL
2. Created User object as Identifiable so that the listview loads properly
3. Fixed the logic of loading and error states 
4. ObservedObject changed to StateObject so that the viewModel is not re-rendered when view is re-created

### 2. Implement the Refresh feature

The refresh button should:

- Trigger a reload of the data
- Show a loading state during refresh

SOLUTION
1. Added a refresh button and made sure it cant be clicked multiple times.
2. Also ensured the states of API call to make sure just one time its called it there are multiple requests
3. Replacing the API response object to loadData User object.

### 3. Add Unit Tests

We want to see your approach towards testing this functionality.

SOLUTION
1. Added Unit test cases for UserViewModel class for success,error & refresh cases.
2. Used Swift Testing instead of XCtest Framework


### 4. EXPLANATION

1. Started with solving the bugs, general code optimisation (forced unwarapping) and displaying data on UI (making User object as Identifiable) .
2. Worked on Refresh functionality. Handled all success and failure states correctly. Made sure that API call is not called multiple times by checking isLoading flag and also redacted refresh button while refreshing.
3. Worked on Unit Test cases only for viewmodel. I have updated it from XCTest framework to Swift Testing. We can add many more layers to API Client and create test classes for all that part but dint do much as its small demo project.

Thank you!
