import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_appauth/flutter_appauth.dart';
import 'package:http/http.dart' as http;
import 'dart:math';
import 'package:crypto/crypto.dart';

final FlutterAppAuth appAuth = FlutterAppAuth(); // create an instance of the app auth plugin

const String fitbitClientId = '23PW5L';
const String fitbitClientSecret = '526405e971dfee51a1a0de91259545a6';
const String fitbitRedirectUri = 'example://fitbit/auth';
const String fitbitAuthUri = 'https://www.fitbit.com/oauth2/authorize';
const String fitbitTokenUri = 'https://api.fitbit.com/oauth2/token';

const String fitbitApiBaseUrl = 'https://api.fitbit.com/1/user/-/activities/heart';


class FitbitPulsePage extends StatefulWidget {

  final String? code;
  final String? state;

  const FitbitPulsePage({Key? key, this.code, this.state}) : super(key: key);


  @override
  _FitbitPulsePageState createState() => _FitbitPulsePageState();
}

class _FitbitPulsePageState extends State<FitbitPulsePage> {
  String? _accessToken;
  String? _heartRate;
  String? codeVerifier;
  String? _authorizationCode;

  @override
  void initState() {
    super.initState();
    // Check if the code is not null and not empty before proceeding
    // if (widget.code != null && widget.code!.isNotEmpty) {
    //   print("Code received from deep link, initiating token exchange...");
    //   exchangeCodeForToken(widget.code);  // Only call this if a code is available
    // } else {
    //   // If code is null or empty, initiate the authentication flow
    //   print("No code received. Starting Fitbit authentication...");
    //   authenticateAndExchangeCode();
    // }
  }


  // Future<void> exchangeCodeForToken(String? code) async {
  //   try {
  //     // Step 2: Exchange the authorization code for an access token
  //     print("Exchanging authorization code for access token...");
  //     print("Deep link code in fitbit page: $code");
  //     print("Fit bit ID: $fitbitClientId");
  //     print("Secret: $fitbitClientSecret");

  //     final TokenResponse? tokenResponse = await appAuth.token(
  //       TokenRequest(
  //         fitbitClientId,
  //         fitbitRedirectUri,
  //         clientSecret: fitbitClientSecret, // Client secret
  //         authorizationCode: code,  // The code received from deep link
  //         grantType: 'authorization_code',
  //         scopes: ['heartrate', 'profile'],
  //         // codeVerifier: ,
  //         serviceConfiguration: AuthorizationServiceConfiguration(
  //           authorizationEndpoint: fitbitAuthUri,
  //           tokenEndpoint: fitbitTokenUri,
  //         ),
  //       ),
  //     );

  //     if (tokenResponse != null) {
  //       print("Token exchange successful!");
  //       print("Access Token: ${tokenResponse.accessToken}");
  //       print("Token Type: ${tokenResponse.tokenType}");
        
  //       // Check if the access token is not null
  //       if (tokenResponse.accessToken != null) {
  //         setState(() {
  //           _accessToken = tokenResponse.accessToken;
  //         });
          
  //         await fetchHeartRateData();
  //       } else {
  //         print("Failed to retrieve access token.");
  //       }
  //     } else {
  //       print("Token response was null.");
  //     }
  //   } on FlutterAppAuthPlatformException catch (e) {
  //     print("Error during token exchange: $e, details: ${e.details}");
  //   }
  // }

  // Future<void> exchangeCodeForToken(String? code) async {
  //   try {
  //     // Step 2: Exchange the authorization code for an access token
  //     print("Exchanging authorization code for access token...");
  //     print("Deep link code in fitbit page: $code");
  //     print("Fit bit ID: $fitbitClientId");
  //     print("Secret: $fitbitClientSecret");
  //     // // Generate a code verifier
  //     // codeVerifier = _generateCodeVerifier();
  //     print("Code verifier: $codeVerifier with length ${codeVerifier?.length}");

  //     if (codeVerifier == null) {
  //       print("Error: code_verifier is null. PKCE requires a valid code_verifier.");
  //       return;
  //     }

  //     // Prepare the token exchange request
  //     final response = await http.post(
  //       Uri.parse(fitbitTokenUri), 
  //       headers: {
  //         'Content-Type': 'application/x-www-form-urlencoded',
  //         'Authorization': 'Basic ${base64Encode(utf8.encode('$fitbitClientId:$fitbitClientSecret'))}',
  //       },
  //       body: {
  //         'grant_type': 'authorization_code',
  //         'code': code,
  //         'redirect_uri': fitbitRedirectUri,
  //         'client_id': fitbitClientId,
  //         'code_verifier': codeVerifier!,
  //       },
  //     );

  //     // Log the raw JSON response
  //     print("Response status code: ${response.statusCode}");
  //     print("Raw response body: ${response.body}");

  //     // Parse the response body as JSON
  //     final Map<String, dynamic> jsonResponse = jsonDecode(response.body);

  //     if (response.statusCode == 200) {
  //       print("Token exchange successful!");
  //       print("Access Token: ${jsonResponse['access_token']}");
  //       print("Token Type: ${jsonResponse['token_type']}");
  //       print("Full JSON Response: $jsonResponse");

