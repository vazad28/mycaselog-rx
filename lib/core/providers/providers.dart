import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:auth_package/auth_package.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:data_package/data_package.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:realm/realm.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:ui_package/ui_package.dart';

import '../data_manager/data_config.dart';
import '../exceptions/exceptions.dart';
import '../exceptions/logger.dart';

part '../../generated/core/providers/providers.g.dart';
part 'app_init_provider.dart';
part 'auth_providers.dart';
part 'data_providers.dart';
part 'misc_providers.dart';
part 'repository_providers.dart';
part 'storage_providers.dart';
part 'theme_provider.dart';
