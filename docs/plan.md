# Requirements
A small 'logging' app for arborists / ecologists as a POC.
Needs to have:
- Email Login (With verified emails)
- Persistant state:  when app reopens (continue auth journey, also can let user get straight back to their report if they closed the app)
- Save as you go: Save locally after each edit or immediatly when screen locks / app gets backgrounded
- Photos: that compress, get stored on device and queued for upload.
- Statuses: Each form shows as draft / awaiting sync / sync failed / submitted
- Works fully offline: App should have 100% offline capability (excluding auth flow of course) and sync to firebase when connection to internet is made
- Firebase layout: store in users/{uid}/submissions/{id}, repeat this path for photos under Firebase Storage. Additionally extend rules to allows authenticated users only to view and edit this data.
- Map out forms and detive them from their definitions. (All screens, validation, saving and sync use one point of truth)

## Packages to Use
- Riverpod: ideal for state management
- Go Router: Navigate between pages
- Firebase (core, auth, firestore and storage): Allows auth and interaction with firestore and storage.
- sqflite: database on device with a copy of every form, photo etc
- shared preferences: store small saved settings like last screen a user was on
- uuid: create ids on the phone so we don't create duplicates accidentally on a retry
- path + path provider: build file paths for db and photos, also find apps local doc folder
- image picker: take photos with camera or select from gallery
- flutter image compress: compress images before saving so uploads are smaller
- connectivity plus: lets the device sync once connection resumes
- intl: formatting dates cleanly
- geolocator: get a gps location without connection
- flutter map: preview a location also let user pick on map if wanted

## Routes
Simple set of routes for the minimal navigation. 
- /login
- /register
- /verify-email
- /
- /new
- /form/:id
- /submission/:id

If a user isn't signed in they are sent to /login and can only be on /login or /register
Once signed in if they aren't verified they can only be on /verify-email
All other routes are available once signed in and verified

## Plan of Action
Implement auth logic + screens
Implement a router with redirect behaviour
Create models for form types
Implement logic for locally saving, storing online and syncing forms.
Implement first form
Implement home screen to preview forms and their status
Add screen to see form fully
Add remaining form types
Decide on visual direction and implement designs
