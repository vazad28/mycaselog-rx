# mycaselog

A new Flutter project.

# flutter pub run build_runner build
# flutter pub run build_runner watch

# mycaselog

my log of surgeries

## Getting Started

This project is a starting point for a Mycaselog application.

## create a new project with command
flutter create --org com.xxx -i swift -a kotlin --description 'my log of surgeries' mycaselog

## add platforms if needed
flutter create --platforms=ios,android .

## add firebase with command
flutterFire configure -a com.*** project name in your firebase account like flutterFire configure -p mycaselog-vik 

## update Podfile to add firebase compiled code
pod 'FirebaseFirestore', :git => 'https://github.com/invertase/firestore-ios-sdk-frameworks.git', :tag => '10.24.0'

## flutter_native_splash
dart run flutter_native_splash:create
dart run flutter_launcher_icons

## update info.plist in Runner folder to add code for google signin - LIKE
<key>GIDClientID</key>
<!-- TODO Replace this value: -->
<!-- Copied from GoogleService-Info.plist key CLIENT_ID -->
<string>xxx.apps.googleusercontent.com</string>
<!-- Put me in the [my_project]/ios/Runner/Info.plist file -->
<!-- Google Sign-in Section -->
<key>CFBundleURLTypes</key>
<array>
    <dict>
        <key>CFBundleTypeRole</key>
        <string>Editor</string>
        <key>CFBundleURLSchemes</key>
        <array>
            <!-- TODO Replace this value: -->
            <!-- Copied from GoogleService-Info.plist key REVERSED_CLIENT_ID -->
            <string>com.googleusercontent.apps.xxxx</string>
        </array>
    </dict>
</array>
<!-- End of the Google Sign-in Section -->


## Build for android
flutter build apk --split-per-abi