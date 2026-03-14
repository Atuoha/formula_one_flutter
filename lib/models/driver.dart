import 'package:flutter/material.dart';

class Driver {
  final int id;
  final String name;
  final String fullName;
  final String flagAsset;
  final String photoAsset;
  final String avatar;
  final String teamLogoAsset;
  final Color teamColor;
  final int position;
  final String bestLap;
  final String gap;
  final double trackProgress;

  Driver({
    required this.id,
    required this.name,
    required this.fullName,
    required this.flagAsset,
    required this.photoAsset,
    required this.avatar,
    required this.teamLogoAsset,
    required this.teamColor,
    required this.position,
    required this.bestLap,
    required this.gap,
    this.trackProgress = 0.0,
  });
}
