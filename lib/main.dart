import 'package:flutter/material.dart';

import 'app.dart';
import 'core/assets/assets.dart';
import 'core/di/injection.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Start parsing the icons now; this runs while dependencies initialise.
  AppAssets.precache();
  await initDependencies();
  runApp(const InkleafApp());
}
