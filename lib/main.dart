import 'package:flutter/widgets.dart';
import 'package:flutter/services.dart';

import 'package:lawchat_app/app.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(kLawChatSystemUi);
  runApp(const LawChatApp());
}
