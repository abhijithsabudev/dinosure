import 'package:flutter/material.dart';

class Era {
  final String name;
  final String who;
  final String character; // dino, whale, rat, monkey, human, bulkyhuman, suit
  final String kind; // obstacle kind
  final String bg; // background style
  final Color sky;
  final Color skyLow;
  final Color ground;
  final Color groundLine;
  final Color obstacle;
  final Color obstacle2;
  final Color body;
  final Color accent;
  final double charW;
  final double charH;

  const Era({
    required this.name,
    required this.who,
    required this.character,
    required this.kind,
    required this.bg,
    required this.sky,
    required this.skyLow,
    required this.ground,
    required this.groundLine,
    required this.obstacle,
    required this.obstacle2,
    required this.body,
    required this.accent,
    required this.charW,
    required this.charH,
  });
}

class EraEvent {
  final String type; // generic, asteroid, nuclear
  final String caption;
  final Color accent;
  const EraEvent(
      {required this.type, required this.caption, this.accent = Colors.white});
}

const List<Era> kEras = [
  Era(
    name: 'Grassland',
    who: 'dinosaur',
    character: 'dino',
    kind: 'cactus',
    bg: 'hills',
    sky: Color(0xFFCFE8F3),
    skyLow: Color(0xFFE6F1FB),
    ground: Color(0xFF7FB35E),
    groundLine: Color(0xFF3B6D11),
    obstacle: Color(0xFF3B6D11),
    obstacle2: Color(0xFF639922),
    body: Color(0xFF27500A),
    accent: Color(0xFF639922),
    charW: 34,
    charH: 42,
  ),
  Era(
    name: 'Beach',
    who: 'dinosaur',
    character: 'dino',
    kind: 'palm',
    bg: 'waves',
    sky: Color(0xFFAEE3EA),
    skyLow: Color(0xFFDCF3F0),
    ground: Color(0xFFEBD9A6),
    groundLine: Color(0xFFC9B27A),
    obstacle: Color(0xFF0F6E56),
    obstacle2: Color(0xFF1D9E75),
    body: Color(0xFF712B13),
    accent: Color(0xFF1D9E75),
    charW: 34,
    charH: 42,
  ),
  Era(
    name: 'Volcanic mountains',
    who: 'dinosaur',
    character: 'dino',
    kind: 'rock',
    bg: 'volcano',
    sky: Color(0xFF3A2420),
    skyLow: Color(0xFF5A2E1E),
    ground: Color(0xFF4A1B0C),
    groundLine: Color(0xFF2C1006),
    obstacle: Color(0xFF712B13),
    obstacle2: Color(0xFF993C1D),
    body: Color(0xFFF0997B),
    accent: Color(0xFFEF9F27),
    charW: 34,
    charH: 42,
  ),
  Era(
    name: 'Ocean',
    who: 'whale',
    character: 'whale',
    kind: 'coral',
    bg: 'ocean',
    sky: Color(0xFF0C447C),
    skyLow: Color(0xFF185FA5),
    ground: Color(0xFF0C3A66),
    groundLine: Color(0xFF042C53),
    obstacle: Color(0xFF085041),
    obstacle2: Color(0xFF0F6E56),
    body: Color(0xFFB5D4F4),
    accent: Color(0xFF378ADD),
    charW: 44,
    charH: 30,
  ),
  Era(
    name: 'Desert',
    who: 'rat',
    character: 'rat',
    kind: 'cactus',
    bg: 'desert',
    sky: Color(0xFFEFDBAE),
    skyLow: Color(0xFFFAEEDA),
    ground: Color(0xFFD8B778),
    groundLine: Color(0xFFBA7517),
    obstacle: Color(0xFF854F0B),
    obstacle2: Color(0xFFBA7517),
    body: Color(0xFF444441),
    accent: Color(0xFFBA7517),
    charW: 26,
    charH: 24,
  ),
  Era(
    name: 'Forest',
    who: 'monkey',
    character: 'monkey',
    kind: 'tree',
    bg: 'forest',
    sky: Color(0xFFBEE3C8),
    skyLow: Color(0xFFD8EFDD),
    ground: Color(0xFF5C8A3A),
    groundLine: Color(0xFF27500A),
    obstacle: Color(0xFF27500A),
    obstacle2: Color(0xFF3B6D11),
    body: Color(0xFF712B13),
    accent: Color(0xFF3B6D11),
    charW: 28,
    charH: 38,
  ),
  Era(
    name: 'Grassland',
    who: 'human',
    character: 'human',
    kind: 'rock',
    bg: 'hills',
    sky: Color(0xFFCFE8F3),
    skyLow: Color(0xFFE6F1FB),
    ground: Color(0xFF7FB35E),
    groundLine: Color(0xFF3B6D11),
    obstacle: Color(0xFF5F5E5A),
    obstacle2: Color(0xFF888780),
    body: Color(0xFF0C447C),
    accent: Color(0xFF378ADD),
    charW: 26,
    charH: 44,
  ),
  Era(
    name: 'Industrial era',
    who: 'worker',
    character: 'bulkyhuman',
    kind: 'crate',
    bg: 'industrial',
    sky: Color(0xFFB4B2A9),
    skyLow: Color(0xFFD3D1C7),
    ground: Color(0xFF5F5E5A),
    groundLine: Color(0xFF2C2C2A),
    obstacle: Color(0xFF444441),
    obstacle2: Color(0xFF5F5E5A),
    body: Color(0xFF712B13),
    accent: Color(0xFF854F0B),
    charW: 32,
    charH: 44,
  ),
  Era(
    name: 'City',
    who: 'businessman',
    character: 'suit',
    kind: 'building',
    bg: 'city',
    sky: Color(0xFF9FB8C7),
    skyLow: Color(0xFFCBDDE6),
    ground: Color(0xFF5F5E5A),
    groundLine: Color(0xFF2C2C2A),
    obstacle: Color(0xFF444441),
    obstacle2: Color(0xFF2C2C2A),
    body: Color(0xFF2C2C2A),
    accent: Color(0xFF5F5E5A),
    charW: 26,
    charH: 44,
  ),
];

const List<EraEvent> kEraEvents = [
  EraEvent(
      type: 'generic',
      caption: 'Herds wander toward the coast',
      accent: Color(0xFF1D9E75)),
  EraEvent(
      type: 'generic',
      caption: 'Something draws them to the fire mountains',
      accent: Color(0xFFEF9F27)),
  EraEvent(type: 'asteroid', caption: 'An asteroid ends the age of giants'),
  EraEvent(
      type: 'generic',
      caption: 'A fish decides to crawl onto dry land',
      accent: Color(0xFFBA7517)),
  EraEvent(
      type: 'generic',
      caption: 'Small mammals take to the trees',
      accent: Color(0xFF3B6D11)),
  EraEvent(
      type: 'generic',
      caption: 'A primate rises and stands upright',
      accent: Color(0xFF378ADD)),
  EraEvent(
      type: 'generic',
      caption: 'Human hands spark the industrial age',
      accent: Color(0xFF854F0B)),
  EraEvent(
      type: 'generic',
      caption: 'Steel towers rise into a city',
      accent: Color(0xFF5F5E5A)),
  EraEvent(
      type: 'nuclear', caption: 'Ambition ends an age... life begins again'),
];