  //       // Check if the access token is not null
  //       if (jsonResponse['access_token'] != null) {
  //         setState(() {
  //           _accessToken = jsonResponse['access_token'];
  //         });
          
  //         await fetchHeartRateData();
  //       } else {
  //         print("Failed to retrieve access token.");
  //       }
  //     } else {
  //       print("Token exchange failed with status: ${response.statusCode}");
  //       print("Error response: ${jsonResponse['error_description'] ?? 'No error description available.'}");
  //     }
  //   } catch (e) {
  //     print("Error during token exchange: $e");
  //   }
  // }

  // Future<void> authenticateWithFitbit() async {

  //   try {
  //     print("Starting Fitbit authorization...");
  //     // Generate a code verifier
  //     codeVerifier = _generateCodeVerifier();
  //     print("Generated code verifier: $codeVerifier");
      
  //     // Generate the code challenge from the code verifier
  //     final codeChallenge = _generateCodeChallenge(codeVerifier!);
  //     print("Generated code challenge: $codeChallenge");

  //     // Step 1: Start the OAuth flow to get the authorization code
  //     final AuthorizationResponse? authResponse = await appAuth.authorize(
  //       AuthorizationRequest(
  //         fitbitClientId,
  //         fitbitRedirectUri,
  //         serviceConfiguration: AuthorizationServiceConfiguration(
  //           authorizationEndpoint: fitbitAuthUri,
  //           tokenEndpoint: fitbitTokenUri,
  //         ),
  //         scopes: ['heartrate', 'profile'],
  //       ),
  //     );

  //     if (authResponse != null && authResponse.authorizationCode != null) {
  //       print("Authorization successful! Code: ${authResponse.authorizationCode}");
  //       exchangeCodeForToken(authResponse.authorizationCode);
  //     } else {
  //       print("Authorization failed or returned null.");
  //     }
  //   } catch (e) {
  //     print("Error during authorization: $e");
  //   }
  // }
  Future<void> authenticateAndExchangeCode() async {
  try {
    print("Starting Fitbit authorization and token exchange - authenticateAndExchangeCode function...");
    print("Deep link code: ${widget.code}");

    // this method returns an object; the tokenResponse is an instance of the AuthorizationTokenResponse class; 
    // it contains details that should be stored for future use - e.g. access token, refresh token etc.
    final TokenResponse? tokenResponse = await appAuth.authorizeAndExchangeCode(
      AuthorizationTokenRequest(
        fitbitClientId,
        fitbitRedirectUri,
        clientSecret: fitbitClientSecret, // client secret is optional
        scopes: ['heartrate', 'profile'],
        serviceConfiguration: AuthorizationServiceConfiguration( // specify the endpoints for the server
          authorizationEndpoint: fitbitAuthUri,
          tokenEndpoint: fitbitTokenUri,
        ),
      ),
    );
    print('Token Response content: $tokenResponse');
    if (tokenResponse != null) {
      print("Authorization and Token exchange successful!");
      print("Access Token: ${tokenResponse.accessToken}");
      print("Token Type: ${tokenResponse.tokenType}");
      print('Refresh token: ${tokenResponse.refreshToken}');
      print('Expiration date: ${tokenResponse.accessTokenExpirationDateTime}');
      
      // Store the access token and use it to fetch heart rate data
      setState(() {
        _accessToken = tokenResponse.accessToken;
      });

      await fetchHeartRateData(); // Fetch data after successful exchange
    } else {
      print("Token response was null.");
    }
  } on FlutterAppAuthUserCancelledException catch (e) {
    // Handle user cancellation
    print('Authorization cancelled by user: $e');

  } on FlutterAppAuthPlatformException catch (e) {
    // Handle platform-specific errors from AppAuth
    print('AppAuth platform error: ${e.message}');
    print('Platform error details: ${e.details}');
  } catch (e) {
    print("Other error during authorization and token exchange: $e");
  }
}


  // Utility to generate a code verifier (random string)
  // Utility to generate a code verifier (random string with length between 43 and 128 characters)
  String _generateCodeVerifier() {
    final Random random = Random.secure();
    
    // Adjust the byte length to ensure the base64Url string is within 43 to 128 characters.
    // For base64, roughly 32 bytes produces a string with 43 characters (minimum allowed).
    // Adjust the length to between 32 to 96 bytes for 43 to 128 character output.
    final int byteLength = 32; // This gives us a base64Url string of about 43 characters.
    
    // Generate the code verifier with the specified byte length
    final List<int> values = List<int>.generate(byteLength, (i) => random.nextInt(256));
    
    // Return the base64Url encoded verifier without padding ('=')
    return base64Url.encode(values).replaceAll('=', '');
  }

  // Generate a code challenge (SHA-256 hash of the verifier)
  String _generateCodeChallenge(String codeVerifier) {
    // Compute SHA-256 hash of the code verifier
    var bytes = utf8.encode(codeVerifier); // Convert to bytes
    var digest = sha256.convert(bytes); // Create SHA-256 hash
    return base64Url.encode(digest.bytes).replaceAll('=', ''); // Base64Url encode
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
                onPressed: () => authenticateAndExchangeCode(),
                child: Text('Authenticate with Fitbit'),
              ),
      ),
    );
  }
}
