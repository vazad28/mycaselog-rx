import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:auth_package/auth_package.dart';
import 'package:data_package/data_package.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:l10n_package/l10n_package.dart';
import 'package:local_auth/local_auth.dart';
import 'package:logger_client/logger_client.dart';
import 'package:media_manager/media_manager.dart';
import 'package:path_provider/path_provider.dart';
import 'package:realm/realm.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:ui_package/ui_package.dart';

import '../../settings/settings.dart';
import '../app_vars.dart';

part '../../generated/core/providers/providers.g.dart';
part 'auth_providers.dart';
part 'db_providers.dart';
part 'dialog_service_provider.dart';
part 'image_upload_provider.dart';
part 'misc_providers.dart';
part 'search_index_provider.dart';
part 'storage_providers.dart';
part 'theme_provider.dart';
