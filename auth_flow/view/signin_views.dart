import 'package:firebase_auth/firebase_auth.dart' hide EmailAuthProvider;
import 'package:firebase_ui_auth/firebase_ui_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:l10n_package/l10n_package.dart';
import 'package:ui_package/ui_package.dart';

import '../provider/auth_flow_routes.dart';
import '../widget/widgets.dart';

part './email_register_page.dart';
part './email_signin_page.dart';
part './forgot_password_page.dart';
part './social_signin_page.dart';
part './verify_email_page.dart';
