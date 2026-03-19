import 'package:flutter/material.dart';
import 'package:flutter_application_1/bloc/weather_bloc_bloc.dart';
import 'package:flutter_application_1/screens/home_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:lottie/lottie.dart'; // 1. Add this import
import 'package:flutter/services.dart';
import 'package:geocoding/geocoding.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // 1. Make the Status Bar transparent and icons white immediately
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light, // For Android
      statusBarBrightness: Brightness.dark, // For iOS
    ),
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor:
            Colors.black, // Background color during transitions
      ),
      home: FutureBuilder(
        future: _determinePosition(),
        builder: (context, snap) {
          if (snap.hasData) {
            return BlocProvider<WeatherBlocBloc>(
              create: (context) =>
                  WeatherBlocBloc()..add(FetchWeather(snap.data as Position)),
              child: const HomeScreen(),
            );
          } else {
            return Scaffold(
              backgroundColor: Colors.black,
              body: Stack(
                // Using Stack instead of Column
                children: [
                  // 1. Centered Loading Animation & Text
                  Center(
                    child: Column(
                      mainAxisSize: MainAxisSize
                          .min, // Only take up as much space as needed
                      children: [
                        Lottie.asset('assets/dust-wind.json', width: 200),
                        const SizedBox(height: 20),
                        const Text(
                          "Detecting Location...",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w300,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // 2. Fixed Branding at the Bottom
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Padding(
                      padding: const EdgeInsets.only(
                        bottom: 30.0,
                      ), // Adjust this for height
                      child: Text(
                        "Weather By NasDev",
                        style: TextStyle(
                          color: Colors.white.withOpacity(
                            0.4,
                          ), // Subtle is more professional
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          letterSpacing: 1.2,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          }
        },
      ),
    );
  }
}

/// Determine the current position of the device.
///
/// When the location services are not enabled or permissions
/// are denied the `Future` will return an error.
Future<Position> _determinePosition() async {
  bool serviceEnabled;
  LocationPermission permission;

  // Test if location services are enabled.
  serviceEnabled = await Geolocator.isLocationServiceEnabled();
  if (!serviceEnabled) {
    // Location services are not enabled don't continue
    // accessing the position and request users of the
    // App to enable the location services.
    return Future.error('Location services are disabled.');
  }

  permission = await Geolocator.checkPermission();
  if (permission == LocationPermission.denied) {
    permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.denied) {
      // Permissions are denied, next time you could try
      // requesting permissions again (this is also where
      // Android's shouldShowRequestPermissionRationale
      // returned true. According to Android guidelines
      // your App should show an explanatory UI now.
      return Future.error('Location permissions are denied');
    }
  }

  if (permission == LocationPermission.deniedForever) {
    // Permissions are denied forever, handle appropriately.
    return Future.error(
      'Location permissions are permanently denied, we cannot request permissions.',
    );
  }

  // When we reach here, permissions are granted and we can
  // continue accessing the position of the device.
  return await Geolocator.getCurrentPosition();
}

Future<String> getDetailedLocation(double lat, double lon) async {
  try {
    List<Placemark> placemarks = await placemarkFromCoordinates(lat, lon);

    if (placemarks.isNotEmpty) {
      Placemark place = placemarks[0];

      // Here are your options:
      // place.street -> "Cameroon St" (Exact street)
      // place.subLocality -> "Bole" (The district/neighborhood)
      // place.locality -> "Addis Ababa" (The city)
      // place.name -> Often the specific building or house number

      return "${place.subLocality}, ${place.locality}";
      // Example Output: "Bole, Addis Ababa"
    }
  } catch (e) {
    print(e);
  }
  return "Unknown Location";
}
