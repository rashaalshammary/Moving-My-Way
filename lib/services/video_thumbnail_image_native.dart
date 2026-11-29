import 'dart:io';

import 'package:flutter/widgets.dart';

Widget buildVideoThumbnailImage(String path) =>
    Image.file(File(path), fit: BoxFit.cover);
