// Mobile implementation — builds an ImageProvider from a local file path using FileImage.
import 'dart:io';
import 'package:material_ui/material_ui.dart';

ImageProvider buildLocalFileImage(String path) => FileImage(File(path));
