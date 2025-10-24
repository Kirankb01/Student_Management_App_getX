import 'package:flutter/material.dart';
import 'package:get/get.dart';

void showDeleteConfirmationDialog({
  required String title,
  required String message,
  required VoidCallback onConfirm,
}) {
  Get.defaultDialog(
    title: title,
    middleText: message,
    backgroundColor: Colors.white,
    titleStyle: const TextStyle(fontWeight: FontWeight.bold),
    middleTextStyle: const TextStyle(fontSize: 15),
    confirm: ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.red,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      onPressed: onConfirm,
      child: const Text(
        "Delete",
        style: TextStyle(color: Colors.white),
      ),
    ),
    cancel: TextButton(
      onPressed: () => Get.back(),
      child: const Text("Cancel", style: TextStyle(color: Colors.black)),
    ),
  );
}
