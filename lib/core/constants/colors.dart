import 'package:flutter/material.dart';

// Every colour from the Figma design, in one place.
// All screens import this file, so a colour has one name and one value.

const primaryBlue = Color(0xFF168BDB);
const primaryWhite = Color(0xFFFFFFFF);
const primaryGrey = Color(0xFF82868A);
const primaryGreen = Color(0xFF29B535);

const secondaryBlue = Color(0xFF158AE2);
const secondaryGrey = Color(0xFFE6E7E8);
const secondaryWhite = Color(0xFFF0F0F0);

const profileBackground = Color(0xFF4890BF);

const selectedBackground = Color(0xFFDBEDF9);

//Stories ring color
const storyGreen = Color(0xFF01C775);
const storyBlue = Color(0xFF00A7F5);
const storyRed = Color(0xFFE03A55);
// The ring around a story that has not been seen yet.
const storyGradient = LinearGradient(
  colors: [storyGreen, storyBlue],
  begin: Alignment.topCenter,
  end: Alignment.bottomCenter,
);

// Backgrounds for avatars without a picture.
// They are all dark enough for a white letter.
const avatarColors = [
  Colors.red,
  Colors.pink,
  Colors.purple,
  Colors.deepPurple,
  Colors.indigo,
  Colors.teal,
  Colors.brown,
];

// Profile screen.
const profileActionButtonBackground = Color(0x26FFFFFF);
const profileOnlineStatus = Color(0xFFCCFFFF);
const profileShadow = Color(0x80FFFFFF);
