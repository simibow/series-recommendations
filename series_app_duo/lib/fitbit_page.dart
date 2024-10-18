// import 'package:flutter/material.dart';
// import 'package:fitbitter/fitbitter.dart';


// class FitbitAuthPage extends StatefulWidget {
//   @override
//   _FitbitAuthPageState createState() => _FitbitAuthPageState();
// }

// class _FitbitAuthPageState extends State<FitbitAuthPage> {

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Fitbit Authorization'),
//       ),
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             ElevatedButton(
//               onPressed: () async {
//                 // Optional: customize the authorization scope
//                 //           If this is not specified, by default it will be generated a token pair with rights to access to all data 
//                 //           If you are wrong in specifying the auth scopes, errors will be possible.
//                 //           As an example, here we are requesting access rights to profile and SpO2 data only.
//                 //           The following can be requested: FitbitAuthScope.ACTIVITY, FitbitAuthScope.CARDIO_FITNESS, FitbitAuthScope.HEART_RATE, FitbitAuthScope.LOCATION, FitbitAuthScope.NUTRITION, FitbitAuthScope.OXYGEN_SATURATION, FitbitAuthScope.PROFILE, FitbitAuthScope.RESPIRATORY_RATE, FitbitAuthScope.SETTINGS, FitbitAuthScope.SLEEP, FitbitAuthScope.SOCIAL, FitbitAuthScope.TEMPERATURE
//                 final List<FitbitAuthScope> scopeList = [FitbitAuthScope.PROFILE, FitbitAuthScope.HEART_RATE];
//                 // Optional: customize the token lifetime in seconds. It can be 3600 (1 hour), 28800 (8 hours), 86400 (1 day), 604800 (1 week), 2592000 (30 days), or 31536000 (1 year)
//                 //           If this is not specified, by default it will be 28800.
//                 //           As an example, here we are requesting a lifetime of 3600 seconds
//                 final int expiresIn = 3600;

//                 // Authorize the app and get the Fitbit credentials
//                 FitbitCredentials? fitbitCredentials =
//                     await FitbitConnector.authorize(
//                         clientID: "23PW5L",
//                         clientSecret: "526405e971dfee51a1a0de91259545a6",
//                         redirectUri: "example://fitbit/auth",
//                         callbackUrlScheme: "example",
//                         scopeList: scopeList,
//                         expiresIn: expiresIn);
//                 print(fitbitCredentials);

//                 // Instantiate a proper data manager for heart rate (pulse) data
//                 // FitbitHeartRateDataManager fitbitHeartRateDataManager = FitbitHeartRateDataManager(
//                 //   clientID: "23PW5L", // Replace with your actual client ID
//                 //   clientSecret: "526405e971dfee51a1a0de91259545a6", // Replace with your actual client secret
//                 // );
//                 // FitbitHeartDataManager(clientID: "23PW5L", clientSecret: "526405e971dfee51a1a0de91259545a6");
//                 FitbitHeartDataManager fitbitHeartDataManager = FitbitHeartDataManager(
//                     clientID: "23PW5L",
//                     clientSecret: "526405e971dfee51a1a0de91259545a6",
//                   );
                
//                 //final pulseData = await fitbitHeartDataManager.fetch()
//                 // Fetch yesterday's heart rate data
//                 FitbitHeartRateAPIURL fitbitHeartRateAPIURL = FitbitHeartRateAPIURL.day(
//                   date: DateTime.now(),
//                   fitbitCredentials: fitbitCredentials!,
//                 );
//                 List<FitbitData> fitbitHeartRateData = await fitbitHeartDataManager.fetch(fitbitHeartRateAPIURL);
//                 print(fitbitHeartRateData);

//                 // Use the heart rate data as you want
//                 if (fitbitHeartRateData.isNotEmpty) {
//                   final snackBar = SnackBar(
//                     content: Text('Today your heart rate was ${fitbitHeartRateData[0]} bpm!'),
//                   );
//                   ScaffoldMessenger.of(context).showSnackBar(snackBar);
//                 }
//               },
//               child: Text('Tap to authorize and fetch data'),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }