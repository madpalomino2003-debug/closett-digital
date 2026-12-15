import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../main.dart';

const _placeholder = ColoredBox(color: sand, child: Center(child: Icon(Icons.checkroom, color: ink, size: 36)));
Widget _empty(BuildContext c, Object e, StackTrace? s) => _placeholder;

Widget garmentPhoto(String path) {
  if (path.isEmpty) return _placeholder;
  if (path.startsWith('asset:')) return Image.asset('assets/${path.substring(6)}.jpg', fit: BoxFit.cover, width: double.infinity, errorBuilder: _empty);
  return kIsWeb
      ? Image.network(path, fit: BoxFit.cover, width: double.infinity, errorBuilder: _empty)
      : Image.file(File(path), fit: BoxFit.cover, width: double.infinity, errorBuilder: _empty);
}
