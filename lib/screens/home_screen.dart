import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_application_1/bloc/weather_bloc_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:lottie/lottie.dart'; // 1. Add this import
import 'about_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String getGreeting(DateTime dateTime) {
    int hour = dateTime.hour;

    if (hour >= 5 && hour < 12) {
      return "Good Morning";
    } else if (hour >= 12 && hour < 17) {
      return "Good Afternoon";
    } else if (hour >= 17 && hour < 21) {
      return "Good Evening";
    } else {
      return "Good Night";
    }
  }

  Widget getWeatherIcon(int code) {
    Widget weatherAsset(String path) {
      return Center(
        child: SizedBox(
          width: 300,
          height: 300,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // 1. The Shadow/Glow Layer
              Container(
                width: 180, // Smaller than the icon to keep the shadow centered
                height: 180,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1), // Dark core shadow
                      blurRadius: 50,
                      spreadRadius: 30,
                    ),
                    BoxShadow(
                      color: Colors.deepPurple.withOpacity(
                        0.2,
                      ), // Subtle themed glow
                      blurRadius: 80,
                      spreadRadius: 10,
                    ),
                  ],
                ),
              ),

              // 2. The Actual Animation
              Lottie.asset(
                path,
                repeat: true,
                reverse: false,
                animate: true,
                fit: BoxFit.contain,
              ),
            ],
          ),
        ),
      );
    }

    switch (code) {
      case >= 200 && < 300:
        return weatherAsset('assets/thunderstorms-rain.json');
      //thunderstorm

      case >= 300 && < 400:
        return weatherAsset('assets/drizzle.json');
      //light rain

      case >= 500 && < 600:
        return weatherAsset('assets/rain.json');
      //rain

      case >= 600 && < 700:
        return weatherAsset('assets/snow.json');
      //snow

      case >= 700 && < 800:
        return weatherAsset('assets/fog.json');
      //mist

      case == 800:
        return weatherAsset('assets/clear-day.json');
      //sunny

      case > 800 && <= 804:
        return weatherAsset('assets/partly-cloudy-day.json');
      //cloudy sunny

      default:
        return weatherAsset('assets/clear-day.json');
    }
  }

  // ... (your existing imports and methods stay the same)

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      extendBodyBehindAppBar: true,
      // appBar: AppBar(
      //   backgroundColor: Colors.transparent,
      //   elevation: 0,
      //   systemOverlayStyle: const SystemUiOverlayStyle(
      //     statusBarBrightness: Brightness.dark,
      //   ),
      // ),
      body: Stack(
        children: [
          // 1. Background Orbs (Stay fixed in the background)
          Align(
            alignment: const AlignmentDirectional(3, -0.3),
            child: Container(
              height: 300,
              width: 300,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.deepPurple,
              ),
            ),
          ),
          Align(
            alignment: const AlignmentDirectional(-3, -0.3),
            child: Container(
              height: 300,
              width: 300,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.deepPurple,
              ),
            ),
          ),
          Align(
            alignment: const AlignmentDirectional(0, -1.2),
            child: Container(
              height: 300,
              width: 600,
              decoration: const BoxDecoration(color: Colors.indigo),
            ),
          ),
          BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 100.0, sigmaY: 100.0),
            child: Container(
              decoration: const BoxDecoration(color: Colors.transparent),
            ),
          ),

          // 2. The Main Content
          BlocBuilder<WeatherBlocBloc, WeatherBlocState>(
            builder: (context, state) {
              if (state is WeatherBlocSuccess) {
                return SafeArea(
                  // Added SafeArea to protect top/bottom notches
                  child: SingleChildScrollView(
                    // The secret to responsiveness!
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 40,
                      vertical: 10,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              getGreeting(state.weather.date!),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 25,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            // 2. The Info Button is now here, next to the text
                            Transform.translate(
                              offset: const Offset(
                                10,
                                0,
                              ), // Nudges icon slightly right and up/down if needed
                              child: IconButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => const AboutScreen(),
                                    ),
                                  );
                                },
                                icon: const Icon(
                                  Icons.info_outline,
                                  color: Colors.white,
                                  size: 28,
                                ),
                              ),
                            ),
                          ],
                        ),
                        // const SizedBox(height: 2),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.center,

                          children: [
                            SizedBox(
                              width:
                                  25, // Adjust size to match your font height
                              height: 25,
                              child: Lottie.asset(
                                'assets/Location.json',
                                repeat: true,
                              ),
                            ),
                            const SizedBox(width: 2),
                            Text(
                              '${state.weather.areaName}',
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w400,
                                fontSize: 15,
                              ),
                            ),
                          ],
                        ),

                        // Responsive Image sizing
                        SizedBox(
                          width: MediaQuery.of(context).size.width,
                          child: getWeatherIcon(
                            state.weather.weatherConditionCode!,
                          ),
                        ),

                        Center(
                          child: Text(
                            '${state.weather.temperature!.celsius!.round()} °C',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 55,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        Center(
                          child: Text(
                            state.weather.weatherMain!.toUpperCase(),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 25,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        Center(
                          child: Text(
                            DateFormat(
                              'EEEE dd .',
                            ).add_jm().format(state.weather.date!),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w300,
                            ),
                          ),
                        ),

                        const SizedBox(height: 70),

                        // Rows for Info
                        _buildWeatherDetailRow(
                          'Sunrise',
                          DateFormat().add_jm().format(state.weather.sunrise!),
                          'assets/clear-day.json',
                          'Sunset',
                          DateFormat().add_jm().format(state.weather.sunset!),
                          'assets/starry-night.json',
                        ),

                        const Padding(
                          padding: EdgeInsets.symmetric(vertical: 15.0),
                          child: Divider(
                            color: Color.fromARGB(255, 83, 83, 83),
                          ),
                        ),

                        _buildWeatherDetailRow(
                          'Temp Max',
                          '${state.weather.tempMax!.celsius!.round()} °C',
                          'assets/pressure-high.json',
                          'Temp Min',
                          '${state.weather.tempMin!.celsius!.round()} °C',
                          'assets/pressure-low.json',
                          isTemp: true,
                        ),

                        const SizedBox(height: 40), // Spacing before your mark
                        // Center(
                        //   child: Text(
                        //     "Weather By NasDev",
                        //     style: TextStyle(
                        //       color: Colors.white.withOpacity(0.3),
                        //       fontSize: 14,
                        //       fontWeight: FontWeight.w400,
                        //       letterSpacing: 1.2,
                        //     ),
                        //   ),
                        // ),
                      ],
                    ),
                  ),
                );
              } else if (state is WeatherBlocLoading) {
                return SizedBox.expand(
                  // Ensures the Stack takes up the full screen
                  child: Stack(
                    children: [
                      // 1. Centered Loading Animation
                      Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,

                          children: [
                            Lottie.asset('assets/dust-wind.json', width: 200),

                            const SizedBox(height: 20),

                            const Text(
                              "Fetching Weather...",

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
                          padding: const EdgeInsets.only(bottom: 30.0),

                          child: Text(
                            "Weather By NasDev",

                            style: TextStyle(
                              color: Colors.white.withOpacity(0.4),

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

                // ... keep your existing loading code ...
              } else if (state is WeatherBlocFailure) {
                return const Center(
                  child: Text(
                    "Check your internet connection",
                    style: TextStyle(color: Colors.redAccent),
                  ),
                );
              }
              return Container();
            },
          ),
        ],
      ),
    );
  }

  // A helper method to keep your Row code clean and manageable
  Widget _buildWeatherDetailRow(
    String label1,
    String value1,
    String asset1,
    String label2,
    String value2,
    String asset2, {
    bool isTemp = false,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildDetailItem(
          label1,
          value1,
          asset1,
          isTemp ? Colors.amberAccent : Colors.white,
        ),
        _buildDetailItem(
          label2,
          value2,
          asset2,
          isTemp ? Colors.lightBlueAccent : Colors.white,
        ),
      ],
    );
  }

  Widget _buildDetailItem(
    String label,
    String value,
    String asset,
    Color labelColor,
  ) {
    return Row(
      children: [
        Lottie.asset(asset, width: 40, height: 40, fit: BoxFit.contain),
        const SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: TextStyle(color: labelColor, fontWeight: FontWeight.w300),
            ),
            Text(
              value,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
