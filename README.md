# Video streaming duo app
This is our second DUO app for the semester 4 of Smart Mobile. It's a mobile app that helps users decide what to watch by combining personalized recommendations and an element of surprise. The user can go through a recommendation quiz which narrows down their choice, then they spin a wheel with recommendations that match the provided criteria. After that the user can see details about the recommended movie like its trailer, a synopsis, the rating, etc.

## Features
The app offers several features such as:
##### Spin the wheel
Spin the wheel is one of the most requested by users features. It helps people make decision by offering a gamified feature of randomization. The user spins the wheel by shaking the phone or tapping the wheel. It vibrates and plays a spinning sound. Then the screen with the title pops up with confetti. The user can regenerate (spin again) or decide to proceed with the choice. 

Gamification transforms boring decision-making into an enjoyable experience through playful interactions, while sensory feedback enhances immersion with vibration and sound - randomization reduces decision fatigue, enabling quicker choices.

#### Recommendation quiz
The Recommendation Quiz allows users to receive tailored content suggestions. The quiz assesses user preferences based on responses to questions about genres, current mood, and themes they prefer in movies and shows. This data is used to populate the wheel with relevant suggestions.


##### Time of day 
Depending on time of day e.g. past 7PM, we display a window with feel-good, relaxing movies which could appeal more to people in the evening.

By providing recommendations based on the time of day, users are more likely to find content that resonates with them, increasing the likelihood of prolonged use.

##### Physical activity
By tracking steps we determine how active the user was. If past 5pm the device has recorded only 200 steps, we display a window with uplifting/motivating movies which could boost user's energy. 

By responding to users’ activity levels, the app demonstrates a personalized approach that caters to individual needs, encouraging healthier habits.


## Requirements

### To Run the App
Android: Version 12 or higher.

### To Build the App
IDE: An IDE, such as VS Code.
Flutter and Dart Extensions: Recommended for the IDE of choice.
Android: Android Studio for Android app building.
iOS: Xcode for iOS app building.

## Installation requirements

### Prepare the Environment
Ensure you have Flutter installed along with the necessary IDE and platform-specific tools (Android Studio for Android, Xcode for iOS).

### Run the App
Use the following commands to clean and retrieve dependencies:

- cd series_app_duo
- flutter clean
- flutter pub get
- flutter run

## Dependencies used
Flutter will get you everything you need! Use flutter clean first, to remove all pre-existing dependencies. Then use flutter pub get to get all required dependencies for the app.

- cupertino_icons: ^1.0.8
- flutter_fortune_wheel: ^1.3.1
- async: ^2.11.0
- pedometer: ^4.0.2
- permission_handler: ^11.3.1
- youtube_player_flutter: ^9.1.1

## Resources and references

- https://pub.dev/packages/youtube_player_flutter
