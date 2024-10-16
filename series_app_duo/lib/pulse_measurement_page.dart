import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_appauth/flutter_appauth.dart';
import 'package:http/http.dart' as http;

final FlutterAppAuth appAuth = FlutterAppAuth();

const String fitbitClientId = '23PW5L';
const String fitbitClientSecret = '526405e971dfee51a1a0de91259545a6';
const String fitbitRedirectUri = 'example://fitbit/auth';
const String fitbitAuthUri = 'https://www.fitbit.com/oauth2/authorize';
const String fitbitTokenUri = 'https://api.fitbit.com/oauth2/token';

const String fitbitApiBaseUrl = 'https://api.fitbit.com/1/user/-/activities/heart';

class FitbitPulsePage extends StatefulWidget {

  const FitbitPulsePage({Key? key}) : super(key: key);

  @override
  _FitbitPulsePageState createState() => _FitbitPulsePageState();
}

class _FitbitPulsePageState extends State<FitbitPulsePage> {
  String? _accessToken;
  String? _heartRate;

  @override
  void initState() {
    super.initState();
    // Start authentication with the provided code
    authenticateWithFitbit();
  }

  Future<void> authenticateWithFitbit() async {
    try {
      // print("Starting Fitbit authorization with code: $code");
      // OAuth 2.0 authorization request
      final AuthorizationTokenResponse? result = await appAuth.authorizeAndExchangeCode(
        AuthorizationTokenRequest(
          fitbitClientId,
          fitbitRedirectUri,
          serviceConfiguration: AuthorizationServiceConfiguration(
            authorizationEndpoint: fitbitAuthUri,
            tokenEndpoint: fitbitTokenUri,
          ),
          scopes: ['heartrate', 'profile'],
          clientSecret: fitbitClientSecret,
        ),
      );

      if (result != null && result.accessToken != null) {
        print("Authorization successful! Access token: ${result.accessToken}");
        setState(() {
          _accessToken = result.accessToken;
        });

        // Fetch heart rate data using the access token
        await fetchHeartRateData();
      } else {
        print("Authorization result is null or access token is missing.");
      }
    } catch (e) {
      print("Error during Fitbit authentication: $e");
    }
  }

  Future<void> fetchHeartRateData() async {
    try {
      if (_accessToken == null) {
        print("Access token is null, cannot fetch data.");
        return;
      }
      print("Fetching heart rate data...");

      // Make the API request to fetch heart rate data
      final response = await http.get(
        Uri.parse('$fitbitApiBaseUrl/date/today/1d.json'),
        headers: {
          'Authorization': 'Bearer $_accessToken',
        },
      );

      if (response.statusCode == 200) {
        print('Heart rate data fetched successfully!');
        // Parse heart rate data
        final Map<String, dynamic> data = jsonDecode(response.body);
        if (data['activities-heart'] != null && data['activities-heart'].isNotEmpty) {
        setState(() {
          _heartRate = data['activities-heart'][0]['value']['restingHeartRate'].toString();
          print("Heart rate fetched: $_heartRate");
        });
      } else {
        print("No heart rate data found in the response.");
      }
      } else {
        print('Failed to load pulse data: ${response.statusCode}');
        print("Failed to fetch heart rate data: ${response.body}");
      }
    } catch (e) {
      print("Error fetching heart rate data: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Fitbit Pulse')),
      body: Center(
        child: _heartRate != null
            ? Text('Resting Heart Rate: $_heartRate BPM')
            : ElevatedButton(
                onPressed: () => authenticateWithFitbit(),
                child: Text('Authenticate with Fitbit'),
              ),
      ),
    );
  }
}
