// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(
      _current != null,
      'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(
      instance != null,
      'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `By signing in, you agree to our `
  String get termsAndPrivacyPolicyPreText {
    return Intl.message(
      'By signing in, you agree to our ',
      name: 'termsAndPrivacyPolicyPreText',
      desc: '',
      args: [],
    );
  }

  /// `terms of Use and Privacy Policy`
  String get termsAndPrivacyPolicyLinkText {
    return Intl.message(
      'terms of Use and Privacy Policy',
      name: 'termsAndPrivacyPolicyLinkText',
      desc: '',
      args: [],
    );
  }

  /// `No Data`
  String get noData {
    return Intl.message('No Data', name: 'noData', desc: '', args: []);
  }

  /// `Error loading data`
  String get errorLoadingData {
    return Intl.message(
      'Error loading data',
      name: 'errorLoadingData',
      desc: '',
      args: [],
    );
  }

  /// `ok`
  String get ok {
    return Intl.message('ok', name: 'ok', desc: '', args: []);
  }

  /// `Welcome to MyCaselog`
  String get welcomeToMycaselog {
    return Intl.message(
      'Welcome to MyCaselog',
      name: 'welcomeToMycaselog',
      desc: '',
      args: [],
    );
  }

  /// `Please select sign in option to continue`
  String get selectSignInOption {
    return Intl.message(
      'Please select sign in option to continue',
      name: 'selectSignInOption',
      desc: '',
      args: [],
    );
  }

  /// `Mycaselog`
  String get appTitle {
    return Intl.message('Mycaselog', name: 'appTitle', desc: '', args: []);
  }

  /// `Sign Out`
  String get signOut {
    return Intl.message('Sign Out', name: 'signOut', desc: '', args: []);
  }

  /// `Add Template`
  String get addTemplate {
    return Intl.message(
      'Add Template',
      name: 'addTemplate',
      desc: '',
      args: [],
    );
  }

  /// `Select action`
  String get selectAction {
    return Intl.message(
      'Select action',
      name: 'selectAction',
      desc: '',
      args: [],
    );
  }

  /// `New`
  String get newText {
    return Intl.message('New', name: 'newText', desc: '', args: []);
  }

  /// `Template`
  String get template {
    return Intl.message('Template', name: 'template', desc: '', args: []);
  }

  /// `Add`
  String get add {
    return Intl.message('Add', name: 'add', desc: '', args: []);
  }

  /// `Field`
  String get field {
    return Intl.message('Field', name: 'field', desc: '', args: []);
  }

  /// `Speciality`
  String get speciality {
    return Intl.message('Speciality', name: 'speciality', desc: '', args: []);
  }

  /// `Type`
  String get type {
    return Intl.message('Type', name: 'type', desc: '', args: []);
  }

  /// `Title`
  String get title {
    return Intl.message('Title', name: 'title', desc: '', args: []);
  }

  /// `Description`
  String get description {
    return Intl.message('Description', name: 'description', desc: '', args: []);
  }

  /// `Cancel`
  String get cancel {
    return Intl.message('Cancel', name: 'cancel', desc: '', args: []);
  }

  /// `Yes`
  String get yes {
    return Intl.message('Yes', name: 'yes', desc: '', args: []);
  }

  /// `Theme`
  String get theme {
    return Intl.message('Theme', name: 'theme', desc: '', args: []);
  }

  /// `Setting`
  String get setting {
    return Intl.message('Setting', name: 'setting', desc: '', args: []);
  }

  /// `General`
  String get general {
    return Intl.message('General', name: 'general', desc: '', args: []);
  }

  /// `No`
  String get no {
    return Intl.message('No', name: 'no', desc: '', args: []);
  }

  /// `Option`
  String get option {
    return Intl.message('Option', name: 'option', desc: '', args: []);
  }

  /// `Support Data`
  String get supportData {
    return Intl.message(
      'Support Data',
      name: 'supportData',
      desc: '',
      args: [],
    );
  }

  /// `Assistant`
  String get assistant {
    return Intl.message('Assistant', name: 'assistant', desc: '', args: []);
  }

  /// `Anesthesia`
  String get anesthesia {
    return Intl.message('Anesthesia', name: 'anesthesia', desc: '', args: []);
  }

  /// `Male,Female,NA`
  String get genderList {
    return Intl.message(
      'Male,Female,NA',
      name: 'genderList',
      desc: '',
      args: [],
    );
  }

  /// `Left`
  String get left {
    return Intl.message('Left', name: 'left', desc: '', args: []);
  }

  /// `Right`
  String get right {
    return Intl.message('Right', name: 'right', desc: '', args: []);
  }

  /// `NA`
  String get na {
    return Intl.message('NA', name: 'na', desc: '', args: []);
  }

  /// `submit`
  String get submit {
    return Intl.message('submit', name: 'submit', desc: '', args: []);
  }

  /// `Select`
  String get select {
    return Intl.message('Select', name: 'select', desc: '', args: []);
  }

  /// `general,spinal,regional,local,tiva,mac`
  String get anesthesiaTypes {
    return Intl.message(
      'general,spinal,regional,local,tiva,mac',
      name: 'anesthesiaTypes',
      desc: '',
      args: [],
    );
  }

  /// `location`
  String get location {
    return Intl.message('location', name: 'location', desc: '', args: []);
  }

  /// `left,right,bilateral,NA`
  String get surgerySideList {
    return Intl.message(
      'left,right,bilateral,NA',
      name: 'surgerySideList',
      desc: '',
      args: [],
    );
  }

  /// `Please authenticate for data access`
  String get biometricAuthMessage {
    return Intl.message(
      'Please authenticate for data access',
      name: 'biometricAuthMessage',
      desc: '',
      args: [],
    );
  }

  /// `Case Details`
  String get caseDetails {
    return Intl.message(
      'Case Details',
      name: 'caseDetails',
      desc: '',
      args: [],
    );
  }

  /// `sync`
  String get sync {
    return Intl.message('sync', name: 'sync', desc: '', args: []);
  }

  /// `Are you sure?`
  String get areYouSure {
    return Intl.message(
      'Are you sure?',
      name: 'areYouSure',
      desc: '',
      args: [],
    );
  }

  /// `comment`
  String get comment {
    return Intl.message('comment', name: 'comment', desc: '', args: []);
  }

  /// `Anesthesia Blocks`
  String get anesthesiaBlocks {
    return Intl.message(
      'Anesthesia Blocks',
      name: 'anesthesiaBlocks',
      desc: '',
      args: [],
    );
  }

  /// `Unknown request`
  String get unknownRequest {
    return Intl.message(
      'Unknown request',
      name: 'unknownRequest',
      desc: '',
      args: [],
    );
  }

  /// `surgery`
  String get surgery {
    return Intl.message('surgery', name: 'surgery', desc: '', args: []);
  }

  /// `media`
  String get media {
    return Intl.message('media', name: 'media', desc: '', args: []);
  }

  /// `Retry upload`
  String get retryUpload {
    return Intl.message(
      'Retry upload',
      name: 'retryUpload',
      desc: '',
      args: [],
    );
  }

  /// `Remove Upload`
  String get removeUpload {
    return Intl.message(
      'Remove Upload',
      name: 'removeUpload',
      desc: '',
      args: [],
    );
  }

  /// `Please note that the content will be deleted for good.\nThis action can not be undone`
  String get contentHardDeleteWarning {
    return Intl.message(
      'Please note that the content will be deleted for good.\\nThis action can not be undone',
      name: 'contentHardDeleteWarning',
      desc: '',
      args: [],
    );
  }

  /// `Mycaselog app media files`
  String get mediaShareSubjectLine {
    return Intl.message(
      'Mycaselog app media files',
      name: 'mediaShareSubjectLine',
      desc: '',
      args: [],
    );
  }

  /// `Create`
  String get create {
    return Intl.message('Create', name: 'create', desc: '', args: []);
  }

  /// `Import`
  String get import {
    return Intl.message('Import', name: 'import', desc: '', args: []);
  }

  /// `Create New`
  String get createNew {
    return Intl.message('Create New', name: 'createNew', desc: '', args: []);
  }

  /// `User must have a speciality`
  String get userMustHaveASpeciality {
    return Intl.message(
      'User must have a speciality',
      name: 'userMustHaveASpeciality',
      desc: '',
      args: [],
    );
  }

  /// `Go Back`
  String get goBack {
    return Intl.message('Go Back', name: 'goBack', desc: '', args: []);
  }

  /// `Continue with Email`
  String get continueWithEmail {
    return Intl.message(
      'Continue with Email',
      name: 'continueWithEmail',
      desc: '',
      args: [],
    );
  }

  /// `Sign In`
  String get signIn {
    return Intl.message('Sign In', name: 'signIn', desc: '', args: []);
  }

  /// `Sign Up`
  String get signUp {
    return Intl.message('Sign Up', name: 'signUp', desc: '', args: []);
  }

  /// `Verify Email`
  String get verifyEmail {
    return Intl.message(
      'Verify Email',
      name: 'verifyEmail',
      desc: '',
      args: [],
    );
  }

  /// `Untitled`
  String get untitled {
    return Intl.message('Untitled', name: 'untitled', desc: '', args: []);
  }

  /// `Unknown App Failure`
  String get unknownAppFailure {
    return Intl.message(
      'Unknown App Failure',
      name: 'unknownAppFailure',
      desc: '',
      args: [],
    );
  }

  /// `Unknown app action failure`
  String get unknownAppActionFailure {
    return Intl.message(
      'Unknown app action failure',
      name: 'unknownAppActionFailure',
      desc: '',
      args: [],
    );
  }

  /// `search`
  String get search {
    return Intl.message('search', name: 'search', desc: '', args: []);
  }

  /// `Recreate search index`
  String get recreateSearchIndex {
    return Intl.message(
      'Recreate search index',
      name: 'recreateSearchIndex',
      desc: '',
      args: [],
    );
  }

  /// `note`
  String get note {
    return Intl.message('note', name: 'note', desc: '', args: []);
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[Locale.fromSubtags(languageCode: 'en')];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
