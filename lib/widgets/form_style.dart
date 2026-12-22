import 'package:flutter/material.dart';

InputDecoration inputDeco(String label, IconData icon) {
  return InputDecoration(
    labelText: label,
    prefixIcon: Icon(icon),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: Colors.grey.shade400),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(
        color: Colors.teal,
        width: 2,
      ),
    ),
    filled: true,
    fillColor: Colors.white,
  );
}

ButtonStyle tombolUtama = FilledButton.styleFrom(
  backgroundColor: Colors.teal,
  foregroundColor: Colors.white,
  padding: const EdgeInsets.symmetric(
    horizontal: 20,
    vertical: 14,
  ),
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(12),
  ),
);
