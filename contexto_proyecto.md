# CONTEXTO COMPLETO DEL PROYECTO

Generado automáticamente por export_context_flutter.dart


# ANÁLISIS DE ARQUITECTURA


## ADVERTENCIAS

⚠️ No existe lib/features (estructura Clean Architecture no detectada).


# ESTRUCTURA DEL PROYECTO

📄 .env
📄 .flutter-plugins-dependencies
📄 .gitignore
📄 .metadata
📄 README.md
📄 analysis_options.yaml
📁 android
    📄 .gitignore
    📁 app
        📄 build.gradle.kts
        📁 src
            📁 debug
                📄 AndroidManifest.xml
            📁 main
                📄 AndroidManifest.xml
                📁 java
                    📁 io
                        📁 flutter
                            📁 plugins
                                📄 GeneratedPluginRegistrant.java
                📁 kotlin
                    📁 com
                        📁 example
                            📁 control_electoral
                                📄 MainActivity.kt
                📁 res
                    📁 drawable
                        📄 launch_background.xml
                    📁 drawable-v21
                        📄 launch_background.xml
                    📁 mipmap-hdpi
                        📄 ic_launcher.png
                    📁 mipmap-mdpi
                        📄 ic_launcher.png
                    📁 mipmap-xhdpi
                        📄 ic_launcher.png
                    📁 mipmap-xxhdpi
                        📄 ic_launcher.png
                    📁 mipmap-xxxhdpi
                        📄 ic_launcher.png
                    📁 values
                        📄 styles.xml
                    📁 values-night
                        📄 styles.xml
            📁 profile
                📄 AndroidManifest.xml
    📄 build.gradle.kts
    📄 control_electoral_android.iml
    📁 gradle
        📁 wrapper
            📄 gradle-wrapper.jar
            📄 gradle-wrapper.properties
    📄 gradle.properties
    📄 gradlew
    📄 gradlew.bat
    📄 local.properties
    📄 settings.gradle.kts
📁 assets
    📄 .gitkeep
📄 control_electoral.iml
📁 ios
    📄 .gitignore
    📁 Flutter
        📄 AppFrameworkInfo.plist
        📄 Debug.xcconfig
        📄 Generated.xcconfig
        📄 Release.xcconfig
        📁 ephemeral
            📄 flutter_lldb_helper.py
            📄 flutter_lldbinit
            📄 flutter_native_integration.env
        📄 flutter_export_environment.sh
    📁 Runner
        📄 AppDelegate.swift
        📁 Assets.xcassets
            📁 AppIcon.appiconset
                📄 Contents.json
                📄 Icon-App-1024x1024@1x.png
                📄 Icon-App-20x20@1x.png
                📄 Icon-App-20x20@2x.png
                📄 Icon-App-20x20@3x.png
                📄 Icon-App-29x29@1x.png
                📄 Icon-App-29x29@2x.png
                📄 Icon-App-29x29@3x.png
                📄 Icon-App-40x40@1x.png
                📄 Icon-App-40x40@2x.png
                📄 Icon-App-40x40@3x.png
                📄 Icon-App-60x60@2x.png
                📄 Icon-App-60x60@3x.png
                📄 Icon-App-76x76@1x.png
                📄 Icon-App-76x76@2x.png
                📄 Icon-App-83.5x83.5@2x.png
            📁 LaunchImage.imageset
                📄 Contents.json
                📄 LaunchImage.png
                📄 LaunchImage@2x.png
                📄 LaunchImage@3x.png
                📄 README.md
        📁 Base.lproj
            📄 LaunchScreen.storyboard
            📄 Main.storyboard
        📄 GeneratedPluginRegistrant.h
        📄 GeneratedPluginRegistrant.m
        📄 Info.plist
        📄 Runner-Bridging-Header.h
        📄 SceneDelegate.swift
    📁 Runner.xcodeproj
        📄 project.pbxproj
        📁 project.xcworkspace
            📄 contents.xcworkspacedata
            📁 xcshareddata
                📄 IDEWorkspaceChecks.plist
                📄 WorkspaceSettings.xcsettings
        📁 xcshareddata
            📁 xcschemes
                📄 Runner.xcscheme
    📁 Runner.xcworkspace
        📄 contents.xcworkspacedata
        📁 xcshareddata
            📄 IDEWorkspaceChecks.plist
            📄 WorkspaceSettings.xcsettings
    📁 RunnerTests
        📄 RunnerTests.swift
📁 lib
    📁 core
        📁 constants
            📄 app_constants.dart
            📄 roles.dart
            📄 routes.dart
        📁 errors
            📄 exceptions.dart
            📄 failures.dart
        📁 router
            📄 app_router.dart
        📁 theme
            📄 app_theme.dart
        📁 utils
            📄 gps_helper.dart
            📄 image_sharpness.dart
            📄 validators.dart
    📁 data
        📁 datasources
            📄 actas_datasource.dart
            📄 appwrite_client.dart
            📄 appwrite_mesas_datasource.dart
            📄 appwrite_recintos_datasource.dart
            📄 auth_datasource.dart
            📄 local_db_datasource.dart
            📄 organizaciones_datasource.dart
        📁 models
            📄 acta_model.dart
            📄 mesa_model.dart
            📄 organizacion_model.dart
            📄 recinto_model.dart
            📄 user_profile_model.dart
        📁 repositories
            📄 actas_repository_impl.dart
            📄 auth_repository_impl.dart
            📄 mesas_repository_impl.dart
            📄 organizaciones_repository_impl.dart
            📄 recintos_repository_impl.dart
            📄 users_repository_impl.dart
    📁 domain
        📁 entities
            📄 acta.dart
            📄 mesa.dart
            📄 organizacion_politica.dart
            📄 recinto.dart
            📄 user_profile.dart
        📁 repositories
            📄 actas_repository.dart
            📄 auth_repository.dart
            📄 mesas_repository.dart
            📄 organizaciones_repository.dart
            📄 recintos_repository.dart
            📄 users_repository.dart
        📁 usecases
            📄 change_password_usecase.dart
            📄 crear_usuario_usecase.dart
            📄 login_usecase.dart
            📄 registrar_acta_usecase.dart
            📄 sync_offline_usecase.dart
            📄 validar_nitidez_usecase.dart
            📄 validar_votos_usecase.dart
    📄 main.dart
    📁 presentation
        📁 auth
            📄 change_password_screen.dart
            📄 login_screen.dart
            📄 verify_email_screen.dart
        📁 provincial
            📄 crear_coordinador_screen.dart
            📄 crear_recinto_screen.dart
            📄 dashboard_votos_screen.dart
            📄 provincial_dashboard.dart
        📁 recinto
            📄 crear_veedor_screen.dart
            📄 recinto_dashboard.dart
        📁 shared
            📁 widgets
                📄 app_states.dart
                📄 blocking_alert.dart
        📁 veedor
            📄 veedor_acta_screen.dart
            📄 veedor_dashboard.dart
    📁 providers
        📄 actas_provider.dart
        📄 auth_provider.dart
        📄 mesas_provider.dart
        📄 organizaciones_provider.dart
        📄 providers.dart
        📄 recintos_provider.dart
        📄 sync_provider.dart
📄 pubspec.yaml
📁 test
    📁 core
        📁 utils
            📄 validators_test.dart
    📄 widget_test.dart


# CONTENIDO DE LOS ARCHIVOS

          
================================================
📄 ARCHIVO: .env
================================================

APPWRITE_ENDPOINT=https://nyc.cloud.appwrite.io/v1
APPWRITE_PROJECT_ID=6a41b02900125786c500
APPWRITE_DATABASE_ID=electoral_db
COLLECTION_USERS_PROFILES=users_profiles
COLLECTION_RECINTOS=recintos
COLLECTION_MESAS=mesas
COLLECTION_ACTAS=actas
COLLECTION_VOTOS_DETALLE=votos_detalle
COLLECTION_ORGANIZACIONES=organizaciones_polticas
COLLECTION_LOGIN_LOOKUP=login_lookup
STORAGE_BUCKET_FOTOS=fotos_actas
APP_NAME=Control Electoral
CANTON=Rumiñahui
PROVINCIA=Pichincha
DEFAULT_PASSWORD=Ecuador2026
APPWRITE_ACCOUNT_VERIFICATION_URL=https://example.com/verify
APPWRITE_PASSWORD_RECOVERY_URL=
SHARPNESS_THRESHOLD=100.0
EMAIL_SUFFIX=@electoral.ec
APPWRITE_API_KEY=standard_7778bcfd865a895d722beb724272e745e90ec1b2de5a9ac555fbbfafc1f280ae578ab8c1e40b94c34c17f8765ad7527dfaddd6e28e6c32caee69bff53a69bed5651d8ee021bad529cf1f7ae2b16b617e2d633d1ce6ca320f8b4575766eedaeec53c09d246f067e9009466703552bd731e80d3b64deb8edee39adba3bd6e4377d


          
================================================
📄 ARCHIVO: .flutter-plugins-dependencies
================================================

{"info":"This is a generated file; do not edit or check into version control.","plugins":{"ios":[{"name":"camera_avfoundation","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\camera_avfoundation-0.9.23+2\\\\","native_build":true,"dependencies":[],"dev_dependency":false},{"name":"connectivity_plus","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\connectivity_plus-6.1.5\\\\","native_build":true,"dependencies":[],"dev_dependency":false},{"name":"device_info_plus","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\device_info_plus-10.1.2\\\\","native_build":true,"dependencies":[],"dev_dependency":false},{"name":"flutter_secure_storage","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\flutter_secure_storage-9.2.4\\\\","native_build":true,"dependencies":[],"dev_dependency":false},{"name":"flutter_web_auth_2","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\flutter_web_auth_2-5.0.3\\\\","native_build":true,"dependencies":[],"dev_dependency":false},{"name":"geolocator_apple","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\geolocator_apple-2.3.14\\\\","shared_darwin_source":true,"native_build":true,"dependencies":[],"dev_dependency":false},{"name":"image_picker_ios","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\image_picker_ios-0.8.13+6\\\\","native_build":true,"dependencies":[],"dev_dependency":false},{"name":"package_info_plus","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\package_info_plus-8.3.1\\\\","native_build":true,"dependencies":[],"dev_dependency":false},{"name":"path_provider_foundation","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\path_provider_foundation-2.6.0\\\\","native_build":false,"dependencies":[],"dev_dependency":false},{"name":"permission_handler_apple","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\permission_handler_apple-9.4.10\\\\","native_build":true,"dependencies":[],"dev_dependency":false},{"name":"shared_preferences_foundation","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\shared_preferences_foundation-2.5.6\\\\","shared_darwin_source":true,"native_build":true,"dependencies":[],"dev_dependency":false},{"name":"sqflite_darwin","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\sqflite_darwin-2.4.2\\\\","shared_darwin_source":true,"native_build":true,"dependencies":[],"dev_dependency":false},{"name":"url_launcher_ios","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\url_launcher_ios-6.4.1\\\\","native_build":true,"dependencies":[],"dev_dependency":false}],"android":[{"name":"camera_android_camerax","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\camera_android_camerax-0.6.30\\\\","native_build":true,"dependencies":[],"dev_dependency":false},{"name":"connectivity_plus","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\connectivity_plus-6.1.5\\\\","native_build":true,"dependencies":[],"dev_dependency":false},{"name":"device_info_plus","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\device_info_plus-10.1.2\\\\","native_build":true,"dependencies":[],"dev_dependency":false},{"name":"flutter_plugin_android_lifecycle","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\flutter_plugin_android_lifecycle-2.0.35\\\\","native_build":true,"dependencies":[],"dev_dependency":false},{"name":"flutter_secure_storage","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\flutter_secure_storage-9.2.4\\\\","native_build":true,"dependencies":[],"dev_dependency":false},{"name":"flutter_web_auth_2","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\flutter_web_auth_2-5.0.3\\\\","native_build":true,"dependencies":[],"dev_dependency":false},{"name":"geolocator_android","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\geolocator_android-4.6.2\\\\","native_build":true,"dependencies":[],"dev_dependency":false},{"name":"image_picker_android","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\image_picker_android-0.8.13+17\\\\","native_build":true,"dependencies":["flutter_plugin_android_lifecycle"],"dev_dependency":false},{"name":"jni","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\jni-1.0.0\\\\","native_build":true,"dependencies":[],"dev_dependency":false},{"name":"jni_flutter","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\jni_flutter-1.0.1\\\\","native_build":true,"dependencies":["jni"],"dev_dependency":false},{"name":"package_info_plus","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\package_info_plus-8.3.1\\\\","native_build":true,"dependencies":[],"dev_dependency":false},{"name":"path_provider_android","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\path_provider_android-2.3.1\\\\","native_build":false,"dependencies":["jni","jni_flutter"],"dev_dependency":false},{"name":"permission_handler_android","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\permission_handler_android-12.1.0\\\\","native_build":true,"dependencies":[],"dev_dependency":false},{"name":"shared_preferences_android","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\shared_preferences_android-2.4.23\\\\","native_build":true,"dependencies":[],"dev_dependency":false},{"name":"sqflite_android","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\sqflite_android-2.4.2+3\\\\","native_build":true,"dependencies":[],"dev_dependency":false},{"name":"url_launcher_android","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\url_launcher_android-6.3.30\\\\","native_build":true,"dependencies":[],"dev_dependency":false}],"macos":[{"name":"connectivity_plus","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\connectivity_plus-6.1.5\\\\","native_build":true,"dependencies":[],"dev_dependency":false},{"name":"desktop_webview_window","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\desktop_webview_window-0.3.0\\\\","native_build":true,"dependencies":[],"dev_dependency":false},{"name":"device_info_plus","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\device_info_plus-10.1.2\\\\","native_build":true,"dependencies":[],"dev_dependency":false},{"name":"file_selector_macos","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\file_selector_macos-0.9.5\\\\","native_build":true,"dependencies":[],"dev_dependency":false},{"name":"flutter_secure_storage_macos","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\flutter_secure_storage_macos-3.1.3\\\\","native_build":true,"dependencies":[],"dev_dependency":false},{"name":"flutter_web_auth_2","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\flutter_web_auth_2-5.0.3\\\\","native_build":true,"dependencies":["desktop_webview_window","window_to_front"],"dev_dependency":false},{"name":"geolocator_apple","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\geolocator_apple-2.3.14\\\\","shared_darwin_source":true,"native_build":true,"dependencies":[],"dev_dependency":false},{"name":"image_picker_macos","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\image_picker_macos-0.2.2+1\\\\","native_build":false,"dependencies":["file_selector_macos"],"dev_dependency":false},{"name":"package_info_plus","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\package_info_plus-8.3.1\\\\","native_build":true,"dependencies":[],"dev_dependency":false},{"name":"path_provider_foundation","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\path_provider_foundation-2.6.0\\\\","native_build":false,"dependencies":[],"dev_dependency":false},{"name":"shared_preferences_foundation","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\shared_preferences_foundation-2.5.6\\\\","shared_darwin_source":true,"native_build":true,"dependencies":[],"dev_dependency":false},{"name":"sqflite_darwin","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\sqflite_darwin-2.4.2\\\\","shared_darwin_source":true,"native_build":true,"dependencies":[],"dev_dependency":false},{"name":"url_launcher_macos","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\url_launcher_macos-3.2.5\\\\","native_build":true,"dependencies":[],"dev_dependency":false},{"name":"window_to_front","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\window_to_front-0.0.4\\\\","native_build":true,"dependencies":[],"dev_dependency":false}],"linux":[{"name":"connectivity_plus","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\connectivity_plus-6.1.5\\\\","native_build":false,"dependencies":[],"dev_dependency":false},{"name":"desktop_webview_window","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\desktop_webview_window-0.3.0\\\\","native_build":true,"dependencies":[],"dev_dependency":false},{"name":"device_info_plus","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\device_info_plus-10.1.2\\\\","native_build":false,"dependencies":[],"dev_dependency":false},{"name":"file_selector_linux","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\file_selector_linux-0.9.4\\\\","native_build":true,"dependencies":[],"dev_dependency":false},{"name":"flutter_secure_storage_linux","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\flutter_secure_storage_linux-1.2.3\\\\","native_build":true,"dependencies":[],"dev_dependency":false},{"name":"flutter_web_auth_2","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\flutter_web_auth_2-5.0.3\\\\","native_build":false,"dependencies":["desktop_webview_window","window_to_front"],"dev_dependency":false},{"name":"image_picker_linux","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\image_picker_linux-0.2.2\\\\","native_build":false,"dependencies":["file_selector_linux"],"dev_dependency":false},{"name":"jni","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\jni-1.0.0\\\\","native_build":true,"dependencies":[],"dev_dependency":false},{"name":"package_info_plus","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\package_info_plus-8.3.1\\\\","native_build":false,"dependencies":[],"dev_dependency":false},{"name":"path_provider_linux","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\path_provider_linux-2.2.2\\\\","native_build":false,"dependencies":[],"dev_dependency":false},{"name":"shared_preferences_linux","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\shared_preferences_linux-2.4.1\\\\","native_build":false,"dependencies":["path_provider_linux"],"dev_dependency":false},{"name":"url_launcher_linux","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\url_launcher_linux-3.2.2\\\\","native_build":true,"dependencies":[],"dev_dependency":false},{"name":"window_to_front","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\window_to_front-0.0.4\\\\","native_build":true,"dependencies":[],"dev_dependency":false}],"windows":[{"name":"connectivity_plus","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\connectivity_plus-6.1.5\\\\","native_build":true,"dependencies":[],"dev_dependency":false},{"name":"desktop_webview_window","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\desktop_webview_window-0.3.0\\\\","native_build":true,"dependencies":[],"dev_dependency":false},{"name":"device_info_plus","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\device_info_plus-10.1.2\\\\","native_build":false,"dependencies":[],"dev_dependency":false},{"name":"file_selector_windows","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\file_selector_windows-0.9.3+5\\\\","native_build":true,"dependencies":[],"dev_dependency":false},{"name":"flutter_secure_storage_windows","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\flutter_secure_storage_windows-3.1.2\\\\","native_build":true,"dependencies":[],"dev_dependency":false},{"name":"flutter_web_auth_2","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\flutter_web_auth_2-5.0.3\\\\","native_build":false,"dependencies":["desktop_webview_window","window_to_front"],"dev_dependency":false},{"name":"geolocator_windows","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\geolocator_windows-0.2.5\\\\","native_build":true,"dependencies":[],"dev_dependency":false},{"name":"image_picker_windows","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\image_picker_windows-0.2.2\\\\","native_build":false,"dependencies":["file_selector_windows"],"dev_dependency":false},{"name":"jni","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\jni-1.0.0\\\\","native_build":true,"dependencies":[],"dev_dependency":false},{"name":"package_info_plus","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\package_info_plus-8.3.1\\\\","native_build":false,"dependencies":[],"dev_dependency":false},{"name":"path_provider_windows","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\path_provider_windows-2.3.0\\\\","native_build":false,"dependencies":[],"dev_dependency":false},{"name":"permission_handler_windows","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\permission_handler_windows-0.2.1\\\\","native_build":true,"dependencies":[],"dev_dependency":false},{"name":"shared_preferences_windows","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\shared_preferences_windows-2.4.1\\\\","native_build":false,"dependencies":["path_provider_windows"],"dev_dependency":false},{"name":"url_launcher_windows","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\url_launcher_windows-3.1.5\\\\","native_build":true,"dependencies":[],"dev_dependency":false},{"name":"window_to_front","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\window_to_front-0.0.4\\\\","native_build":true,"dependencies":[],"dev_dependency":false}],"web":[{"name":"camera_web","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\camera_web-0.3.5+4\\\\","dependencies":[],"dev_dependency":false},{"name":"connectivity_plus","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\connectivity_plus-6.1.5\\\\","dependencies":[],"dev_dependency":false},{"name":"device_info_plus","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\device_info_plus-10.1.2\\\\","dependencies":[],"dev_dependency":false},{"name":"flutter_secure_storage_web","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\flutter_secure_storage_web-1.2.1\\\\","dependencies":[],"dev_dependency":false},{"name":"flutter_web_auth_2","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\flutter_web_auth_2-5.0.3\\\\","dependencies":[],"dev_dependency":false},{"name":"geolocator_web","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\geolocator_web-4.1.4\\\\","dependencies":[],"dev_dependency":false},{"name":"image_picker_for_web","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\image_picker_for_web-3.1.1\\\\","dependencies":[],"dev_dependency":false},{"name":"package_info_plus","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\package_info_plus-8.3.1\\\\","dependencies":[],"dev_dependency":false},{"name":"permission_handler_html","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\permission_handler_html-0.1.3+5\\\\","dependencies":[],"dev_dependency":false},{"name":"shared_preferences_web","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\shared_preferences_web-2.4.3\\\\","dependencies":[],"dev_dependency":false},{"name":"url_launcher_web","path":"C:\\\\Users\\\\andre\\\\AppData\\\\Local\\\\Pub\\\\Cache\\\\hosted\\\\pub.dev\\\\url_launcher_web-2.4.3\\\\","dependencies":[],"dev_dependency":false}]},"dependencyGraph":[{"name":"camera","dependencies":["camera_android_camerax","camera_avfoundation","camera_web","flutter_plugin_android_lifecycle"]},{"name":"camera_android_camerax","dependencies":[]},{"name":"camera_avfoundation","dependencies":[]},{"name":"camera_web","dependencies":[]},{"name":"connectivity_plus","dependencies":[]},{"name":"desktop_webview_window","dependencies":[]},{"name":"device_info_plus","dependencies":[]},{"name":"file_selector_linux","dependencies":[]},{"name":"file_selector_macos","dependencies":[]},{"name":"file_selector_windows","dependencies":[]},{"name":"flutter_plugin_android_lifecycle","dependencies":[]},{"name":"flutter_secure_storage","dependencies":["flutter_secure_storage_linux","flutter_secure_storage_macos","flutter_secure_storage_web","flutter_secure_storage_windows"]},{"name":"flutter_secure_storage_linux","dependencies":[]},{"name":"flutter_secure_storage_macos","dependencies":[]},{"name":"flutter_secure_storage_web","dependencies":[]},{"name":"flutter_secure_storage_windows","dependencies":["path_provider"]},{"name":"flutter_web_auth_2","dependencies":["desktop_webview_window","path_provider","url_launcher","window_to_front"]},{"name":"geolocator","dependencies":["geolocator_android","geolocator_apple","geolocator_web","geolocator_windows"]},{"name":"geolocator_android","dependencies":[]},{"name":"geolocator_apple","dependencies":[]},{"name":"geolocator_web","dependencies":[]},{"name":"geolocator_windows","dependencies":[]},{"name":"image_picker","dependencies":["image_picker_android","image_picker_for_web","image_picker_ios","image_picker_linux","image_picker_macos","image_picker_windows"]},{"name":"image_picker_android","dependencies":["flutter_plugin_android_lifecycle"]},{"name":"image_picker_for_web","dependencies":[]},{"name":"image_picker_ios","dependencies":[]},{"name":"image_picker_linux","dependencies":["file_selector_linux"]},{"name":"image_picker_macos","dependencies":["file_selector_macos"]},{"name":"image_picker_windows","dependencies":["file_selector_windows"]},{"name":"jni","dependencies":[]},{"name":"jni_flutter","dependencies":["jni"]},{"name":"package_info_plus","dependencies":[]},{"name":"path_provider","dependencies":["path_provider_android","path_provider_foundation","path_provider_linux","path_provider_windows"]},{"name":"path_provider_android","dependencies":["jni","jni_flutter"]},{"name":"path_provider_foundation","dependencies":[]},{"name":"path_provider_linux","dependencies":[]},{"name":"path_provider_windows","dependencies":[]},{"name":"permission_handler","dependencies":["permission_handler_android","permission_handler_apple","permission_handler_html","permission_handler_windows"]},{"name":"permission_handler_android","dependencies":[]},{"name":"permission_handler_apple","dependencies":[]},{"name":"permission_handler_html","dependencies":[]},{"name":"permission_handler_windows","dependencies":[]},{"name":"shared_preferences","dependencies":["shared_preferences_android","shared_preferences_foundation","shared_preferences_linux","shared_preferences_web","shared_preferences_windows"]},{"name":"shared_preferences_android","dependencies":[]},{"name":"shared_preferences_foundation","dependencies":[]},{"name":"shared_preferences_linux","dependencies":["path_provider_linux"]},{"name":"shared_preferences_web","dependencies":[]},{"name":"shared_preferences_windows","dependencies":["path_provider_windows"]},{"name":"sqflite","dependencies":["sqflite_android","sqflite_darwin"]},{"name":"sqflite_android","dependencies":[]},{"name":"sqflite_darwin","dependencies":[]},{"name":"url_launcher","dependencies":["url_launcher_android","url_launcher_ios","url_launcher_linux","url_launcher_macos","url_launcher_web","url_launcher_windows"]},{"name":"url_launcher_android","dependencies":[]},{"name":"url_launcher_ios","dependencies":[]},{"name":"url_launcher_linux","dependencies":[]},{"name":"url_launcher_macos","dependencies":[]},{"name":"url_launcher_web","dependencies":[]},{"name":"url_launcher_windows","dependencies":[]},{"name":"window_to_front","dependencies":[]}],"date_created":"2026-07-01 22:34:36.265894","version":"3.44.0","swift_package_manager_enabled":{"ios":false,"macos":false}}

          
================================================
📄 ARCHIVO: .gitignore
================================================

# Miscellaneous
*.class
*.log
*.pyc
*.swp
.DS_Store
.atom/
.build/
.buildlog/
.history
.svn/
.swiftpm/
migrate_working_dir/

# IntelliJ related
*.iml
*.ipr
*.iws
.idea/

# The .vscode folder contains launch configuration and tasks you configure in
# VS Code which you may wish to be included in version control, so this line
# is commented out by default.
#.vscode/

# Flutter/Dart/Pub related
**/doc/api/
**/ios/Flutter/.last_build_id
.dart_tool/
.flutter-plugins-dependencies
.pub-cache/
.pub/
/build/
/coverage/

# Symbolication related
app.*.symbols

# Obfuscation related
app.*.map.json

# Android Studio will place build artifacts here
/android/app/debug
/android/app/profile
/android/app/release


          
================================================
📄 ARCHIVO: .metadata
================================================

# This file tracks properties of this Flutter project.
# Used by Flutter tool to assess capabilities and perform upgrades etc.
#
# This file should be version controlled and should not be manually edited.

version:
  revision: "00b0c91f06209d9e4a41f71b7a512d6eb3b9c694"
  channel: "stable"

project_type: app

# Tracks metadata for the flutter migrate command
migration:
  platforms:
    - platform: root
      create_revision: 00b0c91f06209d9e4a41f71b7a512d6eb3b9c694
      base_revision: 00b0c91f06209d9e4a41f71b7a512d6eb3b9c694
    - platform: android
      create_revision: 00b0c91f06209d9e4a41f71b7a512d6eb3b9c694
      base_revision: 00b0c91f06209d9e4a41f71b7a512d6eb3b9c694
    - platform: ios
      create_revision: 00b0c91f06209d9e4a41f71b7a512d6eb3b9c694
      base_revision: 00b0c91f06209d9e4a41f71b7a512d6eb3b9c694
    - platform: linux
      create_revision: 00b0c91f06209d9e4a41f71b7a512d6eb3b9c694
      base_revision: 00b0c91f06209d9e4a41f71b7a512d6eb3b9c694
    - platform: macos
      create_revision: 00b0c91f06209d9e4a41f71b7a512d6eb3b9c694
      base_revision: 00b0c91f06209d9e4a41f71b7a512d6eb3b9c694
    - platform: web
      create_revision: 00b0c91f06209d9e4a41f71b7a512d6eb3b9c694
      base_revision: 00b0c91f06209d9e4a41f71b7a512d6eb3b9c694
    - platform: windows
      create_revision: 00b0c91f06209d9e4a41f71b7a512d6eb3b9c694
      base_revision: 00b0c91f06209d9e4a41f71b7a512d6eb3b9c694

  # User provided section

  # List of Local paths (relative to this file) that should be
  # ignored by the migrate tool.
  #
  # Files that are not part of the templates will be ignored by default.
  unmanaged_files:
    - 'lib/main.dart'
    - 'ios/Runner.xcodeproj/project.pbxproj'


          
================================================
📄 ARCHIVO: analysis_options.yaml
================================================

# This file configures the analyzer, which statically analyzes Dart code to
# check for errors, warnings, and lints.
#
# The issues identified by the analyzer are surfaced in the UI of Dart-enabled
# IDEs (https://dart.dev/tools#ides-and-editors). The analyzer can also be
# invoked from the command line by running `flutter analyze`.

# The following line activates a set of recommended lints for Flutter apps,
# packages, and plugins designed to encourage good coding practices.
include: package:flutter_lints/flutter.yaml

linter:
  # The lint rules applied to this project can be customized in the
  # section below to disable rules from the `package:flutter_lints/flutter.yaml`
  # included above or to enable additional rules. A list of all available lints
  # and their documentation is published at https://dart.dev/lints.
  #
  # Instead of disabling a lint rule for the entire project in the
  # section below, it can also be suppressed for a single line of code
  # or a specific dart file by using the `// ignore: name_of_lint` and
  # `// ignore_for_file: name_of_lint` syntax on the line or in the file
  # producing the lint.
  rules:
    # avoid_print: false  # Uncomment to disable the `avoid_print` rule
    # prefer_single_quotes: true  # Uncomment to enable the `prefer_single_quotes` rule

# Additional information about this file can be found at
# https://dart.dev/guides/language/analysis-options


          
================================================
📄 ARCHIVO: android\.gitignore
================================================

gradle-wrapper.jar
/.gradle
/captures/
/gradlew
/gradlew.bat
/local.properties
GeneratedPluginRegistrant.java
.cxx/

# Remember to never publicly share your keystore.
# See https://flutter.dev/to/reference-keystore
key.properties
**/*.keystore
**/*.jks


          
================================================
📄 ARCHIVO: assets\.gitkeep
================================================




          
================================================
📄 ARCHIVO: ios\.gitignore
================================================

**/dgph
*.mode1v3
*.mode2v3
*.moved-aside
*.pbxuser
*.perspectivev3
**/*sync/
.sconsign.dblite
.tags*
**/.vagrant/
**/DerivedData/
Icon?
**/Pods/
**/.symlinks/
profile
xcuserdata
**/.generated/
Flutter/App.framework
Flutter/Flutter.framework
Flutter/Flutter.podspec
Flutter/Generated.xcconfig
Flutter/ephemeral/
Flutter/app.flx
Flutter/app.zip
Flutter/flutter_assets/
Flutter/flutter_export_environment.sh
ServiceDefinitions.json
Runner/GeneratedPluginRegistrant.*

# Exceptions to above rules.
!default.mode1v3
!default.mode2v3
!default.pbxuser
!default.perspectivev3


          
================================================
📄 ARCHIVO: ios\Flutter\Debug.xcconfig
================================================

#include "Generated.xcconfig"


          
================================================
📄 ARCHIVO: ios\Flutter\Generated.xcconfig
================================================

// This is a generated file; do not edit or check into version control.
FLUTTER_ROOT=C:\Users\andre\AppData\Local\Android\Sdk\flutter
FLUTTER_APPLICATION_PATH=C:\Users\andre\control_electoral
FLUTTER_FRAMEWORK_SWIFT_PACKAGE_PATH=C:\Users\andre\control_electoral\ios\Flutter\ephemeral\Packages\.packages\FlutterFramework
COCOAPODS_PARALLEL_CODE_SIGN=true
FLUTTER_TARGET=lib\main.dart
FLUTTER_BUILD_DIR=build
FLUTTER_BUILD_NAME=1.0.0
FLUTTER_BUILD_NUMBER=1
EXCLUDED_ARCHS[sdk=iphonesimulator*]=i386
EXCLUDED_ARCHS[sdk=iphoneos*]=armv7
DART_OBFUSCATION=false
TRACK_WIDGET_CREATION=true
TREE_SHAKE_ICONS=false
PACKAGE_CONFIG=.dart_tool/package_config.json


          
================================================
📄 ARCHIVO: ios\Flutter\Release.xcconfig
================================================

#include "Generated.xcconfig"


          
================================================
📄 ARCHIVO: ios\Runner\Assets.xcassets\AppIcon.appiconset\Contents.json
================================================

{
  "images" : [
    {
      "size" : "20x20",
      "idiom" : "iphone",
      "filename" : "Icon-App-20x20@2x.png",
      "scale" : "2x"
    },
    {
      "size" : "20x20",
      "idiom" : "iphone",
      "filename" : "Icon-App-20x20@3x.png",
      "scale" : "3x"
    },
    {
      "size" : "29x29",
      "idiom" : "iphone",
      "filename" : "Icon-App-29x29@1x.png",
      "scale" : "1x"
    },
    {
      "size" : "29x29",
      "idiom" : "iphone",
      "filename" : "Icon-App-29x29@2x.png",
      "scale" : "2x"
    },
    {
      "size" : "29x29",
      "idiom" : "iphone",
      "filename" : "Icon-App-29x29@3x.png",
      "scale" : "3x"
    },
    {
      "size" : "40x40",
      "idiom" : "iphone",
      "filename" : "Icon-App-40x40@2x.png",
      "scale" : "2x"
    },
    {
      "size" : "40x40",
      "idiom" : "iphone",
      "filename" : "Icon-App-40x40@3x.png",
      "scale" : "3x"
    },
    {
      "size" : "60x60",
      "idiom" : "iphone",
      "filename" : "Icon-App-60x60@2x.png",
      "scale" : "2x"
    },
    {
      "size" : "60x60",
      "idiom" : "iphone",
      "filename" : "Icon-App-60x60@3x.png",
      "scale" : "3x"
    },
    {
      "size" : "20x20",
      "idiom" : "ipad",
      "filename" : "Icon-App-20x20@1x.png",
      "scale" : "1x"
    },
    {
      "size" : "20x20",
      "idiom" : "ipad",
      "filename" : "Icon-App-20x20@2x.png",
      "scale" : "2x"
    },
    {
      "size" : "29x29",
      "idiom" : "ipad",
      "filename" : "Icon-App-29x29@1x.png",
      "scale" : "1x"
    },
    {
      "size" : "29x29",
      "idiom" : "ipad",
      "filename" : "Icon-App-29x29@2x.png",
      "scale" : "2x"
    },
    {
      "size" : "40x40",
      "idiom" : "ipad",
      "filename" : "Icon-App-40x40@1x.png",
      "scale" : "1x"
    },
    {
      "size" : "40x40",
      "idiom" : "ipad",
      "filename" : "Icon-App-40x40@2x.png",
      "scale" : "2x"
    },
    {
      "size" : "76x76",
      "idiom" : "ipad",
      "filename" : "Icon-App-76x76@1x.png",
      "scale" : "1x"
    },
    {
      "size" : "76x76",
      "idiom" : "ipad",
      "filename" : "Icon-App-76x76@2x.png",
      "scale" : "2x"
    },
    {
      "size" : "83.5x83.5",
      "idiom" : "ipad",
      "filename" : "Icon-App-83.5x83.5@2x.png",
      "scale" : "2x"
    },
    {
      "size" : "1024x1024",
      "idiom" : "ios-marketing",
      "filename" : "Icon-App-1024x1024@1x.png",
      "scale" : "1x"
    }
  ],
  "info" : {
    "version" : 1,
    "author" : "xcode"
  }
}


          
================================================
📄 ARCHIVO: ios\Runner\Assets.xcassets\LaunchImage.imageset\Contents.json
================================================

{
  "images" : [
    {
      "idiom" : "universal",
      "filename" : "LaunchImage.png",
      "scale" : "1x"
    },
    {
      "idiom" : "universal",
      "filename" : "LaunchImage@2x.png",
      "scale" : "2x"
    },
    {
      "idiom" : "universal",
      "filename" : "LaunchImage@3x.png",
      "scale" : "3x"
    }
  ],
  "info" : {
    "version" : 1,
    "author" : "xcode"
  }
}


          
================================================
📄 ARCHIVO: ios\Runner\Assets.xcassets\LaunchImage.imageset\README.md
================================================

# Launch Screen Assets

You can customize the launch screen with your own desired assets by replacing the image files in this directory.

You can also do it by opening your Flutter project's Xcode project with `open ios/Runner.xcworkspace`, selecting `Runner/Assets.xcassets` in the Project Navigator and dropping in the desired images.

          
================================================
📄 ARCHIVO: lib\core\constants\app_constants.dart
================================================

import 'package:flutter_dotenv/flutter_dotenv.dart';

class AppConstants {
  AppConstants._();

  static String get appwriteEndpoint =>
      dotenv.env['APPWRITE_ENDPOINT'] ?? 'https://cloud.appwrite.io/v1';
  static String get appwriteProjectId =>
      dotenv.env['APPWRITE_PROJECT_ID'] ?? '';
  static String get databaseId =>
      dotenv.env['APPWRITE_DATABASE_ID'] ?? 'electoral_db';
  static String get appwriteApiKey => dotenv.env['APPWRITE_API_KEY'] ?? '';

  static String get colUsersProfiles =>
      dotenv.env['COLLECTION_USERS_PROFILES'] ?? 'users_profiles';
  static String get colRecintos =>
      dotenv.env['COLLECTION_RECINTOS'] ?? 'recintos';
  static String get colMesas => dotenv.env['COLLECTION_MESAS'] ?? 'mesas';
  static String get colActas => dotenv.env['COLLECTION_ACTAS'] ?? 'actas';
  static String get colVotosDetalle =>
      dotenv.env['COLLECTION_VOTOS_DETALLE'] ?? 'votos_detalle';
  static String get colOrganizaciones =>
      dotenv.env['COLLECTION_ORGANIZACIONES'] ?? 'organizaciones_politicas';
  // NUEVO: colección pública (solo lectura para invitados) que resuelve
  // cédula -> email real, para poder loguear por cédula sin exponer
  // el resto del perfil antes de autenticar.
  static String get colLoginLookup =>
      dotenv.env['COLLECTION_LOGIN_LOOKUP'] ?? 'login_lookup';
  static String get storageBucketFotos =>
      dotenv.env['STORAGE_BUCKET_FOTOS'] ?? 'fotos_actas';

  static String get appName => dotenv.env['APP_NAME'] ?? 'Control Electoral';
  static String get canton => dotenv.env['CANTON'] ?? 'Rumiñahui';
  static String get provincia => dotenv.env['PROVINCIA'] ?? 'Pichincha';
  static String get defaultPassword =>
      dotenv.env['DEFAULT_PASSWORD'] ?? 'Ecuador2026';
  static String get accountVerificationUrl =>
      dotenv.env['APPWRITE_ACCOUNT_VERIFICATION_URL'] ?? '';
  static String get passwordRecoveryUrl =>
      dotenv.env['APPWRITE_PASSWORD_RECOVERY_URL'] ?? '';
  static double get sharpnessThreshold =>
      double.tryParse(dotenv.env['SHARPNESS_THRESHOLD'] ?? '220.0') ?? 220.0;
  static String get emailSuffix =>
      dotenv.env['EMAIL_SUFFIX'] ?? '@electoral.ec';
}


          
================================================
📄 ARCHIVO: lib\core\constants\roles.dart
================================================

enum UserRole {
  coordinadorProvincial,
  coordinadorRecinto,
  veedor;

  static UserRole fromString(String value) {
    switch (value) {
      case 'coordinador_provincial':
        return UserRole.coordinadorProvincial;
      case 'coordinador_recinto':
        return UserRole.coordinadorRecinto;
      case 'veedor':
        return UserRole.veedor;
      default:
        throw ArgumentError('Rol desconocido: $value');
    }
  }

  String toAppwriteLabel() {
    switch (this) {
      case UserRole.coordinadorProvincial:
        return 'coordinador_provincial';
      case UserRole.coordinadorRecinto:
        return 'coordinador_recinto';
      case UserRole.veedor:
        return 'veedor';
    }
  }

  String get displayName {
    switch (this) {
      case UserRole.coordinadorProvincial:
        return 'Coordinador Provincial';
      case UserRole.coordinadorRecinto:
        return 'Coordinador de Recinto';
      case UserRole.veedor:
        return 'Veedor de Mesa';
    }
  }
}

          
================================================
📄 ARCHIVO: lib\core\constants\routes.dart
================================================

// Rutas nombradas de la app — evita strings sueltos en el código.
class AppRoutes {
  AppRoutes._();

  static const String loading = '/loading';
  static const String login = '/login';
  static const String verifyEmail = '/verify';
  static const String changePassword = '/change-password';
  static const String provincial = '/provincial';
  static const String recinto = '/recinto';
  static const String veedor = '/veedor';

  static String recintoDetalle(String id) => '/provincial/recinto/$id';
  static String veedorActa(String mesaId, String tipo) =>
      '/veedor/acta/$mesaId/$tipo';
}


          
================================================
📄 ARCHIVO: lib\core\errors\exceptions.dart
================================================

// La capa de datos lanza estas excepciones.
// Los repositorios las capturan y las convierten a Failures.
// El dominio nunca ve clases de Appwrite directamente.

class AppwriteAuthException implements Exception {
  final String message;
  final int? code;
  AppwriteAuthException(this.message, [this.code]);

  @override
  String toString() => message;
}

class AppwriteServerException implements Exception {
  final String message;
  final int? code;
  AppwriteServerException(this.message, [this.code]);

  @override
  String toString() => message;
}

class NetworkException implements Exception {
  final String message;
  NetworkException([this.message = 'Sin conexión']);

  @override
  String toString() => message;
}

class LocationException implements Exception {
  final String message;
  LocationException([this.message = 'Error de ubicación']);

  @override
  String toString() => message;
}

class LocationPermissionDeniedException implements Exception {
  @override
  String toString() =>
      'Permiso de ubicación denegado. Actívalo para continuar.';
}

class LocalDatabaseException implements Exception {
  final String message;
  LocalDatabaseException([this.message = 'Error SQLite']);

  @override
  String toString() => message;
}

          
================================================
📄 ARCHIVO: lib\core\errors\failures.dart
================================================

// Los use cases devuelven Either<Failure, T>.
// Los errores son explícitos y manejados en tiempo de compilación.

abstract class Failure {
  final String message;
  const Failure(this.message);

  @override
  String toString() => message;
}

class NetworkFailure extends Failure {
  const NetworkFailure([super.message = 'Sin conexión a internet']);
}

class AuthFailure extends Failure {
  const AuthFailure([super.message = 'Credenciales incorrectas']);
}

class PermissionFailure extends Failure {
  const PermissionFailure([super.message = 'Sin permisos para esta acción']);
}

class ValidationFailure extends Failure {
  const ValidationFailure(super.message);
}

class LocationFailure extends Failure {
  const LocationFailure(
      [super.message = 'No se pudo obtener la ubicación. Activa el GPS.']);
}

class BlurryImageFailure extends Failure {
  const BlurryImageFailure([
    super.message =
        'La foto está borrosa. Tómala nuevamente con buena iluminación y sin movimiento.',
  ]);
}

class ImageFailure extends Failure {
  const ImageFailure([super.message = 'Error al procesar la imagen']);
}

class ServerFailure extends Failure {
  const ServerFailure([super.message = 'Error del servidor']);
}

class LocalDatabaseFailure extends Failure {
  const LocalDatabaseFailure([super.message = 'Error en base de datos local']);
}

class UnexpectedFailure extends Failure {
  const UnexpectedFailure([super.message = 'Error inesperado']);
}


          
================================================
📄 ARCHIVO: lib\core\router\app_router.dart
================================================

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:control_electoral/core/constants/roles.dart';
import 'package:control_electoral/core/constants/routes.dart';
import 'package:control_electoral/providers/auth_provider.dart';
import 'package:control_electoral/presentation/auth/login_screen.dart';
import 'package:control_electoral/presentation/auth/change_password_screen.dart';
import 'package:control_electoral/presentation/auth/verify_email_screen.dart';
import 'package:control_electoral/presentation/provincial/provincial_dashboard.dart';
import 'package:control_electoral/presentation/recinto/recinto_dashboard.dart';
import 'package:control_electoral/presentation/veedor/veedor_dashboard.dart';
import 'package:control_electoral/presentation/veedor/veedor_acta_screen.dart';
import 'package:control_electoral/presentation/shared/widgets/app_states.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authProvider);

  return GoRouter(
    initialLocation: AppRoutes.login,
    redirect: (context, state) {
      final isLogin = state.matchedLocation == AppRoutes.login;
      final isVerifyEmail = state.matchedLocation == AppRoutes.verifyEmail;
      final isChangePassword =
          state.matchedLocation == AppRoutes.changePassword;
      final isLoading = state.matchedLocation == AppRoutes.loading;

      if (isVerifyEmail) return null;

      return switch (authState) {
        AuthInitial() => isLoading ? null : AppRoutes.loading,
        AuthLoading() => (isLogin || isLoading) ? null : AppRoutes.loading,
        AuthUnauthenticated() => isLogin ? null : AppRoutes.login,
        AuthMustChangePassword() =>
          isChangePassword ? null : AppRoutes.changePassword,
        AuthAuthenticated(:final user) => switch (user.rol) {
            UserRole.coordinadorProvincial =>
              (isLogin || isChangePassword || isLoading)
                  ? AppRoutes.provincial
                  : null,
            UserRole.coordinadorRecinto =>
              (isLogin || isChangePassword || isLoading)
                  ? AppRoutes.recinto
                  : null,
            UserRole.veedor => (isLogin || isChangePassword || isLoading)
                ? AppRoutes.veedor
                : null,
          },
        AuthError() => isLogin ? null : AppRoutes.login,
      };
    },
    routes: [
      GoRoute(
          path: AppRoutes.loading, builder: (_, __) => const LoadingScreen()),
      GoRoute(path: AppRoutes.login, builder: (_, __) => const LoginScreen()),
      GoRoute(
        path: AppRoutes.verifyEmail,
        builder: (_, state) => VerifyEmailScreen(
          userId: state.uri.queryParameters['userId'],
          secret: state.uri.queryParameters['secret'],
        ),
      ),
      GoRoute(
          path: AppRoutes.changePassword,
          builder: (_, __) => const ChangePasswordScreen()),
      GoRoute(
        path: AppRoutes.provincial,
        builder: (_, __) => const ProvincialDashboard(),
        routes: [
          GoRoute(
            path: 'recinto/:id',
            builder: (_, state) => ProvincialRecintoDetalle(
                recintoId: state.pathParameters['id']!),
          ),
        ],
      ),
      GoRoute(
          path: AppRoutes.recinto,
          builder: (_, __) => const RecintoDashboard()),
      GoRoute(
        path: AppRoutes.veedor,
        builder: (_, __) => const VeedorDashboard(),
        routes: [
          GoRoute(
            path: 'acta/:mesaId/:tipo',
            builder: (_, state) => VeedorActaScreen(
              mesaId: state.pathParameters['mesaId']!,
              tipo: state.pathParameters['tipo']!,
            ),
          ),
        ],
      ),
    ],
    errorBuilder: (_, state) => Scaffold(
      body: Center(child: Text('Ruta no encontrada: ${state.error}')),
    ),
  );
});


          
================================================
📄 ARCHIVO: lib\core\theme\app_theme.dart
================================================

import 'package:flutter/material.dart';

class AppTheme {
  AppTheme._();

  static const Color primary        = Color(0xFF1565C0);
  static const Color primaryDark    = Color(0xFF003c8f);
  static const Color secondary      = Color(0xFFFFC107);
  static const Color success        = Color(0xFF2E7D32);
  static const Color warning        = Color(0xFFE65100);
  static const Color errorColor     = Color(0xFFC62828);
  static const Color background     = Color(0xFFF5F5F5);

  // Colores por rol — usados en badges y AppBars
  static const Color provincialColor = Color(0xFF4527A0);
  static const Color recintoColor    = Color(0xFF00695C);
  static const Color veedorColor     = Color(0xFFBF360C);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primary,
        brightness: Brightness.light,
      ),
      scaffoldBackgroundColor: background,
      appBarTheme: const AppBarTheme(
        backgroundColor: primary,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      cardTheme: CardThemeData(
        elevation: 1,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: Colors.white,
          minimumSize: const Size(double.infinity, 50),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: primary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: errorColor),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16, vertical: 14,
        ),
      ),
    );
  }
}


          
================================================
📄 ARCHIVO: lib\core\utils\gps_helper.dart
================================================

import 'package:geolocator/geolocator.dart';
import 'package:control_electoral/core/errors/exceptions.dart';

class GpsHelper {
  GpsHelper._();

  static Future<Position> getCurrentPosition() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw LocationException('El GPS está desactivado. Actívalo para continuar.');
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        throw LocationPermissionDeniedException();
      }
    }
    if (permission == LocationPermission.deniedForever) {
      throw LocationPermissionDeniedException();
    }

    try {
      return await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
        timeLimit: const Duration(seconds: 15),
      );
    } catch (e) {
      throw LocationException('No se pudo obtener la ubicación: $e');
    }
  }

  static Future<bool> hasPermission() async {
    final permission = await Geolocator.checkPermission();
    return permission == LocationPermission.always ||
        permission == LocationPermission.whileInUse;
  }

  /// Abre la pantalla de configuración de la APP (permisos).
  static Future<bool> openSettings() => Geolocator.openAppSettings();

  /// Abre la pantalla de configuración de UBICACIÓN del sistema.
  static Future<bool> openLocationSettings() =>
      Geolocator.openLocationSettings();

  static String formatCoords(double lat, double lng) =>
      '${lat.toStringAsFixed(6)}, ${lng.toStringAsFixed(6)}';
}

          
================================================
📄 ARCHIVO: lib\core\utils\image_sharpness.dart
================================================

import 'dart:math' as math;
import 'dart:typed_data';

import 'package:image/image.dart' as img;

class ImageSharpnessMetrics {
  final bool decoded;
  final int width;
  final int height;
  final double variance;
  final double effectiveThreshold;
  final String? rejectionReason;

  const ImageSharpnessMetrics({
    required this.decoded,
    required this.width,
    required this.height,
    required this.variance,
    required this.effectiveThreshold,
    required this.rejectionReason,
  });

  bool get isAcceptable => decoded && rejectionReason == null;

  Map<String, Object?> toMap() => {
        'decoded': decoded,
        'width': width,
        'height': height,
        'variance': variance,
        'effectiveThreshold': effectiveThreshold,
        'rejectionReason': rejectionReason,
      };

  factory ImageSharpnessMetrics.fromMap(Map<Object?, Object?> map) {
    return ImageSharpnessMetrics(
      decoded: map['decoded'] as bool? ?? false,
      width: map['width'] as int? ?? 0,
      height: map['height'] as int? ?? 0,
      variance: (map['variance'] as num?)?.toDouble() ?? -1,
      effectiveThreshold: (map['effectiveThreshold'] as num?)?.toDouble() ?? 0,
      rejectionReason: map['rejectionReason'] as String?,
    );
  }

  static ImageSharpnessMetrics undecoded({
    required double threshold,
    String? reason,
  }) {
    return ImageSharpnessMetrics(
      decoded: false,
      width: 0,
      height: 0,
      variance: -1,
      effectiveThreshold: threshold,
      rejectionReason: reason ?? 'No se pudo decodificar la imagen.',
    );
  }
}

class ImageSharpnessValidator {
  static const double defaultThreshold = 100.0;
  static const int _maxAnalysisSide = 800;
  static const int _sampleStep = 3;

  static double calculateVariance(Uint8List imageBytes) {
    return analyze(imageBytes).variance;
  }

  static bool isSharp(double variance, {double threshold = defaultThreshold}) =>
      variance >= threshold;

  static ImageSharpnessMetrics analyze(
    Uint8List imageBytes, {
    double threshold = defaultThreshold,
  }) {
    final effectiveThreshold =
        (threshold.isFinite && threshold > 0) ? threshold : defaultThreshold;

    try {
      final decoded = img.decodeImage(imageBytes);
      if (decoded == null) {
        return ImageSharpnessMetrics.undecoded(threshold: effectiveThreshold);
      }

      final gray = _prepareForAnalysis(decoded);
      final variance = _laplacianVariance(gray);

      final rejectionReason = variance < effectiveThreshold
          ? 'La foto se ve borrosa. Mantén el teléfono quieto y asegúrate de tener buena luz.'
          : null;

      return ImageSharpnessMetrics(
        decoded: true,
        width: decoded.width,
        height: decoded.height,
        variance: variance,
        effectiveThreshold: effectiveThreshold,
        rejectionReason: rejectionReason,
      );
    } catch (e) {
      return ImageSharpnessMetrics.undecoded(
        threshold: effectiveThreshold,
        reason: 'Error inesperado al analizar la imagen: $e',
      );
    }
  }

  static img.Image _prepareForAnalysis(img.Image source) {
    final longestSide = math.max(source.width, source.height);
    final resized = longestSide > _maxAnalysisSide
        ? img.copyResize(
            source,
            width: source.width >= source.height ? _maxAnalysisSide : null,
            height: source.height > source.width ? _maxAnalysisSide : null,
          )
        : source;
    return img.grayscale(resized);
  }

  static double _laplacianVariance(img.Image gray) {
    final width = gray.width;
    final height = gray.height;
    var count = 0;
    var mean = 0.0;
    var m2 = 0.0;

    for (var y = 1; y < height - 1; y += _sampleStep) {
      for (var x = 1; x < width - 1; x += _sampleStep) {
        final center = img.getLuminance(gray.getPixel(x, y)).toDouble();
        final top = img.getLuminance(gray.getPixel(x, y - 1)).toDouble();
        final bottom = img.getLuminance(gray.getPixel(x, y + 1)).toDouble();
        final left = img.getLuminance(gray.getPixel(x - 1, y)).toDouble();
        final right = img.getLuminance(gray.getPixel(x + 1, y)).toDouble();
        final laplacian = top + bottom + left + right - 4 * center;

        count++;
        final delta = laplacian - mean;
        mean += delta / count;
        m2 += delta * (laplacian - mean);
      }
    }

    if (count == 0) return 0;
    return m2 / count;
  }
}


          
================================================
📄 ARCHIVO: lib\core\utils\validators.dart
================================================

class Validators {
  Validators._();

  static bool validarCedula(String cedula) {
    final value = cedula.trim();
    if (value.length != 10) return false;
    if (!RegExp(r'^\d{10}$').hasMatch(value)) return false;
    if (RegExp(r'^(\d)\1{9}$').hasMatch(value)) return false;

    final provincia = int.parse(value.substring(0, 2));
    if (provincia < 1 || provincia > 24) return false;

    final tercerDigito = int.parse(value.substring(2, 3));
    if (tercerDigito > 5) return false;

    final digits = value.split('').map(int.parse).toList();
    int suma = 0;
    for (int i = 0; i < 9; i++) {
      int val = digits[i];
      if (i.isEven) {
        val *= 2;
        if (val > 9) val -= 9;
      }
      suma += val;
    }

    final digitoVerificador = (10 - (suma % 10)) % 10;
    return digitoVerificador == digits[9];
  }

  static bool validarEmail(String email) =>
      RegExp(r'^[^@]+@[^@]+\.[^@]+$').hasMatch(email);

  static String? cedulaValidator(String? value) {
    if (value == null || value.trim().isEmpty) return 'Ingresa la cédula';
    final cedula = value.trim();
    if (!RegExp(r'^\d+$').hasMatch(cedula)) {
      return 'La cédula solo debe contener números';
    }
    if (cedula.length != 10) return 'La cédula debe tener 10 dígitos';
    if (!validarCedula(cedula)) return 'Cédula inválida';
    return null;
  }

  static String? requerido(String? value, {String campo = 'Este campo'}) {
    if (value == null || value.trim().isEmpty) return '$campo es obligatorio';
    return null;
  }

  static String? soloLetras(String? value, {String campo = 'Este campo'}) {
    final requeridoError = requerido(value, campo: campo);
    if (requeridoError != null) return requeridoError;
    final text = value!.trim();
    if (!RegExp(r"^[a-zA-ZáéíóúÁÉÍÓÚñÑüÜ\s'-]+$").hasMatch(text)) {
      return '$campo solo debe contener letras';
    }
    return null;
  }

  static String? enteroPositivo(String? value, {String campo = 'Valor'}) {
    if (value == null || value.isEmpty) return '$campo es obligatorio';
    final n = int.tryParse(value);
    if (n == null) return '$campo debe ser un número entero';
    if (n < 0) return '$campo no puede ser negativo';
    return null;
  }

  static String? telefono(String? value, {String campo = 'Teléfono'}) {
    final requeridoError = requerido(value, campo: campo);
    if (requeridoError != null) return requeridoError;
    final text = value!.trim();
    if (!RegExp(r'^\d+$').hasMatch(text)) {
      return '$campo solo debe contener números';
    }
    if (text.length < 7 || text.length > 10) {
      return '$campo debe tener entre 7 y 10 dígitos';
    }
    return null;
  }
}


          
================================================
📄 ARCHIVO: lib\data\datasources\actas_datasource.dart
================================================

import 'dart:io';
import 'package:appwrite/appwrite.dart';
import 'package:control_electoral/core/constants/app_constants.dart';
import 'package:control_electoral/core/errors/exceptions.dart';
import 'package:control_electoral/data/datasources/appwrite_client.dart';
import 'package:control_electoral/data/models/acta_model.dart';
import 'package:control_electoral/domain/entities/acta.dart';

class ActasDatasource {
  final Databases _databases;
  final Storage _storage;

  ActasDatasource()
      : _databases = AppwriteClientProvider.databases,
        _storage = AppwriteClientProvider.storage;

  Future<ActaModel> createActa(Acta acta, File fotoFile) async {
    try {
      final fileId = ID.unique();
      await _storage.createFile(
        bucketId: AppConstants.storageBucketFotos,
        fileId: fileId,
        file: InputFile.fromPath(
          path: fotoFile.path,
          filename: 'acta_${acta.mesaId}_${acta.tipo.name}_$fileId.jpg',
        ),
      );

      final doc = await _databases.createDocument(
        databaseId: AppConstants.databaseId,
        collectionId: AppConstants.colActas,
        documentId: ID.unique(),
        data: {
          'mesa_id': acta.mesaId,
          'tipo': acta.tipo == TipoActa.alcalde ? 'alcalde' : 'prefecto',
          'total_sufragantes': acta.totalSufragantes,
          'votos_nulos': acta.votosNulos,
          'votos_blancos': acta.votosBlancos,
          'foto_file_id': fileId,
          'latitud': acta.latitud,
          'longitud': acta.longitud,
          'registrada_por': acta.registradaPor,
          'estado': 'registrada',
          'sync_pendiente': false,
          'registrada_en': DateTime.now().toIso8601String(),
        },
      );

      for (final voto in acta.votosDetalle) {
        await _databases.createDocument(
          databaseId: AppConstants.databaseId,
          collectionId: AppConstants.colVotosDetalle,
          documentId: ID.unique(),
          data: {
            'acta_id': doc.$id,
            'organizacion_id': voto.organizacionId,
            'nombre_organizacion': voto.nombreOrganizacion,
            'votos': voto.votos,
          },
        );
      }

      return await _enriquecerActa(doc.data);
    } on AppwriteException catch (e) {
      throw AppwriteServerException(e.message ?? 'Error al crear acta');
    }
  }

  Future<ActaModel> updateActa(Acta acta, {File? nuevaFoto}) async {
    try {
      String? fileId = acta.fotoFileId;

      if (nuevaFoto != null) {
        // Eliminar foto anterior si existe
        if (fileId != null && fileId.isNotEmpty) {
          try {
            await _storage.deleteFile(
              bucketId: AppConstants.storageBucketFotos,
              fileId: fileId,
            );
          } catch (_) {}
        }
        // Subir nueva foto
        fileId = ID.unique();
        await _storage.createFile(
          bucketId: AppConstants.storageBucketFotos,
          fileId: fileId,
          file: InputFile.fromPath(
            path: nuevaFoto.path,
            filename: 'acta_${acta.mesaId}_${acta.tipo.name}_$fileId.jpg',
          ),
        );
      }

      // Actualizar documento principal
      final doc = await _databases.updateDocument(
        databaseId: AppConstants.databaseId,
        collectionId: AppConstants.colActas,
        documentId: acta.id,
        data: {
          'total_sufragantes': acta.totalSufragantes,
          'votos_nulos': acta.votosNulos,
          'votos_blancos': acta.votosBlancos,
          if (fileId != null) 'foto_file_id': fileId,
          if (acta.latitud != null) 'latitud': acta.latitud,
          if (acta.longitud != null) 'longitud': acta.longitud,
          'estado': 'corregida',
        },
      );

      // Borrar votos anteriores y recrear
      final votosAnteriores = await _databases.listDocuments(
        databaseId: AppConstants.databaseId,
        collectionId: AppConstants.colVotosDetalle,
        queries: [Query.equal('acta_id', acta.id)],
      );
      for (final v in votosAnteriores.documents) {
        await _databases.deleteDocument(
          databaseId: AppConstants.databaseId,
          collectionId: AppConstants.colVotosDetalle,
          documentId: v.$id,
        );
      }
      for (final voto in acta.votosDetalle) {
        await _databases.createDocument(
          databaseId: AppConstants.databaseId,
          collectionId: AppConstants.colVotosDetalle,
          documentId: ID.unique(),
          data: {
            'acta_id': acta.id,
            'organizacion_id': voto.organizacionId,
            'nombre_organizacion': voto.nombreOrganizacion,
            'votos': voto.votos,
          },
        );
      }

      return await _enriquecerActa(doc.data);
    } on AppwriteException catch (e) {
      throw AppwriteServerException(e.message ?? 'Error al actualizar acta');
    }
  }

  Future<List<ActaModel>> getActasByMesa(String mesaId) async {
    try {
      final result = await _databases.listDocuments(
        databaseId: AppConstants.databaseId,
        collectionId: AppConstants.colActas,
        queries: [Query.equal('mesa_id', mesaId)],
      );
      return await Future.wait(
        result.documents.map((doc) => _enriquecerActa(doc.data)),
      );
    } on AppwriteException catch (e) {
      throw AppwriteServerException(e.message ?? 'Error al obtener actas');
    }
  }

  Future<List<ActaModel>> getActasByRecinto(String recintoId) async {
    try {
      // Primero obtener mesas del recinto
      final mesasResult = await _databases.listDocuments(
        databaseId: AppConstants.databaseId,
        collectionId: AppConstants.colMesas,
        queries: [Query.equal('recinto_id', recintoId)],
      );
      final mesaIds = mesasResult.documents.map((d) => d.$id).toList();
      if (mesaIds.isEmpty) return [];

      final actasResult = await _databases.listDocuments(
        databaseId: AppConstants.databaseId,
        collectionId: AppConstants.colActas,
        queries: [Query.equal('mesa_id', mesaIds)],
      );

      return await Future.wait(
        actasResult.documents.map((doc) => _enriquecerActa(doc.data)),
      );
    } on AppwriteException catch (e) {
      throw AppwriteServerException(e.message ?? 'Error al obtener actas del recinto');
    }
  }

  Future<ActaModel?> getActaByMesaTipo(String mesaId, TipoActa tipo) async {
    try {
      final result = await _databases.listDocuments(
        databaseId: AppConstants.databaseId,
        collectionId: AppConstants.colActas,
        queries: [
          Query.equal('mesa_id', mesaId),
          Query.equal('tipo', tipo == TipoActa.alcalde ? 'alcalde' : 'prefecto'),
        ],
      );
      if (result.documents.isEmpty) return null;
      return _enriquecerActa(result.documents.first.data);
    } on AppwriteException catch (e) {
      throw AppwriteServerException(e.message ?? 'Error al obtener acta');
    }
  }

  Future<ActaModel> _enriquecerActa(Map<String, dynamic> actaDoc) async {
    final id = actaDoc['\$id'] as String;
    final votosResult = await _databases.listDocuments(
      databaseId: AppConstants.databaseId,
      collectionId: AppConstants.colVotosDetalle,
      queries: [Query.equal('acta_id', id)],
    );
    final votos = votosResult.documents.map((d) => d.data).toList();
    return ActaModel.fromDocument(actaDoc, votos);
  }
}

          
================================================
📄 ARCHIVO: lib\data\datasources\appwrite_client.dart
================================================

import 'package:appwrite/appwrite.dart';
import 'package:control_electoral/core/constants/app_constants.dart';

// Singleton del cliente Appwrite.
// Se instancia una sola vez y se comparte en toda la app vía Riverpod.
class AppwriteClientProvider {
  static Client? _client;

  static Client get client {
    _client ??= Client()
      ..setEndpoint(AppConstants.appwriteEndpoint)
      ..setProject(AppConstants.appwriteProjectId)
      ..setSelfSigned(status: false); // true solo para Appwrite local sin SSL
    return _client!;
  }

  static Account get account => Account(client);
  static Databases get databases => Databases(client);
  static Storage get storage => Storage(client);
}

          
================================================
📄 ARCHIVO: lib\data\datasources\appwrite_mesas_datasource.dart
================================================

import 'package:appwrite/appwrite.dart';
import 'package:control_electoral/core/constants/app_constants.dart';
import 'package:control_electoral/core/errors/exceptions.dart';
import 'package:control_electoral/data/datasources/appwrite_client.dart';
import 'package:control_electoral/data/models/mesa_model.dart';
import 'package:control_electoral/data/models/user_profile_model.dart';
import 'package:control_electoral/domain/entities/mesa.dart';

class AppwriteMesasDatasource {
  final Databases _databases;
  AppwriteMesasDatasource() : _databases = AppwriteClientProvider.databases;

  Future<List<MesaModel>> getMesasByRecinto(String recintoId) async {
    try {
      final result = await _databases.listDocuments(
        databaseId: AppConstants.databaseId,
        collectionId: AppConstants.colMesas,
        queries: [Query.equal('recinto_id', recintoId), Query.limit(100)],
      );
      return result.documents.map((d) => MesaModel.fromDocument(d.data)).toList();
    } on AppwriteException catch (e) {
      throw AppwriteServerException(e.message ?? 'Error al obtener mesas');
    }
  }

  Future<List<MesaModel>> getMesasByVeedor(String veedorId) async {
    try {
      final result = await _databases.listDocuments(
        databaseId: AppConstants.databaseId,
        collectionId: AppConstants.colMesas,
        queries: [Query.equal('veedor_id', veedorId)],
      );
      return result.documents.map((d) => MesaModel.fromDocument(d.data)).toList();
    } on AppwriteException catch (e) {
      throw AppwriteServerException(e.message ?? 'Error al obtener mesas del veedor');
    }
  }

  Future<MesaModel> getMesaById(String id) async {
    try {
      final doc = await _databases.getDocument(
        databaseId: AppConstants.databaseId,
        collectionId: AppConstants.colMesas,
        documentId: id,
      );
      return MesaModel.fromDocument(doc.data);
    } on AppwriteException catch (e) {
      throw AppwriteServerException(e.message ?? 'Error al obtener mesa');
    }
  }

  Future<void> asignarVeedor(String mesaId, String veedorId, String veedorNombre) async {
    try {
      await _databases.updateDocument(
        databaseId: AppConstants.databaseId,
        collectionId: AppConstants.colMesas,
        documentId: mesaId,
        data: {'veedor_id': veedorId, 'veedor_nombre': veedorNombre},
      );
    } on AppwriteException catch (e) {
      throw AppwriteServerException(e.message ?? 'Error al asignar veedor');
    }
  }

  Future<void> actualizarEstado(String mesaId, EstadoMesa estado) async {
    try {
      await _databases.updateDocument(
        databaseId: AppConstants.databaseId,
        collectionId: AppConstants.colMesas,
        documentId: mesaId,
        data: {'estado': estado.name},
      );
    } on AppwriteException catch (e) {
      throw AppwriteServerException(e.message ?? 'Error al actualizar estado');
    }
  }

  Future<List<UserProfileModel>> getVeedoresByRecinto(String recintoId) async {
    try {
      final queries = <String>[Query.equal('rol', 'veedor')];
      if (recintoId.isNotEmpty) queries.add(Query.equal('recinto_id', recintoId));

      final result = await _databases.listDocuments(
        databaseId: AppConstants.databaseId,
        collectionId: AppConstants.colUsersProfiles,
        queries: queries,
      );

      return result.documents
          .map((d) => UserProfileModel.fromDocument(d.data))
          .toList();
    } on AppwriteException catch (e) {
      throw AppwriteServerException(e.message ?? 'Error al obtener veedores');
    }
  }

  Future<void> crearMesa({
    required String recintoId,
    required String numeroJrv,
  }) async {
    try {
      await _databases.createDocument(
        databaseId: AppConstants.databaseId,
        collectionId: AppConstants.colMesas,
        documentId: ID.unique(),
        data: {
          'recinto_id': recintoId,
          'numero_jrv': numeroJrv,
          'estado': 'pendiente',
        },
      );
    } on AppwriteException catch (e) {
      throw AppwriteServerException(e.message ?? 'Error al crear mesa');
    }
  }

  Future<void> eliminarMesa(String mesaId) async {
    try {
      await _databases.deleteDocument(
        databaseId: AppConstants.databaseId,
        collectionId: AppConstants.colMesas,
        documentId: mesaId,
      );
    } on AppwriteException catch (e) {
      throw AppwriteServerException(e.message ?? 'Error al eliminar mesa');
    }
  }
}


          
================================================
📄 ARCHIVO: lib\data\datasources\appwrite_recintos_datasource.dart
================================================

import 'package:appwrite/appwrite.dart';
import 'package:control_electoral/core/constants/app_constants.dart';
import 'package:control_electoral/core/errors/exceptions.dart';
import 'package:control_electoral/data/datasources/appwrite_client.dart';
import 'package:control_electoral/data/models/recinto_model.dart';
import 'package:control_electoral/data/models/user_profile_model.dart';

class AppwriteRecintosDatasource {
  final Databases _databases;
  AppwriteRecintosDatasource() : _databases = AppwriteClientProvider.databases;

  Future<List<RecintoModel>> getAllRecintos() async {
    try {
      final result = await _databases.listDocuments(
        databaseId: AppConstants.databaseId,
        collectionId: AppConstants.colRecintos,
        queries: [Query.equal('activo', true), Query.limit(100)],
      );
      return result.documents.map((d) => RecintoModel.fromDocument(d.data)).toList();
    } on AppwriteException catch (e) {
      throw AppwriteServerException(e.message ?? 'Error al obtener recintos');
    }
  }

  Future<RecintoModel> getRecintoById(String id) async {
    try {
      final doc = await _databases.getDocument(
        databaseId: AppConstants.databaseId,
        collectionId: AppConstants.colRecintos,
        documentId: id,
      );
      return RecintoModel.fromDocument(doc.data);
    } on AppwriteException catch (e) {
      throw AppwriteServerException(e.message ?? 'Error al obtener recinto');
    }
  }

  Future<RecintoModel> getRecintoByCoordinador(String coordinadorId) async {
    try {
      final result = await _databases.listDocuments(
        databaseId: AppConstants.databaseId,
        collectionId: AppConstants.colRecintos,
        queries: [Query.equal('coordinador_id', coordinadorId)],
      );
      if (result.documents.isEmpty) {
        throw AppwriteServerException('No tienes un recinto asignado', 404);
      }
      return RecintoModel.fromDocument(result.documents.first.data);
    } on AppwriteException catch (e) {
      throw AppwriteServerException(e.message ?? 'Error al obtener recinto');
    }
  }

  Future<RecintoModel> createRecinto(Map<String, dynamic> data) async {
    try {
      final doc = await _databases.createDocument(
        databaseId: AppConstants.databaseId,
        collectionId: AppConstants.colRecintos,
        documentId: ID.unique(),
        data: data,
      );
      return RecintoModel.fromDocument(doc.data);
    } on AppwriteException catch (e) {
      throw AppwriteServerException(e.message ?? 'Error al crear recinto');
    }
  }

  Future<RecintoModel> updateRecinto(String id, Map<String, dynamic> data) async {
    try {
      final doc = await _databases.updateDocument(
        databaseId: AppConstants.databaseId,
        collectionId: AppConstants.colRecintos,
        documentId: id,
        data: data,
      );
      return RecintoModel.fromDocument(doc.data);
    } on AppwriteException catch (e) {
      throw AppwriteServerException(e.message ?? 'Error al actualizar recinto');
    }
  }

  Future<void> asignarCoordinador(
      String recintoId, String coordinadorId, String coordinadorNombre) async {
    try {
      await _databases.updateDocument(
        databaseId: AppConstants.databaseId,
        collectionId: AppConstants.colRecintos,
        documentId: recintoId,
        data: {'coordinador_id': coordinadorId, 'coordinador_nombre': coordinadorNombre},
      );
    } on AppwriteException catch (e) {
      throw AppwriteServerException(e.message ?? 'Error al asignar coordinador');
    }
  }

  Future<List<UserProfileModel>> getCoordinadoresDisponibles() async {
    try {
      final result = await _databases.listDocuments(
        databaseId: AppConstants.databaseId,
        collectionId: AppConstants.colUsersProfiles,
        queries: [Query.equal('rol', 'coordinador_recinto')],
      );
      return result.documents
          .map((d) => UserProfileModel.fromDocument(d.data))
          .toList();
    } on AppwriteException catch (e) {
      throw AppwriteServerException(e.message ?? 'Error al obtener coordinadores');
    }
  }

  Future<void> recalcularMesasCompletas(String recintoId) async {
  try {
    final result = await _databases.listDocuments(
      databaseId: AppConstants.databaseId,
      collectionId: AppConstants.colMesas,
      queries: [
        Query.equal('recinto_id', recintoId),
        Query.equal('estado', 'completa'),
        Query.limit(1),
      ],
    );
    await _databases.updateDocument(
      databaseId: AppConstants.databaseId,
      collectionId: AppConstants.colRecintos,
      documentId: recintoId,
      data: {'mesas_completas': result.total},
    );
  } on AppwriteException catch (e) {
    throw AppwriteServerException(
        e.message ?? 'Error al actualizar avance del recinto');
  }
}

}

          
================================================
📄 ARCHIVO: lib\data\datasources\auth_datasource.dart
================================================

import 'package:appwrite/appwrite.dart';
import 'package:appwrite/models.dart' as appwrite_models;
import 'package:control_electoral/core/constants/app_constants.dart';
import 'package:control_electoral/core/errors/exceptions.dart';
import 'package:control_electoral/data/datasources/appwrite_client.dart';
import 'package:control_electoral/data/models/user_profile_model.dart';

class AuthDatasource {
  final Account _account;
  final Databases _databases;

  AuthDatasource()
      : _account = AppwriteClientProvider.account,
        _databases = AppwriteClientProvider.databases;

  /// Resuelve la cédula al email REAL del usuario consultando la colección
  /// pública de solo lectura `login_lookup`. Esto permite seguir logueando
  /// por cédula aunque la cuenta de Appwrite use el correo real (necesario
  /// para que la verificación nativa de Appwrite le llegue al usuario).
  Future<String> _resolverEmailPorCedula(String cedula) async {
    try {
      final result = await _databases.listDocuments(
        databaseId: AppConstants.databaseId,
        collectionId: AppConstants.colLoginLookup,
        queries: [Query.equal('cedula', cedula), Query.limit(1)],
      );
      if (result.documents.isEmpty) {
        throw AppwriteAuthException('Cédula o contraseña incorrecta', 401);
      }
      return result.documents.first.data['email'] as String;
    } on AppwriteAuthException {
      rethrow;
    } on AppwriteException catch (e) {
      throw AppwriteServerException(
          e.message ?? 'Error al validar la cédula', e.code);
    }
  }

  Future<UserProfileModel> login(String cedula, String password) async {
    try {
      final email = await _resolverEmailPorCedula(cedula);

      await _account.createEmailPasswordSession(
        email: email,
        password: password,
      );

      try {
        final appwrite_models.User user = await _account.get();
        if (!user.emailVerification) {
          await _deleteCurrentSessionSilently();
          throw AppwriteAuthException(
            'Tu cuenta aún no ha sido verificada. Revisa tu correo.',
            403,
          );
        }
        return await _getUserProfile(user.$id);
      } catch (e) {
        await _deleteCurrentSessionSilently();
        rethrow;
      }
    } on AppwriteAuthException {
      rethrow;
    } on AppwriteException catch (e) {
      if (e.code == 401) {
        throw AppwriteAuthException('Cédula o contraseña incorrecta', 401);
      }
      throw AppwriteServerException(e.message ?? 'Error del servidor', e.code);
    }
  }

  Future<void> logout() async {
    try {
      await _account.deleteSession(sessionId: 'current');
    } on AppwriteException catch (e) {
      throw AppwriteServerException(e.message ?? 'Error al cerrar sesión');
    }
  }

  Future<UserProfileModel?> getCurrentUser() async {
    try {
      final user = await _account.get();
      return await _getUserProfile(user.$id);
    } on AppwriteException {
      return null;
    }
  }

  Future<void> changePassword(String newPassword, {String? oldPassword}) async {
    try {
      await _account.updatePassword(
        password: newPassword,
        oldPassword: oldPassword,
      );
    } on AppwriteException catch (e) {
      throw AppwriteServerException(e.message ?? 'Error al cambiar contraseña');
    }
  }

  Future<void> sendPasswordRecovery(String email) async {
    try {
      final recoveryUrl = AppConstants.passwordRecoveryUrl;
      if (recoveryUrl.isEmpty) {
        throw AppwriteServerException(
          'Configura APPWRITE_PASSWORD_RECOVERY_URL en .env y registra ese dominio como plataforma Web en Appwrite.',
        );
      }
      await _account.createRecovery(
        email: email,
        url: recoveryUrl,
      );
    } on AppwriteException catch (e) {
      throw AppwriteServerException(
          e.message ?? 'Error al enviar recuperación');
    }
  }

  Future<void> updateMustChangePassword(String userId, bool value) async {
    try {
      await _databases.updateDocument(
        databaseId: AppConstants.databaseId,
        collectionId: AppConstants.colUsersProfiles,
        documentId: userId,
        data: {'must_change_password': value},
      );
    } on AppwriteException catch (e) {
      throw AppwriteServerException(e.message ?? 'Error al actualizar perfil');
    }
  }

  Future<UserProfileModel> _getUserProfile(String userId) async {
    try {
      final doc = await _databases.getDocument(
        databaseId: AppConstants.databaseId,
        collectionId: AppConstants.colUsersProfiles,
        documentId: userId,
      );
      return UserProfileModel.fromDocument(doc.data);
    } on AppwriteException {
      rethrow;
    }
  }

  Future<void> _deleteCurrentSessionSilently() async {
    try {
      await _account.deleteSession(sessionId: 'current');
    } catch (_) {}
  }
}


          
================================================
📄 ARCHIVO: lib\data\datasources\local_db_datasource.dart
================================================

import 'dart:convert';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:control_electoral/core/errors/exceptions.dart';
import 'package:control_electoral/domain/entities/acta.dart';

class LocalDbDatasource {
  static Database? _db;

  static const _createActasTable = '''
    CREATE TABLE IF NOT EXISTS actas_offline (
      id TEXT PRIMARY KEY,
      mesa_id TEXT NOT NULL,
      tipo TEXT NOT NULL,
      total_sufragantes INTEGER NOT NULL,
      votos_nulos INTEGER NOT NULL,
      votos_blancos INTEGER NOT NULL,
      votos_detalle TEXT NOT NULL,
      foto_path TEXT,
      latitud REAL,
      longitud REAL,
      registrada_por TEXT NOT NULL,
      estado TEXT NOT NULL DEFAULT 'borrador',
      sync_pending INTEGER NOT NULL DEFAULT 1,
      registrada_en TEXT
    )
  ''';

  Future<Database> get database async {
    _db ??= await _initDb();
    return _db!;
  }

  Future<Database> _initDb() async {
    final path = join(await getDatabasesPath(), 'electoral_offline.db');
    return openDatabase(path, version: 1,
        onCreate: (db, _) => db.execute(_createActasTable));
  }

  Future<void> saveActa({
    required String id,
    required String mesaId,
    required TipoActa tipo,
    required int totalSufragantes,
    required int votosNulos,
    required int votosBlancos,
    required List<VotoOrganizacion> votosDetalle,
    String? fotoPath,
    double? latitud,
    double? longitud,
    required String registradaPor,
  }) async {
    try {
      final db = await database;
      await db.insert(
        'actas_offline',
        {
          'id': id,
          'mesa_id': mesaId,
          'tipo': tipo.name,
          'total_sufragantes': totalSufragantes,
          'votos_nulos': votosNulos,
          'votos_blancos': votosBlancos,
          'votos_detalle': jsonEncode(votosDetalle
              .map((v) => {
                    'organizacion_id': v.organizacionId,
                    'nombre_organizacion': v.nombreOrganizacion,
                    'votos': v.votos,
                  })
              .toList()),
          'foto_path': fotoPath,
          'latitud': latitud,
          'longitud': longitud,
          'registrada_por': registradaPor,
          'estado': 'borrador',
          'sync_pending': 1,
          'registrada_en': DateTime.now().toIso8601String(),
        },
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    } catch (e) {
      throw LocalDatabaseException('Error al guardar acta offline: $e');
    }
  }

  Future<List<Map<String, dynamic>>> getPendingActas() async {
    try {
      final db = await database;
      return db.query('actas_offline', where: 'sync_pending = ?', whereArgs: [1]);
    } catch (e) {
      throw LocalDatabaseException('Error al leer actas pendientes: $e');
    }
  }

  Future<void> markAsSynced(String id) async {
    try {
      final db = await database;
      await db.delete('actas_offline', where: 'id = ?', whereArgs: [id]);
    } catch (e) {
      throw LocalDatabaseException('Error al marcar como sincronizada: $e');
    }
  }

  Future<int> getPendingCount() async {
    final db = await database;
    final result = await db.rawQuery(
        'SELECT COUNT(*) as count FROM actas_offline WHERE sync_pending = 1');
    return result.first['count'] as int;
  }

  static List<VotoOrganizacion> parseVotosDetalle(String json) {
    final list = jsonDecode(json) as List<dynamic>;
    return list
        .map((v) => VotoOrganizacion(
              organizacionId: v['organizacion_id'] as String,
              nombreOrganizacion: v['nombre_organizacion'] as String,
              votos: v['votos'] as int,
            ))
        .toList();
  }
}

          
================================================
📄 ARCHIVO: lib\data\datasources\organizaciones_datasource.dart
================================================

import 'package:appwrite/appwrite.dart';
import 'package:control_electoral/core/constants/app_constants.dart';
import 'package:control_electoral/core/errors/exceptions.dart';
import 'package:control_electoral/data/datasources/appwrite_client.dart';
import 'package:control_electoral/data/models/organizacion_model.dart';

class OrganizacionesDatasource {
  final Databases _databases;
  OrganizacionesDatasource() : _databases = AppwriteClientProvider.databases;

  Future<List<OrganizacionModel>> getOrganizaciones() async {
    try {
      final result = await _databases.listDocuments(
        databaseId: AppConstants.databaseId,
        collectionId: AppConstants.colOrganizaciones,
        queries: [Query.orderAsc('numero_lista'), Query.limit(20)],
      );
      return result.documents
          .map((d) => OrganizacionModel.fromDocument(d.data))
          .toList();
    } on AppwriteException catch (e) {
      throw AppwriteServerException(
          e.message ?? 'Error al obtener organizaciones');
    }
  }
}

          
================================================
📄 ARCHIVO: lib\data\models\acta_model.dart
================================================

import 'package:control_electoral/domain/entities/acta.dart';

class ActaModel extends Acta {
  const ActaModel({
    required super.id,
    required super.mesaId,
    required super.tipo,
    required super.totalSufragantes,
    required super.votosNulos,
    required super.votosBlancos,
    required super.votosDetalle,
    super.fotoFileId,
    super.latitud,
    super.longitud,
    required super.registradaPor,
    required super.estado,
    required super.syncPendiente,
    super.registradaEn,
  });

  factory ActaModel.fromDocument(
    Map<String, dynamic> doc,
    List<Map<String, dynamic>> votosDoc,
  ) {
    return ActaModel(
      id: doc['\$id'] as String,
      mesaId: doc['mesa_id'] as String,
      tipo: doc['tipo'] == 'alcalde' ? TipoActa.alcalde : TipoActa.prefecto,
      totalSufragantes: doc['total_sufragantes'] as int,
      votosNulos: doc['votos_nulos'] as int,
      votosBlancos: doc['votos_blancos'] as int,
      fotoFileId: doc['foto_file_id'] as String?,
      latitud: (doc['latitud'] as num?)?.toDouble(),
      longitud: (doc['longitud'] as num?)?.toDouble(),
      registradaPor: doc['registrada_por'] as String,
      estado: _parseEstado(doc['estado'] as String),
      syncPendiente: doc['sync_pendiente'] as bool? ?? false,
      registradaEn: doc['registrada_en'] != null
          ? DateTime.parse(doc['registrada_en'] as String)
          : null,
      votosDetalle: votosDoc
          .map(
            (v) => VotoOrganizacion(
              organizacionId: v['organizacion_id'] as String,
              nombreOrganizacion: v['nombre_organizacion'] as String,
              votos: v['votos'] as int,
            ),
          )
          .toList(),
    );
  }

  Map<String, dynamic> toDocument() {
    return {
      'mesa_id': mesaId,
      'tipo': tipo == TipoActa.alcalde ? 'alcalde' : 'prefecto',
      'total_sufragantes': totalSufragantes,
      'votos_nulos': votosNulos,
      'votos_blancos': votosBlancos,
      if (fotoFileId != null) 'foto_file_id': fotoFileId,
      if (latitud != null) 'latitud': latitud,
      if (longitud != null) 'longitud': longitud,
      'registrada_por': registradaPor,
      'estado': estado.name,
      'sync_pendiente': syncPendiente,
      'registrada_en': registradaEn?.toIso8601String(),
    };
  }

  static EstadoActa _parseEstado(String s) {
    switch (s) {
      case 'registrada': return EstadoActa.registrada;
      case 'corregida':  return EstadoActa.corregida;
      default:           return EstadoActa.borrador;
    }
  }
}

          
================================================
📄 ARCHIVO: lib\data\models\mesa_model.dart
================================================

import 'package:control_electoral/domain/entities/mesa.dart';

class MesaModel extends Mesa {
  const MesaModel({
    required super.id,
    required super.recintoId,
    required super.numeroJrv,
    super.veedorId,
    super.veedorNombre,
    required super.estado,
  });

  factory MesaModel.fromDocument(Map<String, dynamic> doc) {
    return MesaModel(
      id: doc['\$id'] as String,
      recintoId: doc['recinto_id'] as String,
      numeroJrv: doc['numero_jrv'] as String,
      veedorId: doc['veedor_id'] as String?,
      veedorNombre: doc['veedor_nombre'] as String?,
      estado: _parseEstado(doc['estado'] as String? ?? 'pendiente'),
    );
  }

  Map<String, dynamic> toDocument() => {
        'recinto_id': recintoId,
        'numero_jrv': numeroJrv,
        if (veedorId != null) 'veedor_id': veedorId,
        if (veedorNombre != null) 'veedor_nombre': veedorNombre,
        'estado': estado.name,
      };

  static EstadoMesa _parseEstado(String s) => switch (s) {
        'parcial'  => EstadoMesa.parcial,
        'completa' => EstadoMesa.completa,
        _          => EstadoMesa.pendiente,
      };
}

          
================================================
📄 ARCHIVO: lib\data\models\organizacion_model.dart
================================================

import 'package:control_electoral/domain/entities/organizacion_politica.dart';

class OrganizacionModel extends OrganizacionPolitica {
  const OrganizacionModel({
    required super.id,
    required super.nombre,
    required super.numeroLista,
    required super.candidatoAlcalde,
    required super.candidatoPrefecto,
  });

  factory OrganizacionModel.fromDocument(Map<String, dynamic> doc) {
    return OrganizacionModel(
      id: doc['\$id'] as String,
      nombre: doc['nombre'] as String,
      numeroLista: doc['numero_lista'] as int,
      candidatoAlcalde: doc['candidato_alcalde'] as String? ?? '',
      candidatoPrefecto: doc['candidato_prefecto'] as String? ?? '',
    );
  }

  Map<String, dynamic> toDocument() => {
        'nombre': nombre,
        'numero_lista': numeroLista,
        'candidato_alcalde': candidatoAlcalde,
        'candidato_prefecto': candidatoPrefecto,
      };
}

          
================================================
📄 ARCHIVO: lib\data\models\recinto_model.dart
================================================

import 'package:control_electoral/domain/entities/recinto.dart';

class RecintoModel extends Recinto {
  const RecintoModel({
    required super.id,
    required super.canton,
    required super.parroquia,
    required super.nombre,
    super.coordinadorId,
    super.coordinadorNombre,
    required super.totalMesas,
    required super.mesasCompletas,
    required super.activo,
  });

  factory RecintoModel.fromDocument(Map<String, dynamic> doc) {
    return RecintoModel(
      id: doc['\$id'] as String,
      canton: doc['canton'] as String,
      parroquia: doc['parroquia'] as String,
      nombre: doc['nombre'] as String,
      coordinadorId: doc['coordinador_id'] as String?,
      coordinadorNombre: doc['coordinador_nombre'] as String?,
      totalMesas: doc['total_mesas'] as int? ?? 0,
      mesasCompletas: doc['mesas_completas'] as int? ?? 0,
      activo: doc['activo'] as bool? ?? true,
    );
  }

  Map<String, dynamic> toDocument() => {
        'canton': canton,
        'parroquia': parroquia,
        'nombre': nombre,
        if (coordinadorId != null) 'coordinador_id': coordinadorId,
        if (coordinadorNombre != null) 'coordinador_nombre': coordinadorNombre,
        'total_mesas': totalMesas,
        'mesas_completas': mesasCompletas,
        'activo': activo,
      };
}

          
================================================
📄 ARCHIVO: lib\data\models\user_profile_model.dart
================================================

import 'package:control_electoral/core/constants/roles.dart';
import 'package:control_electoral/domain/entities/user_profile.dart';

// Model = Entity + lógica de serialización/deserialización.
// Solo esta capa sabe cómo se ve un documento de Appwrite.
class UserProfileModel extends UserProfile {
  const UserProfileModel({
    required super.id,
    required super.cedula,
    required super.nombres,
    required super.apellidos,
    required super.telefono,
    required super.email,
    required super.rol,
    required super.mustChangePassword,
    super.recintoId,
    required super.createdBy,
    required super.createdAt,
  });

  // Convierte un documento de Appwrite a la entidad del dominio
  factory UserProfileModel.fromDocument(Map<String, dynamic> doc) {
    return UserProfileModel(
      id: doc['\$id'] as String,
      cedula: doc['cedula'] as String,
      nombres: doc['nombres'] as String,
      apellidos: doc['apellidos'] as String,
      telefono: doc['telefono'] as String,
      email: doc['email'] as String,
      rol: UserRole.fromString(doc['rol'] as String),
      mustChangePassword: doc['must_change_password'] as bool? ?? true,
      recintoId: doc['recinto_id'] as String?,
      createdBy: doc['created_by'] as String? ?? '',
      createdAt: DateTime.parse(
        doc['\$createdAt'] as String? ?? DateTime.now().toIso8601String(),
      ),
    );
  }

  // Convierte la entidad a Map para guardar en Appwrite
  Map<String, dynamic> toDocument() {
    return {
      'cedula': cedula,
      'nombres': nombres,
      'apellidos': apellidos,
      'telefono': telefono,
      'email': email,
      'rol': rol.toAppwriteLabel(),
      'must_change_password': mustChangePassword,
      if (recintoId != null) 'recinto_id': recintoId,
      'created_by': createdBy,
    };
  }
}

          
================================================
📄 ARCHIVO: lib\data\repositories\actas_repository_impl.dart
================================================

import 'dart:io';
import 'package:control_electoral/core/errors/exceptions.dart';
import 'package:control_electoral/core/errors/failures.dart';
import 'package:control_electoral/data/datasources/actas_datasource.dart';
import 'package:control_electoral/data/datasources/appwrite_mesas_datasource.dart';
import 'package:control_electoral/data/datasources/appwrite_recintos_datasource.dart';
import 'package:control_electoral/data/datasources/local_db_datasource.dart';
import 'package:control_electoral/domain/entities/acta.dart';
import 'package:control_electoral/domain/entities/mesa.dart';
import 'package:control_electoral/domain/repositories/actas_repository.dart';

class ActasRepositoryImpl implements ActasRepository {
  final ActasDatasource _remote;
  final LocalDbDatasource _local;
  final AppwriteMesasDatasource _mesasDatasource;
  final AppwriteRecintosDatasource _recintosDatasource;

  ActasRepositoryImpl(
    this._remote,
    this._local,
    this._mesasDatasource,
    this._recintosDatasource,
  );

  @override
  Future<List<Acta>> getActasByMesa(String mesaId) async {
    try {
      return await _remote.getActasByMesa(mesaId);
    } on AppwriteServerException catch (e) {
      throw ServerFailure(e.message);
    }
  }

  @override
  Future<List<Acta>> getActasByRecinto(String recintoId) async {
    try {
      return await _remote.getActasByRecinto(recintoId);
    } on AppwriteServerException catch (e) {
      throw ServerFailure(e.message);
    }
  }

  @override
  Future<Acta?> getActaByMesaTipo(String mesaId, TipoActa tipo) async {
    try {
      return await _remote.getActaByMesaTipo(mesaId, tipo);
    } on AppwriteServerException catch (e) {
      throw ServerFailure(e.message);
    }
  }

  @override
  Future<Acta> createActa(Acta acta, File fotoFile) async {
    try {
      final creada = await _remote.createActa(acta, fotoFile);
      await _actualizarProgresoMesa(acta.mesaId);
      return creada;
    } on AppwriteServerException catch (e) {
      throw ServerFailure(e.message);
    }
  }

  @override
  Future<Acta> updateActa(Acta acta, {File? nuevaFoto}) async {
    try {
      final actualizada = await _remote.updateActa(acta, nuevaFoto: nuevaFoto);
      await _actualizarProgresoMesa(acta.mesaId);
      return actualizada;
    } on AppwriteServerException catch (e) {
      throw ServerFailure(e.message);
    }
  }

  /// Recalcula el estado de la mesa (pendiente/parcial/completa) según
  /// cuántas de las dos actas (alcalde y prefecto) ya fueron registradas,
  /// y propaga el cambio al contador de mesas completas del recinto.
  /// Si esto falla, no se interrumpe el flujo del veedor: el acta ya
  /// quedó guardada correctamente, solo el indicador de avance podría
  /// quedar desactualizado hasta el próximo registro.
  Future<void> _actualizarProgresoMesa(String mesaId) async {
    try {
      final actas = await _remote.getActasByMesa(mesaId);
      final tieneAlcalde = actas.any((a) => a.tipo == TipoActa.alcalde);
      final tienePrefecto = actas.any((a) => a.tipo == TipoActa.prefecto);

      final EstadoMesa nuevoEstado = (tieneAlcalde && tienePrefecto)
          ? EstadoMesa.completa
          : (tieneAlcalde || tienePrefecto)
              ? EstadoMesa.parcial
              : EstadoMesa.pendiente;

      await _mesasDatasource.actualizarEstado(mesaId, nuevoEstado);

      final mesa = await _mesasDatasource.getMesaById(mesaId);
      await _recintosDatasource.recalcularMesasCompletas(mesa.recintoId);
    } catch (_) {
      // No interrumpir el flujo del veedor por un fallo en el cálculo
      // de avance; el acta ya está guardada.
    }
  }

@override
  Future<void> syncActasPendientes() async {
    final pending = await _local.getPendingActas();
    for (final row in pending) {
      try {
        final votos = LocalDbDatasource.parseVotosDetalle(
            row['votos_detalle'] as String);
        final tipo =
            row['tipo'] == 'alcalde' ? TipoActa.alcalde : TipoActa.prefecto;
        final mesaId = row['mesa_id'] as String;

        final fotoPath = row['foto_path'] as String?;
        if (fotoPath == null) continue;
        final fotoFile = File(fotoPath);
        if (!fotoFile.existsSync()) continue;

        // Manejo de conflicto: puede que otro dispositivo (ej. el
        // coordinador de recinto) haya registrado o corregido esta misma
        // acta (mesa_id + tipo) mientras este veedor estaba offline. Si
        // creáramos ciegamente, quedaría un acta duplicada para la misma
        // mesa. En su lugar, si ya existe, actualizamos esa acta con los
        // datos capturados offline (última escritura gana) en vez de
        // crear una nueva.
        final existente = await _remote.getActaByMesaTipo(mesaId, tipo);

        if (existente != null) {
          final actaActualizada = Acta(
            id: existente.id,
            mesaId: mesaId,
            tipo: tipo,
            totalSufragantes: row['total_sufragantes'] as int,
            votosNulos: row['votos_nulos'] as int,
            votosBlancos: row['votos_blancos'] as int,
            votosDetalle: votos,
            fotoFileId: existente.fotoFileId,
            latitud: row['latitud'] as double?,
            longitud: row['longitud'] as double?,
            registradaPor: row['registrada_por'] as String,
            estado: EstadoActa.corregida,
            syncPendiente: false,
          );
          await _remote.updateActa(actaActualizada, nuevaFoto: fotoFile);
        } else {
          final acta = Acta(
            id: '',
            mesaId: mesaId,
            tipo: tipo,
            totalSufragantes: row['total_sufragantes'] as int,
            votosNulos: row['votos_nulos'] as int,
            votosBlancos: row['votos_blancos'] as int,
            votosDetalle: votos,
            latitud: row['latitud'] as double?,
            longitud: row['longitud'] as double?,
            registradaPor: row['registrada_por'] as String,
            estado: EstadoActa.borrador,
            syncPendiente: true,
          );
          await _remote.createActa(acta, fotoFile);
        }

        await _actualizarProgresoMesa(mesaId);
        await _local.markAsSynced(row['id'] as String);
      } catch (_) {
        continue;
      }
    }
  }
}

          
================================================
📄 ARCHIVO: lib\data\repositories\auth_repository_impl.dart
================================================

import 'package:control_electoral/core/errors/exceptions.dart';
import 'package:control_electoral/core/errors/failures.dart';
import 'package:control_electoral/data/datasources/auth_datasource.dart';
import 'package:control_electoral/domain/entities/user_profile.dart';
import 'package:control_electoral/domain/repositories/auth_repository.dart';

// El repositorio es el traductor entre datasource (Appwrite) y dominio.
// Convierte excepciones en Failures y tipos de Appwrite en entidades.
class AuthRepositoryImpl implements AuthRepository {
  final AuthDatasource _datasource;
  AuthRepositoryImpl(this._datasource);

  @override
  Future<UserProfile> login(String cedula, String password) async {
    try {
      return await _datasource.login(cedula, password);
    } on AppwriteAuthException catch (e) {
      throw AuthFailure(e.message);
    } on AppwriteServerException catch (e) {
      throw ServerFailure(e.message);
    } catch (e) {
      throw UnexpectedFailure(e.toString());
    }
  }

  @override
  Future<void> logout() async {
    try {
      await _datasource.logout();
    } on AppwriteServerException catch (e) {
      throw ServerFailure(e.message);
    }
  }

  @override
  Future<UserProfile?> getCurrentUser() async {
    try {
      return await _datasource.getCurrentUser();
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> changePassword(String newPassword, {String? oldPassword}) async {
    try {
      await _datasource.changePassword(
        newPassword,
        oldPassword: oldPassword,
      );
    } on AppwriteServerException catch (e) {
      throw ServerFailure(e.message);
    }
  }

  @override
  Future<void> sendPasswordRecovery(String email) async {
    try {
      await _datasource.sendPasswordRecovery(email);
    } on AppwriteServerException catch (e) {
      throw ServerFailure(e.message);
    }
  }

  @override
  Future<void> updateMustChangePassword(String userId, bool value) async {
    try {
      await _datasource.updateMustChangePassword(userId, value);
    } on AppwriteServerException catch (e) {
      throw ServerFailure(e.message);
    }
  }
}


          
================================================
📄 ARCHIVO: lib\data\repositories\mesas_repository_impl.dart
================================================

import 'package:control_electoral/core/errors/exceptions.dart';
import 'package:control_electoral/core/errors/failures.dart';
import 'package:control_electoral/data/datasources/appwrite_mesas_datasource.dart';
import 'package:control_electoral/domain/entities/mesa.dart';
import 'package:control_electoral/domain/entities/user_profile.dart';
import 'package:control_electoral/domain/repositories/mesas_repository.dart';

class MesasRepositoryImpl implements MesasRepository {
  final AppwriteMesasDatasource _datasource;
  MesasRepositoryImpl(this._datasource);

  @override
  Future<List<Mesa>> getMesasByRecinto(String recintoId) async {
    try { return await _datasource.getMesasByRecinto(recintoId); }
    on AppwriteServerException catch (e) { throw ServerFailure(e.message); }
  }

  @override
  Future<List<Mesa>> getMesasByVeedor(String veedorId) async {
    try { return await _datasource.getMesasByVeedor(veedorId); }
    on AppwriteServerException catch (e) { throw ServerFailure(e.message); }
  }

  @override
  Future<Mesa> getMesaById(String id) async {
    try { return await _datasource.getMesaById(id); }
    on AppwriteServerException catch (e) { throw ServerFailure(e.message); }
  }

  @override
  Future<void> asignarVeedor(String mesaId, String veedorId) async {
    try {
      final veedores = await _datasource.getVeedoresByRecinto('');
      final veedor = veedores.firstWhere((v) => v.id == veedorId,
          orElse: () => throw AppwriteServerException('Veedor no encontrado'));
      await _datasource.asignarVeedor(mesaId, veedorId, veedor.nombreCompleto);
    } on AppwriteServerException catch (e) { throw ServerFailure(e.message); }
  }

  @override
  Future<void> reasignarVeedor(String mesaId, String nuevoVeedorId) =>
      asignarVeedor(mesaId, nuevoVeedorId);

  @override
  Future<void> actualizarEstado(String mesaId, EstadoMesa estado) async {
    try { await _datasource.actualizarEstado(mesaId, estado); }
    on AppwriteServerException catch (e) { throw ServerFailure(e.message); }
  }

  @override
  Future<List<UserProfile>> getVeedoresByRecinto(String recintoId) async {
    try { return await _datasource.getVeedoresByRecinto(recintoId); }
    on AppwriteServerException catch (e) { throw ServerFailure(e.message); }
  }
}

          
================================================
📄 ARCHIVO: lib\data\repositories\organizaciones_repository_impl.dart
================================================

import 'package:control_electoral/core/errors/exceptions.dart';
import 'package:control_electoral/core/errors/failures.dart';
import 'package:control_electoral/data/datasources/organizaciones_datasource.dart';
import 'package:control_electoral/domain/entities/organizacion_politica.dart';
import 'package:control_electoral/domain/repositories/organizaciones_repository.dart';

class OrganizacionesRepositoryImpl implements OrganizacionesRepository {
  final OrganizacionesDatasource _datasource;
  OrganizacionesRepositoryImpl(this._datasource);

  @override
  Future<List<OrganizacionPolitica>> getOrganizaciones() async {
    try {
      return await _datasource.getOrganizaciones();
    } on AppwriteServerException catch (e) {
      throw ServerFailure(e.message);
    }
  }
}

          
================================================
📄 ARCHIVO: lib\data\repositories\recintos_repository_impl.dart
================================================

import 'package:control_electoral/core/errors/exceptions.dart';
import 'package:control_electoral/core/errors/failures.dart';
import 'package:control_electoral/data/datasources/appwrite_recintos_datasource.dart';
import 'package:control_electoral/data/models/recinto_model.dart';
import 'package:control_electoral/domain/entities/recinto.dart';
import 'package:control_electoral/domain/entities/user_profile.dart';
import 'package:control_electoral/domain/repositories/recintos_repository.dart';

class RecintosRepositoryImpl implements RecintosRepository {
  final AppwriteRecintosDatasource _datasource;
  RecintosRepositoryImpl(this._datasource);

  @override
  Future<List<Recinto>> getAllRecintos() async {
    try { return await _datasource.getAllRecintos(); }
    on AppwriteServerException catch (e) { throw ServerFailure(e.message); }
  }

  @override
  Future<Recinto> getRecintoById(String id) async {
    try { return await _datasource.getRecintoById(id); }
    on AppwriteServerException catch (e) { throw ServerFailure(e.message); }
  }

  @override
  Future<Recinto> getRecintoByCordinador(String coordinadorId) async {
    try { return await _datasource.getRecintoByCoordinador(coordinadorId); }
    on AppwriteServerException catch (e) { throw ServerFailure(e.message); }
  }

  @override
  Future<Recinto> createRecinto(Recinto recinto) async {
    try {
      final model = RecintoModel(
        id: '', canton: recinto.canton, parroquia: recinto.parroquia,
        nombre: recinto.nombre, coordinadorId: recinto.coordinadorId,
        coordinadorNombre: recinto.coordinadorNombre,
        totalMesas: recinto.totalMesas, mesasCompletas: recinto.mesasCompletas,
        activo: recinto.activo,
      );
      return await _datasource.createRecinto(model.toDocument());
    } on AppwriteServerException catch (e) { throw ServerFailure(e.message); }
  }

  @override
  Future<Recinto> updateRecinto(Recinto recinto) async {
    try {
      final model = RecintoModel(
        id: recinto.id, canton: recinto.canton, parroquia: recinto.parroquia,
        nombre: recinto.nombre, coordinadorId: recinto.coordinadorId,
        coordinadorNombre: recinto.coordinadorNombre,
        totalMesas: recinto.totalMesas, mesasCompletas: recinto.mesasCompletas,
        activo: recinto.activo,
      );
      return await _datasource.updateRecinto(recinto.id, model.toDocument());
    } on AppwriteServerException catch (e) { throw ServerFailure(e.message); }
  }

  @override
  Future<void> asignarCoordinador(String recintoId, String coordinadorId) async {
    try {
      final coords = await _datasource.getCoordinadoresDisponibles();
      final coord = coords.firstWhere((c) => c.id == coordinadorId,
          orElse: () => throw AppwriteServerException('Coordinador no encontrado'));
      await _datasource.asignarCoordinador(recintoId, coordinadorId, coord.nombreCompleto);
    } on AppwriteServerException catch (e) { throw ServerFailure(e.message); }
  }

  @override
  Future<List<UserProfile>> getCoordinadoresDisponibles() async {
    try { return await _datasource.getCoordinadoresDisponibles(); }
    on AppwriteServerException catch (e) { throw ServerFailure(e.message); }
  }
}

          
================================================
📄 ARCHIVO: lib\data\repositories\users_repository_impl.dart
================================================

import 'package:appwrite/appwrite.dart';
import 'package:control_electoral/core/constants/app_constants.dart';
import 'package:control_electoral/core/constants/roles.dart';
import 'package:control_electoral/core/errors/exceptions.dart';
import 'package:control_electoral/core/errors/failures.dart';
import 'package:control_electoral/data/datasources/appwrite_client.dart';
import 'package:control_electoral/data/models/user_profile_model.dart';
import 'package:control_electoral/domain/entities/user_profile.dart';
import 'package:control_electoral/domain/repositories/users_repository.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class UsersRepositoryImpl implements UsersRepository {
  final Databases _databases;

  UsersRepositoryImpl() : _databases = AppwriteClientProvider.databases;

  @override
  Future<({
        UserProfile user,
        bool correoEnviado,
        String? errorCorreo,
      })> createUser({
    required String cedula,
    required String nombres,
    required String apellidos,
    required String telefono,
    required String email,
    required UserRole rol,
    required String createdBy,
  }) async {
    String? newUserId;
    bool profileCreated = false;
    bool lookupCreated = false;

    try {
      // La cuenta de Appwrite usa el correo REAL (no uno sintético) para
      // que la verificación nativa de Appwrite le llegue al usuario.
      final response = await http.post(
        Uri.parse('${AppConstants.appwriteEndpoint}/users'),
        headers: {
          'Content-Type': 'application/json',
          'X-Appwrite-Project': AppConstants.appwriteProjectId,
          'X-Appwrite-Key': AppConstants.appwriteApiKey,
        },
        body: jsonEncode({
          'userId': 'unique()',
          'email': email,
          'password': AppConstants.defaultPassword,
          'name': '$nombres $apellidos',
        }),
      );

      if (response.statusCode != 201) {
        final body = jsonDecode(response.body);
        if (response.statusCode == 409) {
          throw const ServerFailure(
              'Ya existe un usuario con ese correo o cédula');
        }
        if (response.statusCode == 429) {
          throw const ServerFailure(
              'Se alcanzó el límite de creaciones de usuario. Espera unos minutos e inténtalo de nuevo.');
        }
        throw AppwriteServerException(body['message'] ??
            'Error al crear usuario (${response.statusCode})');
      }

      final userData = jsonDecode(response.body);
      newUserId = userData['\$id'] as String;

      // 1) Disparar el correo de confirmación. Es obligatorio: si falla,
      // se revierte el usuario para no dejar cuentas no confirmables.
      await _enviarCorreoVerificacion(newUserId);

      // 2) Perfil completo (protegido por reglas de acceso de Appwrite)
      final doc = await _databases.createDocument(
        databaseId: AppConstants.databaseId,
        collectionId: AppConstants.colUsersProfiles,
        documentId: newUserId,
        data: {
          'cedula': cedula,
          'nombres': nombres,
          'apellidos': apellidos,
          'telefono': telefono,
          'email': email,
          'rol': rol.toAppwriteLabel(),
          'must_change_password': true,
          'created_by': createdBy,
        },
      );
      profileCreated = true;

      // 3) Documento público mínimo cédula -> email, para poder loguear
      //    por cédula (solo lectura para invitados en consola de Appwrite)
      await _databases.createDocument(
        databaseId: AppConstants.databaseId,
        collectionId: AppConstants.colLoginLookup,
        documentId: newUserId,
        data: {'cedula': cedula, 'email': email},
      );
      lookupCreated = true;

      return (
        user: UserProfileModel.fromDocument(doc.data),
        correoEnviado: true,
        errorCorreo: null,
      );
    } on ServerFailure {
      if (newUserId != null) {
        await _rollbackUserCreation(
          newUserId,
          deleteProfile: profileCreated,
          deleteLookup: lookupCreated,
        );
      }
      rethrow;
    } on AppwriteServerException {
      if (newUserId != null) {
        await _rollbackUserCreation(
          newUserId,
          deleteProfile: profileCreated,
          deleteLookup: lookupCreated,
        );
      }
      rethrow;
    } catch (e) {
      if (newUserId != null) {
        await _rollbackUserCreation(
          newUserId,
          deleteProfile: profileCreated,
          deleteLookup: lookupCreated,
        );
      }
      throw AppwriteServerException('Error al crear usuario: $e');
    }
  }

  /// Envía el correo de verificación nativo de Appwrite.
  ///
  /// IMPORTANTE: en vez de loguear con la contraseña inicial (endpoint de
  /// CLIENTE, sujeto al límite de 10 peticiones de autenticación por hora
  /// de Appwrite Cloud en el plan Free), se crea la sesión directamente
  /// vía la API de SERVIDOR de Users:
  ///
  ///   POST /users/{userId}/sessions   (autenticado con X-Appwrite-Key)
  ///
  /// Los endpoints de servidor con API Key NO están sujetos al rate limit
  /// de clientes, así que este flujo funciona sin importar cuántos
  /// usuarios crees seguidos. Esa sesión se usa solo para disparar
  /// createVerification() y luego se borra inmediatamente.
  ///
  /// NOTA CRÍTICA: la llamada a account/verification se hace con HTTP
  /// crudo, NO con el SDK Client() de Appwrite. El SDK Flutter comparte
  /// un CookieJar persistente entre instancias de Client. Si en el
  /// dispositivo hay una sesión activa (ej. el Coordinador Provincial
  /// logueado en la app), un Client() nuevo con setSession() puede
  /// terminar arrastrando esa cookie real en vez de usar solo la sesión
  /// pasada por header, verificando la cuenta equivocada.
  ///
  /// Lanza AppwriteServerException si falla, porque la confirmación de cuenta
  /// es obligatoria para coordinadores y veedores.
  Future<void> _enviarCorreoVerificacion(
    String userId,
  ) async {
    final verificationUrl = AppConstants.accountVerificationUrl;
    if (!_isValidHttpUrl(verificationUrl)) {
      throw AppwriteServerException(
        'Configura APPWRITE_ACCOUNT_VERIFICATION_URL con una URL https válida '
        'y registra ese dominio como plataforma Web en Appwrite.',
      );
    }

    String? sessionId;
    try {
      // 1) Crear sesión del lado del servidor (exenta de rate limit)
      final sessionResponse = await http.post(
        Uri.parse('${AppConstants.appwriteEndpoint}/users/$userId/sessions'),
        headers: {
          'Content-Type': 'application/json',
          'X-Appwrite-Project': AppConstants.appwriteProjectId,
          'X-Appwrite-Key': AppConstants.appwriteApiKey,
        },
      );

      if (sessionResponse.statusCode != 201) {
        final body = jsonDecode(sessionResponse.body);
        throw AppwriteServerException(
          body['message']?.toString() ??
              'Error al crear sesión (${sessionResponse.statusCode})',
        );
      }

      final sessionData = jsonDecode(sessionResponse.body);
      final sessionSecret = sessionData['secret'] as String;
      sessionId = sessionData['\$id'] as String;

      // 2) Usar esa sesión para pedir la verificación (scope: account),
      // con HTTP crudo para no tocar el CookieJar compartido del SDK.
      final verificationResponse = await http.post(
        Uri.parse('${AppConstants.appwriteEndpoint}/account/verification'),
        headers: {
          'Content-Type': 'application/json',
          'X-Appwrite-Project': AppConstants.appwriteProjectId,
          'X-Appwrite-Session': sessionSecret,
        },
        body: jsonEncode({'url': verificationUrl}),
      );

      if (verificationResponse.statusCode != 201) {
        final body = jsonDecode(verificationResponse.body);
        final type = body['type'] as String?;
        if (type == 'user_email_already_verified') {
          // No es un error real: el usuario ya puede iniciar sesión.
          return;
        }
        if (verificationResponse.statusCode == 429) {
          throw AppwriteServerException(
            'Límite de envío de correos alcanzado. Intenta nuevamente en unos minutos.',
            429,
          );
        }
        if (type == 'general_argument_invalid' ||
            (body['message']?.toString().contains('domain') ?? false)) {
          throw AppwriteServerException(
            'El dominio de la URL de verificación no está permitido en Appwrite. '
            'Regístralo en Appwrite Console → Overview → Integrations → Add platform.',
            verificationResponse.statusCode,
          );
        }
        throw AppwriteServerException(
          body['message']?.toString() ??
              'Error al enviar verificación (${verificationResponse.statusCode})',
          verificationResponse.statusCode,
        );
      }
    } catch (e) {
      if (e is AppwriteServerException) rethrow;
      throw AppwriteServerException(
          'No se pudo enviar el correo de confirmación: $e');
    } finally {
      if (sessionId != null) {
        await _deleteUserSessionSilently(userId, sessionId);
      }
    }
  }

  bool _isValidHttpUrl(String value) {
    final uri = Uri.tryParse(value);
    return uri != null &&
        uri.hasScheme &&
        (uri.scheme == 'https' || uri.scheme == 'http') &&
        uri.host.isNotEmpty &&
        !uri.host.contains('tu-app.com');
  }

  Future<void> _rollbackUserCreation(
    String userId, {
    required bool deleteProfile,
    required bool deleteLookup,
  }) async {
    if (deleteLookup) {
      await _deleteDocumentSilently(AppConstants.colLoginLookup, userId);
    }
    if (deleteProfile) {
      await _deleteDocumentSilently(AppConstants.colUsersProfiles, userId);
    }
    await _deleteUserSilently(userId);
  }

  Future<void> _deleteDocumentSilently(
      String collectionId, String documentId) async {
    try {
      await _databases.deleteDocument(
        databaseId: AppConstants.databaseId,
        collectionId: collectionId,
        documentId: documentId,
      );
    } catch (_) {}
  }

  Future<void> _deleteUserSilently(String userId) async {
    try {
      await http.delete(
        Uri.parse('${AppConstants.appwriteEndpoint}/users/$userId'),
        headers: {
          'X-Appwrite-Project': AppConstants.appwriteProjectId,
          'X-Appwrite-Key': AppConstants.appwriteApiKey,
        },
      );
    } catch (_) {}
  }

  Future<void> _deleteUserSessionSilently(
      String userId, String sessionId) async {
    try {
      await http.delete(
        Uri.parse(
          '${AppConstants.appwriteEndpoint}/users/$userId/sessions/$sessionId',
        ),
        headers: {
          'X-Appwrite-Project': AppConstants.appwriteProjectId,
          'X-Appwrite-Key': AppConstants.appwriteApiKey,
        },
      );
    } catch (_) {}
  }

  @override
  Future<List<UserProfile>> getUsersByRol(UserRole rol) async {
    try {
      final result = await _databases.listDocuments(
        databaseId: AppConstants.databaseId,
        collectionId: AppConstants.colUsersProfiles,
        queries: [Query.equal('rol', rol.toAppwriteLabel()), Query.limit(100)],
      );
      return result.documents
          .map((d) => UserProfileModel.fromDocument(d.data))
          .toList();
    } on AppwriteException catch (e) {
      throw AppwriteServerException(e.message ?? 'Error al obtener usuarios');
    }
  }

  @override
  Future<UserProfile> getUserById(String id) async {
    try {
      final doc = await _databases.getDocument(
        databaseId: AppConstants.databaseId,
        collectionId: AppConstants.colUsersProfiles,
        documentId: id,
      );
      return UserProfileModel.fromDocument(doc.data);
    } on AppwriteException catch (e) {
      throw AppwriteServerException(e.message ?? 'Error al obtener usuario');
    }
  }
}

          
================================================
📄 ARCHIVO: lib\domain\entities\acta.dart
================================================

enum TipoActa { alcalde, prefecto }
enum EstadoActa { borrador, registrada, corregida }

class VotoOrganizacion {
  final String organizacionId;
  final String nombreOrganizacion;
  final int votos;

  const VotoOrganizacion({
    required this.organizacionId,
    required this.nombreOrganizacion,
    required this.votos,
  });
}

class Acta {
  final String id;
  final String mesaId;
  final TipoActa tipo;
  final int totalSufragantes;
  final int votosNulos;
  final int votosBlancos;
  final List<VotoOrganizacion> votosDetalle;
  final String? fotoFileId;
  final double? latitud;
  final double? longitud;
  final String registradaPor;
  final EstadoActa estado;
  final bool syncPendiente;
  final DateTime? registradaEn;

  const Acta({
    required this.id,
    required this.mesaId,
    required this.tipo,
    required this.totalSufragantes,
    required this.votosNulos,
    required this.votosBlancos,
    required this.votosDetalle,
    this.fotoFileId,
    this.latitud,
    this.longitud,
    required this.registradaPor,
    required this.estado,
    required this.syncPendiente,
    this.registradaEn,
  });

  int get totalVotosCandidatos =>
      votosDetalle.fold(0, (sum, v) => sum + v.votos);

  int get totalVotosRegistrados =>
      totalVotosCandidatos + votosNulos + votosBlancos;

  // Regla de negocio central: suma no puede superar total de sufragantes
  bool get validacionMatematica =>
      totalVotosRegistrados <= totalSufragantes;

  bool get tieneUbicacion => latitud != null && longitud != null;
  bool get tieneFoto => fotoFileId != null && fotoFileId!.isNotEmpty;
}

          
================================================
📄 ARCHIVO: lib\domain\entities\mesa.dart
================================================

enum EstadoMesa { pendiente, parcial, completa }

class Mesa {
  final String id;
  final String recintoId;
  final String numeroJrv;
  final String? veedorId;
  final String? veedorNombre;
  final EstadoMesa estado;

  const Mesa({
    required this.id,
    required this.recintoId,
    required this.numeroJrv,
    this.veedorId,
    this.veedorNombre,
    required this.estado,
  });

  bool get tieneVeedor => veedorId != null;
  bool get estaCompleta => estado == EstadoMesa.completa;
}

          
================================================
📄 ARCHIVO: lib\domain\entities\organizacion_politica.dart
================================================

class OrganizacionPolitica {
  final String id;
  final String nombre;
  final int numeroLista;
  final String candidatoAlcalde;
  final String candidatoPrefecto;

  const OrganizacionPolitica({
    required this.id,
    required this.nombre,
    required this.numeroLista,
    required this.candidatoAlcalde,
    required this.candidatoPrefecto,
  });
}

          
================================================
📄 ARCHIVO: lib\domain\entities\recinto.dart
================================================

class Recinto {
  final String id;
  final String canton;
  final String parroquia;
  final String nombre;
  final String? coordinadorId;
  final String? coordinadorNombre;
  final int totalMesas;
  final int mesasCompletas;
  final bool activo;

  const Recinto({
    required this.id,
    required this.canton,
    required this.parroquia,
    required this.nombre,
    this.coordinadorId,
    this.coordinadorNombre,
    required this.totalMesas,
    required this.mesasCompletas,
    required this.activo,
  });

  bool get tieneCoordinador => coordinadorId != null;
  double get porcentajeAvance =>
      totalMesas == 0 ? 0.0 : mesasCompletas / totalMesas;
}

          
================================================
📄 ARCHIVO: lib\domain\entities\user_profile.dart
================================================

import 'package:control_electoral/core/constants/app_constants.dart';
import 'package:control_electoral/core/constants/roles.dart';

class UserProfile {
  final String id;
  final String cedula;
  final String nombres;
  final String apellidos;
  final String telefono;
  final String email;
  final UserRole rol;
  final bool mustChangePassword;
  final String? recintoId;
  final String createdBy;
  final DateTime createdAt;

  const UserProfile({
    required this.id,
    required this.cedula,
    required this.nombres,
    required this.apellidos,
    required this.telefono,
    required this.email,
    required this.rol,
    required this.mustChangePassword,
    this.recintoId,
    required this.createdBy,
    required this.createdAt,
  });

  String get nombreCompleto => '$nombres $apellidos';
  String get loginEmail => '$cedula${AppConstants.emailSuffix}';

  static String emailFromCedula(String cedula) =>
      '$cedula${AppConstants.emailSuffix}';

  UserProfile copyWith({bool? mustChangePassword, String? recintoId}) {
    return UserProfile(
      id: id,
      cedula: cedula,
      nombres: nombres,
      apellidos: apellidos,
      telefono: telefono,
      email: email,
      rol: rol,
      mustChangePassword: mustChangePassword ?? this.mustChangePassword,
      recintoId: recintoId ?? this.recintoId,
      createdBy: createdBy,
      createdAt: createdAt,
    );
  }
}


          
================================================
📄 ARCHIVO: lib\domain\repositories\actas_repository.dart
================================================

import 'dart:io';
import 'package:control_electoral/domain/entities/acta.dart';

abstract class ActasRepository {
  Future<List<Acta>> getActasByMesa(String mesaId);
  Future<List<Acta>> getActasByRecinto(String recintoId);
  Future<Acta?> getActaByMesaTipo(String mesaId, TipoActa tipo);
  Future<Acta> createActa(Acta acta, File fotoFile);
  Future<Acta> updateActa(Acta acta, {File? nuevaFoto});
  Future<void> syncActasPendientes();
}

          
================================================
📄 ARCHIVO: lib\domain\repositories\auth_repository.dart
================================================

import 'package:control_electoral/domain/entities/user_profile.dart';

// Contrato abstracto. El dominio define QUÉ necesita,
// la capa de datos decide CÓMO lo implementa (Appwrite, mock, etc.).
abstract class AuthRepository {
  Future<UserProfile> login(String cedula, String password);
  Future<void> logout();
  Future<UserProfile?> getCurrentUser();
  Future<void> changePassword(String newPassword, {String? oldPassword});
  Future<void> sendPasswordRecovery(String email);
  Future<void> updateMustChangePassword(String userId, bool value);
}


          
================================================
📄 ARCHIVO: lib\domain\repositories\mesas_repository.dart
================================================

import 'package:control_electoral/domain/entities/mesa.dart';
import 'package:control_electoral/domain/entities/user_profile.dart';

abstract class MesasRepository {
  Future<List<Mesa>> getMesasByRecinto(String recintoId);
  Future<List<Mesa>> getMesasByVeedor(String veedorId);
  Future<Mesa> getMesaById(String id);
  Future<void> asignarVeedor(String mesaId, String veedorId);
  Future<void> reasignarVeedor(String mesaId, String nuevoVeedorId);
  Future<void> actualizarEstado(String mesaId, EstadoMesa estado);
  Future<List<UserProfile>> getVeedoresByRecinto(String recintoId);
}

          
================================================
📄 ARCHIVO: lib\domain\repositories\organizaciones_repository.dart
================================================

import 'package:control_electoral/domain/entities/organizacion_politica.dart';

abstract class OrganizacionesRepository {
  Future<List<OrganizacionPolitica>> getOrganizaciones();
}

          
================================================
📄 ARCHIVO: lib\domain\repositories\recintos_repository.dart
================================================

import 'package:control_electoral/domain/entities/recinto.dart';
import 'package:control_electoral/domain/entities/user_profile.dart';

abstract class RecintosRepository {
  Future<List<Recinto>> getAllRecintos();
  Future<Recinto> getRecintoById(String id);
  Future<Recinto> getRecintoByCordinador(String coordinadorId);
  Future<Recinto> createRecinto(Recinto recinto);
  Future<Recinto> updateRecinto(Recinto recinto);
  Future<void> asignarCoordinador(String recintoId, String coordinadorId);
  Future<List<UserProfile>> getCoordinadoresDisponibles();
}

          
================================================
📄 ARCHIVO: lib\domain\repositories\users_repository.dart
================================================

import 'package:control_electoral/core/constants/roles.dart';
import 'package:control_electoral/domain/entities/user_profile.dart';

abstract class UsersRepository {
  /// Devuelve el perfil creado, si el correo de verificación se envió con
  /// éxito, y el mensaje de error real (si falló) para poder mostrarlo
  /// en la UI y diagnosticar el problema sin depender de logs de consola.
  Future<
      ({
        UserProfile user,
        bool correoEnviado,
        String? errorCorreo,
      })> createUser({
    required String cedula,
    required String nombres,
    required String apellidos,
    required String telefono,
    required String email,
    required UserRole rol,
    required String createdBy,
  });
  Future<List<UserProfile>> getUsersByRol(UserRole rol);
  Future<UserProfile> getUserById(String id);
}


          
================================================
📄 ARCHIVO: lib\domain\usecases\change_password_usecase.dart
================================================

import 'package:control_electoral/core/errors/failures.dart';
import 'package:control_electoral/core/constants/app_constants.dart';
import 'package:control_electoral/domain/repositories/auth_repository.dart';

class ChangePasswordUseCase {
  final AuthRepository _repository;
  ChangePasswordUseCase(this._repository);

  Future<({bool success, Failure? failure})> call({
    required String userId,
    required String oldPassword,
    required String newPassword,
    required String confirmPassword,
  }) async {
    // Validaciones en el dominio, sin tocar la UI
    if (oldPassword.trim().isEmpty) {
      return (
        success: false,
        failure: const ValidationFailure('Ingresa tu contraseña actual'),
      );
    }
    if (newPassword.length < 8) {
      return (
        success: false,
        failure: const ValidationFailure(
          'La contraseña debe tener al menos 8 caracteres',
        ),
      );
    }
    if (newPassword != confirmPassword) {
      return (
        success: false,
        failure: const ValidationFailure('Las contraseñas no coinciden'),
      );
    }
    if (newPassword == AppConstants.defaultPassword) {
      return (
        success: false,
        failure: const ValidationFailure(
          'La nueva contraseña no puede ser la contraseña inicial',
        ),
      );
    }

    try {
      await _repository.changePassword(
        newPassword,
        oldPassword: oldPassword,
      );
      await _repository.updateMustChangePassword(userId, false);
      return (success: true, failure: null);
    } on Failure catch (f) {
      return (success: false, failure: f);
    } catch (e) {
      return (
        success: false,
        failure: ServerFailure(e.toString()),
      );
    }
  }
}


          
================================================
📄 ARCHIVO: lib\domain\usecases\crear_usuario_usecase.dart
================================================

import 'package:control_electoral/core/constants/roles.dart';
import 'package:control_electoral/core/errors/failures.dart';
import 'package:control_electoral/core/utils/validators.dart';
import 'package:control_electoral/domain/entities/user_profile.dart';
import 'package:control_electoral/domain/repositories/users_repository.dart';

class CrearUsuarioUseCase {
  final UsersRepository _repository;
  CrearUsuarioUseCase(this._repository);

  Future<
      ({
        UserProfile? user,
        bool correoEnviado,
        String? errorCorreo,
        Failure? failure,
      })> call({
    required String cedula,
    required String nombres,
    required String apellidos,
    required String telefono,
    required String email,
    required UserRole rol,
    required String createdBy,
  }) async {
    if (!Validators.validarCedula(cedula)) {
      return (
        user: null,
        correoEnviado: false,
        errorCorreo: null,
        failure: const ValidationFailure('Cédula inválida'),
      );
    }
    if (nombres.trim().isEmpty || apellidos.trim().isEmpty) {
      return (
        user: null,
        correoEnviado: false,
        errorCorreo: null,
        failure:
            const ValidationFailure('Nombres y apellidos son obligatorios'),
      );
    }
    if (!Validators.validarEmail(email)) {
      return (
        user: null,
        correoEnviado: false,
        errorCorreo: null,
        failure: const ValidationFailure('Correo electrónico inválido'),
      );
    }

    try {
      final result = await _repository.createUser(
        cedula: cedula.trim(),
        nombres: nombres.trim(),
        apellidos: apellidos.trim(),
        telefono: telefono.trim(),
        email: email.trim(),
        rol: rol,
        createdBy: createdBy,
      );
      return (
        user: result.user,
        correoEnviado: result.correoEnviado,
        errorCorreo: result.errorCorreo,
        failure: null,
      );
    } catch (e) {
      return (
        user: null,
        correoEnviado: false,
        errorCorreo: null,
        failure: ServerFailure(e.toString()),
      );
    }
  }
}


          
================================================
📄 ARCHIVO: lib\domain\usecases\login_usecase.dart
================================================

import 'package:control_electoral/core/errors/failures.dart';
import 'package:control_electoral/core/utils/validators.dart';
import 'package:control_electoral/domain/entities/user_profile.dart';
import 'package:control_electoral/domain/repositories/auth_repository.dart';

// Resultado tipado del login — evita excepciones sueltas
sealed class LoginResult {
  const LoginResult();
}

class LoginSuccess extends LoginResult {
  final UserProfile user;
  const LoginSuccess(this.user);
}

class LoginMustChangePassword extends LoginResult {
  final UserProfile user;
  const LoginMustChangePassword(this.user);
}

class LoginError extends LoginResult {
  final Failure failure;
  const LoginError(this.failure);
}

class LoginUseCase {
  final AuthRepository _repository;
  LoginUseCase(this._repository);

  Future<LoginResult> call(String cedula, String password) async {
    if (cedula.trim().isEmpty || password.trim().isEmpty) {
      return const LoginError(
        ValidationFailure('Cédula y contraseña son obligatorias'),
      );
    }
    if (!Validators.validarCedula(cedula)) {
      return const LoginError(ValidationFailure('Cédula inválida'));
    }

    try {
      final user = await _repository.login(cedula.trim(), password);

      // Si mustChangePassword es true, redirigimos a cambio obligatorio
      if (user.mustChangePassword) {
        return LoginMustChangePassword(user);
      }

      return LoginSuccess(user);
    } on AuthFailure catch (f) {
      return LoginError(f);
    } on Failure catch (f) {
      return LoginError(f);
    } catch (e) {
      return LoginError(ServerFailure(e.toString()));
    }
  }
}


          
================================================
📄 ARCHIVO: lib\domain\usecases\registrar_acta_usecase.dart
================================================

import 'dart:io';
import 'package:control_electoral/core/errors/failures.dart';
import 'package:control_electoral/data/datasources/local_db_datasource.dart';
import 'package:control_electoral/domain/entities/acta.dart';
import 'package:control_electoral/domain/repositories/actas_repository.dart';

class RegistrarActaUseCase {
  final ActasRepository _repository;
  final LocalDbDatasource _localDb;

  RegistrarActaUseCase(this._repository, this._localDb);

  Future<({Acta? acta, Failure? failure})> call({
    required String mesaId,
    required TipoActa tipo,
    required int totalSufragantes,
    required int votosNulos,
    required int votosBlancos,
    required List<VotoOrganizacion> votosDetalle,
    required File fotoFile,
    required double latitud,
    required double longitud,
    required String registradaPor,
  }) async {
    // ── Validación matemática (regla de negocio del dominio) ──────────────
    final totalCandidatos =
        votosDetalle.fold(0, (sum, v) => sum + v.votos);
    final totalRegistrado = totalCandidatos + votosNulos + votosBlancos;

    if (totalRegistrado > totalSufragantes) {
      return (
        acta: null,
        failure: ValidationFailure(
          'La suma de votos ($totalRegistrado) supera el total de '
          'sufragantes ($totalSufragantes). Verifica los datos.',
        ),
      );
    }

    if (totalSufragantes <= 0) {
      return (
        acta: null,
        failure: const ValidationFailure(
          'El total de sufragantes debe ser mayor a cero',
        ),
      );
    }

    // Todos los votos de candidatos deben ser >= 0
    for (final voto in votosDetalle) {
      if (voto.votos < 0) {
        return (
          acta: null,
          failure: ValidationFailure(
            'Los votos de ${voto.nombreOrganizacion} no pueden ser negativos',
          ),
        );
      }
    }

    final acta = Acta(
      id: '',            // Appwrite asigna el ID real
      mesaId: mesaId,
      tipo: tipo,
      totalSufragantes: totalSufragantes,
      votosNulos: votosNulos,
      votosBlancos: votosBlancos,
      votosDetalle: votosDetalle,
      latitud: latitud,
      longitud: longitud,
      registradaPor: registradaPor,
      estado: EstadoActa.registrada,
      syncPendiente: false,
      registradaEn: DateTime.now(),
    );

    try {
      final actaCreada = await _repository.createActa(acta, fotoFile);
      return (acta: actaCreada, failure: null);
    } catch (e) {
      // Sin conexión (o falla el backend): persistir en SQLite local con
      // sync_pending = 1. Este es el paso que antes faltaba: antes solo se
      // construía un objeto Acta en memoria y se perdía al cerrar la app.
      final offlineId = 'offline_${DateTime.now().millisecondsSinceEpoch}';

      try {
        await _localDb.saveActa(
          id: offlineId,
          mesaId: mesaId,
          tipo: tipo,
          totalSufragantes: totalSufragantes,
          votosNulos: votosNulos,
          votosBlancos: votosBlancos,
          votosDetalle: votosDetalle,
          fotoPath: fotoFile.path,
          latitud: latitud,
          longitud: longitud,
          registradaPor: registradaPor,
        );
      } catch (localError) {
        // Si ni siquiera se pudo guardar localmente (SQLite corrupto,
        // disco lleno, etc.), sí es un fallo real que hay que reportar.
        return (
          acta: null,
          failure: ServerFailure(
            'No se pudo registrar el acta en línea ni guardarla '
            'localmente: $localError',
          ),
        );
      }

      final actaOffline = Acta(
        id: offlineId,
        mesaId: mesaId,
        tipo: tipo,
        totalSufragantes: totalSufragantes,
        votosNulos: votosNulos,
        votosBlancos: votosBlancos,
        votosDetalle: votosDetalle,
        latitud: latitud,
        longitud: longitud,
        registradaPor: registradaPor,
        estado: EstadoActa.borrador,
        syncPendiente: true,
        registradaEn: DateTime.now(),
      );
      return (acta: actaOffline, failure: null);
    }
  }
}

          
================================================
📄 ARCHIVO: lib\domain\usecases\sync_offline_usecase.dart
================================================

import 'package:control_electoral/core/errors/failures.dart';
import 'package:control_electoral/domain/repositories/actas_repository.dart';

class SyncOfflineUseCase {
  final ActasRepository _repository;
  SyncOfflineUseCase(this._repository);

  Future<({int synced, Failure? failure})> call() async {
    try {
      await _repository.syncActasPendientes();
      return (synced: 1, failure: null);
    } catch (e) {
      return (synced: 0, failure: ServerFailure('Error al sincronizar: $e'));
    }
  }
}

          
================================================
📄 ARCHIVO: lib\domain\usecases\validar_nitidez_usecase.dart
================================================

import 'dart:async';
import 'dart:isolate';
import 'dart:typed_data';
import 'package:control_electoral/core/constants/app_constants.dart';
import 'package:control_electoral/core/errors/failures.dart';
import 'package:control_electoral/core/utils/image_sharpness.dart';

// Parámetros para pasar al Isolate (no se pueden pasar objetos complejos)
class _SharpnessParams {
  final Uint8List imageBytes;
  final SendPort sendPort;
  final double threshold;
  const _SharpnessParams(this.imageBytes, this.sendPort, this.threshold);
}

// Función que corre en el Isolate separado. NO usa AppConstants ni dotenv
// porque no están inicializados en el Isolate — el threshold se pasa como parámetro.
void _analizarNitidez(_SharpnessParams params) {
  try {
    final metrics = ImageSharpnessValidator.analyze(
      params.imageBytes,
      threshold: params.threshold,
    );
    params.sendPort.send(metrics.toMap());
  } catch (e) {
    params.sendPort.send(
      ImageSharpnessMetrics.undecoded(
        threshold: params.threshold,
        reason: 'Error inesperado al analizar la imagen: $e',
      ).toMap(),
    );
  }
}

class ValidarNitidezUseCase {
  static const _timeout = Duration(seconds: 12);

  Future<({bool esNitida, Failure? failure, double varianza})> call(
    Uint8List imageBytes,
  ) async {
    final threshold = AppConstants.sharpnessThreshold;
    final receivePort = ReceivePort();
    Isolate? isolate;

    try {
      isolate = await Isolate.spawn(
        _analizarNitidez,
        _SharpnessParams(imageBytes, receivePort.sendPort, threshold),
        onError: receivePort.sendPort,
        onExit: receivePort.sendPort,
      );

      final dynamic message = await receivePort.first.timeout(
        _timeout,
        onTimeout: () => null,
      );

      if (message == null) {
        return (
          esNitida: false,
          failure: const ImageFailure(
            'La validación de la foto tardó demasiado. Inténtalo de nuevo.',
          ),
          varianza: -1.0,
        );
      }

      if (message is! Map) {
        // Llegó un error del propio Isolate (onError manda una lista
        // [mensaje, stackTrace]) en vez del mapa de métricas esperado.
        return (
          esNitida: false,
          failure: const ImageFailure(
            'No se pudo analizar la foto. Inténtalo de nuevo.',
          ),
          varianza: -1.0,
        );
      }

      final metrics =
          ImageSharpnessMetrics.fromMap(message as Map<Object?, Object?>);

      if (!metrics.decoded) {
        return (
          esNitida: false,
          failure: ImageFailure(
              metrics.rejectionReason ?? 'No se pudo decodificar la imagen.'),
          varianza: metrics.variance,
        );
      }

      if (!metrics.isAcceptable) {
        return (
          esNitida: false,
          failure: BlurryImageFailure(metrics.rejectionReason ??
              'La foto no cumple la validación de nitidez.'),
          varianza: metrics.variance,
        );
      }

      return (esNitida: true, failure: null, varianza: metrics.variance);
    } finally {
      receivePort.close();
      isolate?.kill(priority: Isolate.immediate);
    }
  }
}


          
================================================
📄 ARCHIVO: lib\domain\usecases\validar_votos_usecase.dart
================================================

import 'package:control_electoral/core/errors/failures.dart';
import 'package:control_electoral/domain/entities/acta.dart';

class ValidarVotosUseCase {
  const ValidarVotosUseCase();

  ValidationFailure? call({
    required int totalSufragantes,
    required int votosNulos,
    required int votosBlancos,
    required List<VotoOrganizacion> votosDetalle,
  }) {
    if (totalSufragantes <= 0) {
      return const ValidationFailure('El total de sufragantes debe ser mayor a cero');
    }
    if (votosNulos < 0) return const ValidationFailure('Los votos nulos no pueden ser negativos');
    if (votosBlancos < 0) return const ValidationFailure('Los votos en blanco no pueden ser negativos');
    for (final voto in votosDetalle) {
      if (voto.votos < 0) {
        return ValidationFailure('Los votos de ${voto.nombreOrganizacion} no pueden ser negativos');
      }
    }
    final total = votosDetalle.fold(0, (s, v) => s + v.votos) + votosNulos + votosBlancos;
    if (total > totalSufragantes) {
      return ValidationFailure(
          'La suma de votos ($total) supera el total de sufragantes ($totalSufragantes).');
    }
    return null;
  }

  static int totalVotos({
    required int votosNulos,
    required int votosBlancos,
    required List<VotoOrganizacion> votosDetalle,
  }) =>
      votosDetalle.fold(0, (s, v) => s + v.votos) + votosNulos + votosBlancos;
}

          
================================================
📄 ARCHIVO: lib\main.dart
================================================

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:control_electoral/core/router/app_router.dart';
import 'package:control_electoral/core/theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Cargar variables de entorno antes de iniciar la app
  await dotenv.load(fileName: '.env');

  runApp(
    // ProviderScope es el contenedor de todos los providers de Riverpod.
    // Debe envolver toda la app para que cualquier widget acceda a providers.
    const ProviderScope(
      child: ControlElectoralApp(),
    ),
  );
}

class ControlElectoralApp extends ConsumerWidget {
  const ControlElectoralApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // GoRouter se actualiza automáticamente cuando cambia el estado de auth
    final router = ref.watch(routerProvider);

    return MaterialApp.router(
      title: 'Control Electoral',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      routerConfig: router,
    );
  }
}

          
================================================
📄 ARCHIVO: lib\presentation\auth\change_password_screen.dart
================================================

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:control_electoral/core/constants/app_constants.dart';
import 'package:control_electoral/core/theme/app_theme.dart';
import 'package:control_electoral/providers/auth_provider.dart';
import 'package:control_electoral/providers/providers.dart';

class ChangePasswordScreen extends ConsumerStatefulWidget {
  const ChangePasswordScreen({super.key});
  @override
  ConsumerState<ChangePasswordScreen> createState() =>
      _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends ConsumerState<ChangePasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _currentPassCtrl = TextEditingController();
  final _newPassCtrl = TextEditingController();
  final _confirmPassCtrl = TextEditingController();
  bool _isLoading = false;
  bool _obscureCurrent = true;
  bool _obscure1 = true;
  bool _obscure2 = true;

  @override
  void dispose() {
    _currentPassCtrl.dispose();
    _newPassCtrl.dispose();
    _confirmPassCtrl.dispose();
    super.dispose();
  }

  Future<void> _cambiarContrasena() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);

    final user = ref.read(currentUserProvider);
    if (user == null) {
      if (mounted) setState(() => _isLoading = false);
      return;
    }

    final authState = ref.read(authProvider);
    final oldPassword = authState is AuthMustChangePassword
        ? authState.currentPassword ?? _currentPassCtrl.text
        : _currentPassCtrl.text;

    final useCase = ref.read(changePasswordUseCaseProvider);
    final result = await useCase(
      userId: user.id,
      oldPassword: oldPassword,
      newPassword: _newPassCtrl.text,
      confirmPassword: _confirmPassCtrl.text,
    );

    if (!mounted) return;
    setState(() => _isLoading = false);

    if (result.success) {
      await ref.read(authProvider.notifier).onPasswordChanged();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(result.failure?.message ?? 'Error desconocido'),
          backgroundColor: AppTheme.errorColor,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);
    final requiresCurrentPassword = authState is! AuthMustChangePassword ||
        authState.currentPassword == null;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Gap(20),
              // Aviso institucional — no se puede omitir esta pantalla
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppTheme.warning.withValues(alpha: 0.1),
                  border: Border.all(color: AppTheme.warning),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.warning_amber_outlined,
                        color: AppTheme.warning),
                    const Gap(12),
                    Expanded(
                      child: Text(
                        'Debes cambiar tu contraseña antes de continuar. '
                        'La contraseña inicial no es segura.',
                        style: TextStyle(color: Colors.orange.shade800),
                      ),
                    ),
                  ],
                ),
              ),
              const Gap(32),
              Text(
                'Nueva contraseña',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const Gap(8),
              Text(
                'Elige una contraseña segura de al menos 8 caracteres.',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Colors.grey.shade600,
                    ),
              ),
              const Gap(24),
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    if (requiresCurrentPassword) ...[
                      TextFormField(
                        controller: _currentPassCtrl,
                        obscureText: _obscureCurrent,
                        decoration: InputDecoration(
                          labelText: 'Contraseña actual',
                          prefixIcon: const Icon(Icons.lock_outline),
                          suffixIcon: IconButton(
                            icon: Icon(_obscureCurrent
                                ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined),
                            onPressed: () => setState(
                                () => _obscureCurrent = !_obscureCurrent),
                          ),
                        ),
                        validator: (v) {
                          if (v == null || v.isEmpty) {
                            return 'Ingresa tu contraseña actual';
                          }
                          return null;
                        },
                      ),
                      const Gap(16),
                    ],
                    TextFormField(
                      controller: _newPassCtrl,
                      obscureText: _obscure1,
                      decoration: InputDecoration(
                        labelText: 'Nueva contraseña',
                        prefixIcon: const Icon(Icons.lock_outline),
                        suffixIcon: IconButton(
                          icon: Icon(_obscure1
                              ? Icons.visibility_outlined
                              : Icons.visibility_off_outlined),
                          onPressed: () =>
                              setState(() => _obscure1 = !_obscure1),
                        ),
                      ),
                      validator: (v) {
                        if (v == null || v.isEmpty) return 'Campo requerido';
                        if (v.length < 8) {
                          return 'Mínimo 8 caracteres';
                        }
                        if (v == AppConstants.defaultPassword) {
                          return 'No puedes usar la contraseña inicial';
                        }
                        return null;
                      },
                    ),
                    const Gap(16),
                    TextFormField(
                      controller: _confirmPassCtrl,
                      obscureText: _obscure2,
                      decoration: InputDecoration(
                        labelText: 'Confirmar contraseña',
                        prefixIcon: const Icon(Icons.lock_outline),
                        suffixIcon: IconButton(
                          icon: Icon(_obscure2
                              ? Icons.visibility_outlined
                              : Icons.visibility_off_outlined),
                          onPressed: () =>
                              setState(() => _obscure2 = !_obscure2),
                        ),
                      ),
                      validator: (v) {
                        if (v == null || v.isEmpty) return 'Campo requerido';
                        if (v != _newPassCtrl.text) {
                          return 'Las contraseñas no coinciden';
                        }
                        return null;
                      },
                    ),
                    const Gap(32),
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: _isLoading ? null : _cambiarContrasena,
                        child: _isLoading
                            ? const SizedBox(
                                width: 24,
                                height: 24,
                                child: CircularProgressIndicator(
                                    color: Colors.white, strokeWidth: 2.5),
                              )
                            : const Text('Cambiar contraseña'),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


          
================================================
📄 ARCHIVO: lib\presentation\auth\login_screen.dart
================================================

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:control_electoral/core/theme/app_theme.dart';
import 'package:control_electoral/core/utils/validators.dart';
import 'package:control_electoral/providers/auth_provider.dart';
import 'package:control_electoral/providers/providers.dart';
import 'package:go_router/go_router.dart';
import 'package:control_electoral/core/constants/routes.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});
  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _cedulaCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  bool _obscurePassword = true;
  bool _hasShownError = false;

  @override
  void dispose() {
    _cedulaCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    if (!_formKey.currentState!.validate()) return;
    await ref.read(authProvider.notifier).login(
          _cedulaCtrl.text.trim(),
          _passwordCtrl.text,
        );
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);
    final isLoading = authState is AuthLoading;

    // Mostrar error con SnackBar sin pantalla en blanco
    ref.listen<AuthState>(authProvider, (_, next) {
      if (next is AuthError) {
        _hasShownError = true;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(next.message),
            backgroundColor: AppTheme.errorColor,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    });

    // Si el LoginScreen se reconstruyó con AuthError (ej. después de navegación),
    // mostrar el error igualmente
    if (authState is AuthError && !_hasShownError) {
      _hasShownError = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!context.mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(authState.message),
            backgroundColor: AppTheme.errorColor,
            behavior: SnackBarBehavior.floating,
          ),
        );
      });
    }

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Logo / encabezado
                const Icon(
                  Icons.how_to_vote_outlined,
                  size: 72,
                  color: AppTheme.primary,
                ),
                const Gap(12),
                Text(
                  'Control Electoral',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        color: AppTheme.primary,
                        fontWeight: FontWeight.bold,
                      ),
                ),
                Text(
                  'Cantón Rumiñahui · Pichincha',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.grey.shade600,
                      ),
                ),
                const Gap(40),

                // Formulario
                Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      TextFormField(
                        controller: _cedulaCtrl,
                        keyboardType: TextInputType.number,
                        maxLength: 10,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(10),
                        ],
                        decoration: const InputDecoration(
                          labelText: 'Cédula de identidad',
                          prefixIcon: Icon(Icons.badge_outlined),
                          counterText: '',
                        ),
                        validator: Validators.cedulaValidator,
                      ),
                      const Gap(16),
                      TextFormField(
                        controller: _passwordCtrl,
                        obscureText: _obscurePassword,
                        decoration: InputDecoration(
                          labelText: 'Contraseña',
                          prefixIcon: const Icon(Icons.lock_outline),
                          suffixIcon: IconButton(
                            icon: Icon(
                              _obscurePassword
                                  ? Icons.visibility_outlined
                                  : Icons.visibility_off_outlined,
                            ),
                            onPressed: () => setState(
                              () => _obscurePassword = !_obscurePassword,
                            ),
                          ),
                        ),
                        validator: (v) {
                          if (v == null || v.isEmpty) {
                            return 'Ingresa tu contraseña';
                          }
                          return null;
                        },
                      ),
                      const Gap(8),

                      // Recuperar contraseña
                      // Recuperar contraseña
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: () => _mostrarRecuperacion(context),
                          child: const Text('¿Olvidaste tu contraseña?'),
                        ),
                      ),
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: () => context.push(AppRoutes.verifyEmail),
                          child: const Text('Confirmar cuenta con código'),
                        ),
                      ),
                      const Gap(16),

                      // Botón de ingreso con estado de carga
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          onPressed: isLoading ? null : _login,
                          child: isLoading
                              ? const SizedBox(
                                  width: 24,
                                  height: 24,
                                  child: CircularProgressIndicator(
                                    color: Colors.white,
                                    strokeWidth: 2.5,
                                  ),
                                )
                              : const Text('Ingresar'),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _mostrarRecuperacion(BuildContext context) {
    final emailCtrl = TextEditingController();
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Recuperar contraseña'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Ingresa el correo electrónico asociado a tu cuenta. '
              'Recibirás un enlace para restablecer tu contraseña.',
            ),
            const Gap(16),
            TextField(
              controller: emailCtrl,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: 'Correo electrónico',
                prefixIcon: Icon(Icons.email_outlined),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () async {
              if (emailCtrl.text.trim().isEmpty) return;
              Navigator.pop(context);
              final repo = ref.read(authRepositoryProvider);
              await repo.sendPasswordRecovery(emailCtrl.text.trim());
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content:
                        Text('Revisa tu correo para restablecer la contraseña'),
                  ),
                );
              }
            },
            child: const Text('Enviar'),
          ),
        ],
      ),
    );
  }
}


          
================================================
📄 ARCHIVO: lib\presentation\auth\verify_email_screen.dart
================================================

import 'package:appwrite/appwrite.dart';
import 'package:control_electoral/core/constants/routes.dart';
import 'package:control_electoral/core/theme/app_theme.dart';
import 'package:control_electoral/data/datasources/appwrite_client.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

class VerifyEmailScreen extends StatefulWidget {
  final String? userId;
  final String? secret;

  const VerifyEmailScreen({
    super.key,
    required this.userId,
    required this.secret,
  });

  @override
  State<VerifyEmailScreen> createState() => _VerifyEmailScreenState();
}

class _VerifyEmailScreenState extends State<VerifyEmailScreen> {
  final _formKey = GlobalKey<FormState>();
  final _userIdCtrl = TextEditingController();
  final _secretCtrl = TextEditingController();
  final _linkCtrl = TextEditingController();

  bool _isLoading = false;
  String? _resultMessage;
  bool _hasError = false;
  String? _linkError;

  @override
  void initState() {
    super.initState();
    // Si llegan por query params (caso ideal con URL real), se verifica
    // automáticamente. Si no, se muestra el formulario manual.
    if ((widget.userId?.isNotEmpty ?? false) &&
        (widget.secret?.isNotEmpty ?? false)) {
      _userIdCtrl.text = widget.userId!;
      _secretCtrl.text = widget.secret!;
      WidgetsBinding.instance.addPostFrameCallback((_) => _verificar());
    }
  }

  @override
  void dispose() {
    _userIdCtrl.dispose();
    _secretCtrl.dispose();
    _linkCtrl.dispose();
    super.dispose();
  }

  /// Extrae userId y secret directamente del enlace completo copiado del
  /// correo, para que el usuario no tenga que separar los parámetros a mano.
  void _extraerDeLink() {
    setState(() => _linkError = null);

    final raw = _linkCtrl.text.trim();
    if (raw.isEmpty) {
      setState(() => _linkError = 'Pega el enlace del correo');
      return;
    }

    final uri = Uri.tryParse(raw);
    final userId = uri?.queryParameters['userId'];
    final secret = uri?.queryParameters['secret'];

    if (uri == null || userId == null || secret == null) {
      setState(() {
        _linkError =
            'No se encontraron los parámetros userId y secret en ese enlace.';
      });
      return;
    }

    _userIdCtrl.text = userId;
    _secretCtrl.text = secret;
    _verificar();
  }

  Future<void> _verificar() async {
    if (_formKey.currentState != null && !_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isLoading = true;
      _resultMessage = null;
      _hasError = false;
    });

    try {
      final account = Account(AppwriteClientProvider.client);
      await account.updateVerification(
        userId: _userIdCtrl.text.trim(),
        secret: _secretCtrl.text.trim(),
      );
      setState(() {
        _resultMessage = 'Correo verificado correctamente.';
        _hasError = false;
      });
    } on AppwriteException catch (e) {
      setState(() {
        _resultMessage = _mensajeError(e);
        _hasError = true;
      });
    } catch (e) {
      setState(() {
        _resultMessage = 'No se pudo confirmar la cuenta: $e';
        _hasError = true;
      });
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  String _mensajeError(AppwriteException e) {
    switch (e.code) {
      case 401:
        return 'El código de verificación es inválido o ya fue usado.';
      case 404:
        return 'No se encontró el usuario. Verifica el userId.';
      case 429:
        return 'Demasiados intentos. Espera unos minutos.';
      default:
        return e.message ?? 'No se pudo confirmar la cuenta.';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Confirmar cuenta')),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  _isLoading
                      ? Icons.mark_email_unread_outlined
                      : _hasError
                          ? Icons.error_outline
                          : _resultMessage != null
                              ? Icons.verified_user_outlined
                              : Icons.email_outlined,
                  size: 64,
                  color: _hasError ? AppTheme.errorColor : AppTheme.success,
                ),
                const Gap(16),
                Text(
                  _resultMessage ?? 'Confirma tu cuenta con el correo recibido',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const Gap(8),
                if (_resultMessage == null)
                  Text(
                    'Copia el enlace completo del correo de confirmación '
                    '(clic derecho sobre el botón → "Copiar dirección del '
                    'enlace") y pégalo abajo.',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Colors.grey.shade600,
                        ),
                  ),
                const Gap(24),
                if (_resultMessage == null || _hasError) ...[
                  // Opción rápida: pegar el enlace completo del correo.
                  TextField(
                    controller: _linkCtrl,
                    maxLines: 3,
                    decoration: InputDecoration(
                      labelText: 'Pega aquí el enlace del correo',
                      hintText:
                          'https://example.com/verify?userId=...&secret=...',
                      prefixIcon: const Icon(Icons.link_outlined),
                      errorText: _linkError,
                    ),
                  ),
                  const Gap(12),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: _isLoading ? null : _extraerDeLink,
                      icon: const Icon(Icons.check_circle_outline),
                      label: const Text('Confirmar con el enlace'),
                    ),
                  ),
                  const Gap(20),
                  Row(
                    children: [
                      const Expanded(child: Divider()),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: Text(
                          'o ingresa los datos manualmente',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ),
                      const Expanded(child: Divider()),
                    ],
                  ),
                  const Gap(20),
                  Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        TextFormField(
                          controller: _userIdCtrl,
                          decoration: const InputDecoration(
                            labelText: 'userId',
                            prefixIcon: Icon(Icons.badge_outlined),
                          ),
                          validator: (v) => (v == null || v.trim().isEmpty)
                              ? 'Requerido'
                              : null,
                        ),
                        const Gap(12),
                        TextFormField(
                          controller: _secretCtrl,
                          decoration: const InputDecoration(
                            labelText: 'secret',
                            prefixIcon: Icon(Icons.key_outlined),
                          ),
                          validator: (v) => (v == null || v.trim().isEmpty)
                              ? 'Requerido'
                              : null,
                        ),
                        const Gap(20),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: _isLoading ? null : _verificar,
                            child: _isLoading
                                ? const SizedBox(
                                    width: 20,
                                    height: 20,
                                    child: CircularProgressIndicator(
                                        color: Colors.white, strokeWidth: 2),
                                  )
                                : const Text('Confirmar cuenta'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
                if (_resultMessage != null && !_hasError) ...[
                  const Gap(8),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => context.go(AppRoutes.login),
                      child: const Text('Ir al login'),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

          
================================================
📄 ARCHIVO: lib\presentation\provincial\crear_coordinador_screen.dart
================================================

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:control_electoral/core/constants/app_constants.dart';
import 'package:control_electoral/core/constants/roles.dart';
import 'package:control_electoral/core/theme/app_theme.dart';
import 'package:control_electoral/core/utils/validators.dart';
import 'package:control_electoral/domain/entities/recinto.dart';
import 'package:control_electoral/providers/auth_provider.dart';
import 'package:control_electoral/providers/providers.dart';
import 'package:control_electoral/providers/recintos_provider.dart';

class CrearCoordinadorScreen extends ConsumerStatefulWidget {
  const CrearCoordinadorScreen({super.key});

  @override
  ConsumerState<CrearCoordinadorScreen> createState() =>
      _CrearCoordinadorScreenState();
}

class _CrearCoordinadorScreenState
    extends ConsumerState<CrearCoordinadorScreen> {
  final _formKey = GlobalKey<FormState>();
  final _cedulaCtrl = TextEditingController();
  final _nombresCtrl = TextEditingController();
  final _apellidosCtrl = TextEditingController();
  final _telefonoCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  Recinto? _recintoSeleccionado;
  bool _isLoading = false;

  @override
  void dispose() {
    _cedulaCtrl.dispose();
    _nombresCtrl.dispose();
    _apellidosCtrl.dispose();
    _telefonoCtrl.dispose();
    _emailCtrl.dispose();
    super.dispose();
  }

  Future<void> _crear() async {
    if (!_formKey.currentState!.validate()) return;
    if (_recintoSeleccionado == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Selecciona un recinto'),
          backgroundColor: AppTheme.errorColor,
        ),
      );
      return;
    }

    setState(() => _isLoading = true);

    final user = ref.read(currentUserProvider);
    final uc = ref.read(crearUsuarioUseCaseProvider);

    final result = await uc(
      cedula: _cedulaCtrl.text.trim(),
      nombres: _nombresCtrl.text.trim(),
      apellidos: _apellidosCtrl.text.trim(),
      telefono: _telefonoCtrl.text.trim(),
      email: _emailCtrl.text.trim(),
      rol: UserRole.coordinadorRecinto,
      createdBy: user?.id ?? '',
    );

    if (result.failure != null) {
      setState(() => _isLoading = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text(result.failure!.message),
              backgroundColor: AppTheme.errorColor),
        );
      }
      return;
    }

    // Asignar al recinto
    try {
      await ref.read(recintosRepositoryProvider).asignarCoordinador(
            _recintoSeleccionado!.id,
            result.user!.id,
          );
      // También actualizar recinto_id en el perfil del coordinador
    } catch (e) {
      setState(() => _isLoading = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text('Usuario creado pero error al asignar recinto: $e'),
              backgroundColor: AppTheme.warning),
        );
      }
      return;
    }

    setState(() => _isLoading = false);
    if (mounted) {
      ref.invalidate(recintosProvider);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            result.correoEnviado
                ? 'Coordinador creado y asignado. Se envió el correo de verificación.'
                : 'Coordinador creado, pero NO se pudo enviar el correo de '
                    'verificación. Revisa la configuración SMTP de Appwrite.',
          ),
          backgroundColor:
              result.correoEnviado ? AppTheme.success : AppTheme.warning,
          duration: const Duration(seconds: 5),
        ),
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final recintosAsync = ref.watch(recintosProvider);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppTheme.provincialColor,
        title: const Text('Nuevo Coordinador de Recinto'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            _buildField(
                _cedulaCtrl, 'Cédula de identidad', Icons.badge_outlined,
                keyboardType: TextInputType.number,
                maxLength: 10,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(10),
                ],
                validator: Validators.cedulaValidator),
            const Gap(14),
            _buildField(_nombresCtrl, 'Nombres completos', Icons.person_outline,
                keyboardType: TextInputType.name,
                inputFormatters: [
                  FilteringTextInputFormatter.allow(
                    RegExp(r"[a-zA-ZáéíóúÁÉÍÓÚñÑüÜ\s'-]"),
                  ),
                ],
                validator: (v) => Validators.soloLetras(v, campo: 'Nombres')),
            const Gap(14),
            _buildField(
                _apellidosCtrl, 'Apellidos completos', Icons.person_outline,
                keyboardType: TextInputType.name,
                inputFormatters: [
                  FilteringTextInputFormatter.allow(
                    RegExp(r"[a-zA-ZáéíóúÁÉÍÓÚñÑüÜ\s'-]"),
                  ),
                ],
                validator: (v) => Validators.soloLetras(v, campo: 'Apellidos')),
            const Gap(14),
            _buildField(
                _telefonoCtrl, 'Teléfono de contacto', Icons.phone_outlined,
                keyboardType: TextInputType.phone,
                maxLength: 10,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(10),
                ],
                validator: (v) => Validators.telefono(v)),
            const Gap(14),
            _buildField(_emailCtrl, 'Correo electrónico', Icons.email_outlined,
                keyboardType: TextInputType.emailAddress, validator: (v) {
              if (v == null || v.isEmpty) return 'El correo es obligatorio';
              if (!Validators.validarEmail(v)) return 'Correo inválido';
              return null;
            }),
            const Gap(20),
            Text('Recinto asignado',
                style: Theme.of(context)
                    .textTheme
                    .titleSmall
                    ?.copyWith(fontWeight: FontWeight.bold)),
            const Gap(8),
            recintosAsync.when(
              loading: () => const LinearProgressIndicator(),
              error: (e, _) => Text('Error: $e'),
              data: (recintos) => DropdownButtonFormField<Recinto>(
                initialValue: _recintoSeleccionado,
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.location_city_outlined),
                  hintText: 'Selecciona un recinto',
                ),
                items: recintos
                    .map((r) => DropdownMenuItem(
                          value: r,
                          child: Text('${r.nombre} — ${r.parroquia}',
                              overflow: TextOverflow.ellipsis),
                        ))
                    .toList(),
                onChanged: (r) => setState(() => _recintoSeleccionado = r),
                validator: (v) => v == null ? 'Selecciona un recinto' : null,
              ),
            ),
            const Gap(16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.blue.shade200),
              ),
              child: Row(children: [
                const Icon(Icons.info_outline, color: Colors.blue, size: 18),
                const Gap(8),
                Expanded(
                  child: Text(
                    'La contraseña inicial será ${AppConstants.defaultPassword}. El usuario deberá cambiarla en el primer inicio de sesión.',
                    style: const TextStyle(fontSize: 12, color: Colors.blue),
                  ),
                ),
              ]),
            ),
            const Gap(28),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.provincialColor),
                onPressed: _isLoading ? null : _crear,
                icon: _isLoading
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                            color: Colors.white, strokeWidth: 2))
                    : const Icon(Icons.person_add_outlined),
                label: const Text('Crear coordinador'),
              ),
            ),
          ]),
        ),
      ),
    );
  }

  Widget _buildField(
    TextEditingController ctrl,
    String label,
    IconData icon, {
    TextInputType? keyboardType,
    int? maxLength,
    List<TextInputFormatter>? inputFormatters,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: ctrl,
      keyboardType: keyboardType,
      maxLength: maxLength,
      inputFormatters: inputFormatters,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        counterText: maxLength != null ? null : '',
      ),
      validator: validator,
    );
  }
}


          
================================================
📄 ARCHIVO: lib\presentation\provincial\crear_recinto_screen.dart
================================================

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:control_electoral/core/theme/app_theme.dart';
import 'package:control_electoral/core/utils/validators.dart';
import 'package:control_electoral/domain/entities/mesa.dart';
import 'package:control_electoral/domain/entities/recinto.dart';
import 'package:control_electoral/providers/mesas_provider.dart';
import 'package:control_electoral/providers/providers.dart';
import 'package:control_electoral/providers/recintos_provider.dart';

class CrearRecintoScreen extends ConsumerStatefulWidget {
  final Recinto? recinto;
  const CrearRecintoScreen({super.key, this.recinto});

  @override
  ConsumerState<CrearRecintoScreen> createState() => _CrearRecintoScreenState();
}

class _CrearRecintoScreenState extends ConsumerState<CrearRecintoScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nombreCtrl = TextEditingController();
  final _parroquiaCtrl = TextEditingController();
  final _mesasCtrl = TextEditingController();
  bool _isLoading = false;
  static const String _canton = 'Rumiñahui';

  bool get _modoEdicion => widget.recinto != null;

  @override
  void initState() {
    super.initState();
    final recinto = widget.recinto;
    if (recinto != null) {
      _nombreCtrl.text = recinto.nombre;
      _parroquiaCtrl.text = recinto.parroquia;
      _mesasCtrl.text = recinto.totalMesas.toString();
    }
  }

  @override
  void dispose() {
    _nombreCtrl.dispose();
    _parroquiaCtrl.dispose();
    _mesasCtrl.dispose();
    super.dispose();
  }

  Future<void> _guardar() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);

    final totalMesas = int.parse(_mesasCtrl.text.trim());

    try {
      if (_modoEdicion) {
        await _actualizarRecinto(totalMesas);
      } else {
        await _crearRecinto(totalMesas);
      }

      if (mounted) Navigator.pop(context);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text('Error: $e'), backgroundColor: AppTheme.errorColor),
        );
      }
    }

    if (mounted) {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _crearRecinto(int totalMesas) async {
    final recinto = Recinto(
      id: '',
      canton: _canton,
      parroquia: _parroquiaCtrl.text.trim(),
      nombre: _nombreCtrl.text.trim(),
      totalMesas: totalMesas,
      mesasCompletas: 0,
      activo: true,
    );

    final recintoCreado =
        await ref.read(recintosRepositoryProvider).createRecinto(recinto);

    // Crear las mesas del recinto automáticamente.
    for (int i = 1; i <= totalMesas; i++) {
      await ref.read(mesasDatasourceProvider).crearMesa(
            recintoId: recintoCreado.id,
            numeroJrv: i.toString().padLeft(3, '0'),
          );
    }

    ref.invalidate(recintosProvider);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Recinto creado con $totalMesas mesas'),
          backgroundColor: AppTheme.success,
        ),
      );
    }
  }

  Future<void> _actualizarRecinto(int nuevoTotalMesas) async {
    final recintoActual = widget.recinto!;

    await _ajustarMesas(recintoActual, nuevoTotalMesas);

    final recintoActualizado = Recinto(
      id: recintoActual.id,
      canton: recintoActual.canton,
      parroquia: _parroquiaCtrl.text.trim(),
      nombre: _nombreCtrl.text.trim(),
      coordinadorId: recintoActual.coordinadorId,
      coordinadorNombre: recintoActual.coordinadorNombre,
      totalMesas: nuevoTotalMesas,
      mesasCompletas: recintoActual.mesasCompletas,
      activo: recintoActual.activo,
    );

    await ref
        .read(recintosRepositoryProvider)
        .updateRecinto(recintoActualizado);

    ref.invalidate(recintosProvider);
    ref.invalidate(recintoDetalleProvider(recintoActual.id));
    ref.invalidate(mesasByRecintoProvider(recintoActual.id));
    ref.invalidate(mesasByRecintoDetalleProvider(recintoActual.id));

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Recinto actualizado correctamente'),
          backgroundColor: AppTheme.success,
        ),
      );
    }
  }

  Future<void> _ajustarMesas(Recinto recinto, int nuevoTotalMesas) async {
    final totalActual = recinto.totalMesas;
    if (nuevoTotalMesas == totalActual) return;

    if (nuevoTotalMesas > totalActual) {
      for (int i = totalActual + 1; i <= nuevoTotalMesas; i++) {
        await ref.read(mesasDatasourceProvider).crearMesa(
              recintoId: recinto.id,
              numeroJrv: i.toString().padLeft(3, '0'),
            );
      }
      return;
    }

    final mesas =
        await ref.read(mesasRepositoryProvider).getMesasByRecinto(recinto.id);
    final sobrantes = mesas.where((mesa) {
      final numero = int.tryParse(mesa.numeroJrv);
      return numero != null && numero > nuevoTotalMesas;
    }).toList()
      ..sort((a, b) => _numeroMesa(a).compareTo(_numeroMesa(b)));

    for (final mesa in sobrantes) {
      if (mesa.tieneVeedor) {
        throw Exception(
          'No se puede reducir a $nuevoTotalMesas mesas porque la JRV '
          '${mesa.numeroJrv} ya tiene veedor asignado.',
        );
      }

      final actas =
          await ref.read(actasRepositoryProvider).getActasByMesa(mesa.id);
      if (actas.isNotEmpty) {
        throw Exception(
          'No se puede reducir a $nuevoTotalMesas mesas porque la JRV '
          '${mesa.numeroJrv} ya tiene información registrada.',
        );
      }
    }

    for (final mesa in sobrantes) {
      await ref.read(mesasDatasourceProvider).eliminarMesa(mesa.id);
    }
  }

  int _numeroMesa(Mesa mesa) {
    return int.tryParse(mesa.numeroJrv) ?? 0;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppTheme.provincialColor,
        title: Text(
          _modoEdicion ? 'Editar Recinto Electoral' : 'Nuevo Recinto Electoral',
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            TextFormField(
              initialValue: _canton,
              readOnly: true,
              decoration: const InputDecoration(
                labelText: 'Cantón',
                prefixIcon: Icon(Icons.map_outlined),
              ),
            ),
            const Gap(14),
            TextFormField(
              controller: _parroquiaCtrl,
              textCapitalization: TextCapitalization.words,
              inputFormatters: [
                FilteringTextInputFormatter.allow(
                  RegExp(r"[a-zA-ZáéíóúÁÉÍÓÚñÑüÜ\s'-]"),
                ),
              ],
              decoration: const InputDecoration(
                labelText: 'Parroquia',
                prefixIcon: Icon(Icons.location_on_outlined),
              ),
              validator: (v) => Validators.soloLetras(v, campo: 'Parroquia'),
            ),
            const Gap(14),
            TextFormField(
              controller: _nombreCtrl,
              decoration: const InputDecoration(
                labelText: 'Nombre del recinto',
                prefixIcon: Icon(Icons.location_city_outlined),
                hintText: 'Ej: Unidad Educativa Municipal',
              ),
              validator: (v) =>
                  Validators.requerido(v, campo: 'Nombre del recinto'),
            ),
            const Gap(14),
            TextFormField(
              controller: _mesasCtrl,
              keyboardType: TextInputType.number,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(2),
              ],
              decoration: const InputDecoration(
                labelText: 'Número de JRV (mesas)',
                prefixIcon: Icon(Icons.table_restaurant_outlined),
                hintText: 'Ej: 5',
              ),
              validator: (v) {
                final err =
                    Validators.enteroPositivo(v, campo: 'Número de mesas');
                if (err != null) return err;
                final n = int.parse(v!);
                if (n < 1) return 'Debe tener al menos 1 mesa';
                if (n > 50) return 'Máximo 50 mesas por recinto';
                return null;
              },
            ),
            const Gap(28),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.provincialColor),
                onPressed: _isLoading ? null : _guardar,
                icon: _isLoading
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                            color: Colors.white, strokeWidth: 2))
                    : Icon(_modoEdicion
                        ? Icons.save_outlined
                        : Icons.add_location_outlined),
                label: Text(_modoEdicion ? 'Guardar cambios' : 'Crear recinto'),
              ),
            ),
          ]),
        ),
      ),
    );
  }
}


          
================================================
📄 ARCHIVO: lib\presentation\provincial\dashboard_votos_screen.dart
================================================

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:control_electoral/core/theme/app_theme.dart';
import 'package:control_electoral/domain/entities/acta.dart';
import 'package:control_electoral/domain/entities/recinto.dart';
import 'package:control_electoral/providers/recintos_provider.dart';
import 'package:control_electoral/presentation/shared/widgets/app_states.dart';
import 'package:control_electoral/providers/actas_provider.dart';

class DashboardVotosScreen extends ConsumerWidget {
  const DashboardVotosScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final recintosAsync = ref.watch(recintosProvider);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppTheme.provincialColor,
        title: const Text('Dashboard de Votos'),
      ),
      body: recintosAsync.when(
        loading: () => const ShimmerList(),
        error: (e, _) => ErrorView(message: e.toString()),
        data: (recintos) => _DashboardBody(recintos: recintos),
      ),
    );
  }
}

class _DashboardBody extends ConsumerStatefulWidget {
  final List<Recinto> recintos;
  const _DashboardBody({required this.recintos});

  @override
  ConsumerState<_DashboardBody> createState() => _DashboardBodyState();
}

class _DashboardBodyState extends ConsumerState<_DashboardBody>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Container(
        color: AppTheme.provincialColor,
        child: TabBar(
          controller: _tabController,
          indicatorColor: Colors.white,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white60,
          tabs: const [
            Tab(text: 'Alcalde'),
            Tab(text: 'Prefecto'),
          ],
        ),
      ),
      Expanded(
        child: TabBarView(
          controller: _tabController,
          children: [
            _VotosTab(recintos: widget.recintos, tipo: TipoActa.alcalde),
            _VotosTab(recintos: widget.recintos, tipo: TipoActa.prefecto),
          ],
        ),
      ),
    ]);
  }
}

class _VotosTab extends ConsumerWidget {
  final List<Recinto> recintos;
  final TipoActa tipo;
  const _VotosTab({required this.recintos, required this.tipo});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final futures =
        recintos.map((r) => ref.watch(actasByRecintoProvider(r.id)));

    final allLoading = futures.any((f) => f.isLoading);
    if (allLoading) return const ShimmerList();

    final Map<String, _VotoConsolidado> consolidado = {};

    for (final actasAsync in futures) {
      actasAsync.whenData((actas) {
        for (final acta in actas.where((a) => a.tipo == tipo)) {
          for (final voto in acta.votosDetalle) {
            consolidado.update(
              voto.organizacionId,
              (existing) => _VotoConsolidado(
                organizacionId: voto.organizacionId,
                nombre: voto.nombreOrganizacion,
                totalVotos: existing.totalVotos + voto.votos,
              ),
              ifAbsent: () => _VotoConsolidado(
                organizacionId: voto.organizacionId,
                nombre: voto.nombreOrganizacion,
                totalVotos: voto.votos,
              ),
            );
          }
        }
      });
    }

    final sorted = consolidado.values.toList()
      ..sort((a, b) => b.totalVotos.compareTo(a.totalVotos));

    // FIX: fold<int> para evitar que infiera num
    final int totalVotos = sorted.fold<int>(0, (s, v) => s + v.totalVotos);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          color: AppTheme.provincialColor.withValues(alpha: 0.08),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Total votos contabilizados',
                    style: Theme.of(context).textTheme.titleSmall),
                Text(
                  '$totalVotos',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: AppTheme.provincialColor,
                      fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ),
        const Gap(12),
        if (sorted.isEmpty)
          const EmptyView(
            title: 'Sin datos aún',
            subtitle:
                'Los votos aparecerán conforme los veedores registren actas',
            icon: Icons.how_to_vote_outlined,
          )
        else
          ...sorted.asMap().entries.map((entry) {
            final i = entry.key;
            final v = entry.value;
            final double pct =
                totalVotos == 0 ? 0.0 : v.totalVotos / totalVotos;
            return _CandidatoCard(
              posicion: i + 1,
              nombre: v.nombre,
              votos: v.totalVotos,
              porcentaje: pct,
              color: _colorForPosition(i),
            );
          }),
        const Gap(20),
        Text(
          'Desglose por recinto',
          style: Theme.of(context)
              .textTheme
              .titleMedium
              ?.copyWith(fontWeight: FontWeight.bold),
        ),
        const Gap(8),
        ...recintos.map((r) => _RecintoVotosCard(recinto: r, tipo: tipo)),
      ],
    );
  }

  Color _colorForPosition(int i) {
    const colors = [
      Color(0xFFFFD700),
      Color(0xFFC0C0C0),
      Color(0xFFCD7F32),
      AppTheme.primary,
      Colors.teal,
    ];
    return colors[i % colors.length];
  }
}

class _CandidatoCard extends StatelessWidget {
  final int posicion;
  final String nombre;
  final int votos;
  final double porcentaje;
  final Color color;

  const _CandidatoCard({
    required this.posicion,
    required this.nombre,
    required this.votos,
    required this.porcentaje,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(color: color, shape: BoxShape.circle),
              child: Center(
                child: Text(
                  '$posicion',
                  style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 13),
                ),
              ),
            ),
            const Gap(10),
            Expanded(
              child: Text(nombre,
                  style: const TextStyle(fontWeight: FontWeight.w600)),
            ),
            Text(
              '$votos votos',
              style: const TextStyle(
                  color: AppTheme.provincialColor, fontWeight: FontWeight.bold),
            ),
          ]),
          const Gap(8),
          LinearProgressIndicator(
            value: porcentaje,
            color: color,
            backgroundColor: Colors.grey.shade200,
            minHeight: 6,
            borderRadius: BorderRadius.circular(3),
          ),
          const Gap(2),
          Text(
            '${(porcentaje * 100).toStringAsFixed(1)}%',
            style: TextStyle(color: Colors.grey.shade600, fontSize: 11),
          ),
        ]),
      ),
    );
  }
}

class _RecintoVotosCard extends ConsumerWidget {
  final Recinto recinto;
  final TipoActa tipo;
  const _RecintoVotosCard({required this.recinto, required this.tipo});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final actasAsync = ref.watch(actasByRecintoProvider(recinto.id));
    return actasAsync.when(
      loading: () => const SizedBox.shrink(),
      error: (_, __) => const SizedBox.shrink(),
      data: (actas) {
        final actasFiltradas = actas.where((a) => a.tipo == tipo).toList();
        if (actasFiltradas.isEmpty) return const SizedBox.shrink();

        final Map<String, int> votos = {};
        for (final acta in actasFiltradas) {
          for (final v in acta.votosDetalle) {
            // FIX: cast explícito para garantizar int
            votos.update(
              v.nombreOrganizacion,
              (e) => e + v.votos,
              ifAbsent: () => v.votos,
            );
          }
        }

        return Card(
          margin: const EdgeInsets.only(bottom: 10),
          child: ExpansionTile(
            title: Text(recinto.nombre,
                style: const TextStyle(fontWeight: FontWeight.w600)),
            subtitle: Text('${actasFiltradas.length} actas registradas'),
            children: votos.entries
                .map(
                  (e) => ListTile(
                    dense: true,
                    title: Text(e.key),
                    trailing: Text(
                      '${e.value}',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                )
                .toList(),
          ),
        );
      },
    );
  }
}

class _VotoConsolidado {
  final String organizacionId;
  final String nombre;
  final int totalVotos;

  const _VotoConsolidado({
    required this.organizacionId,
    required this.nombre,
    required this.totalVotos,
  });
}


          
================================================
📄 ARCHIVO: lib\presentation\provincial\provincial_dashboard.dart
================================================

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:gap/gap.dart';
import 'package:collection/collection.dart';
import 'package:control_electoral/providers/mesas_provider.dart';

import 'package:control_electoral/core/theme/app_theme.dart';
import 'package:control_electoral/domain/entities/recinto.dart';
import 'package:control_electoral/domain/entities/mesa.dart';
import 'package:control_electoral/domain/entities/acta.dart';
import 'package:control_electoral/providers/auth_provider.dart';
import 'package:control_electoral/providers/recintos_provider.dart';
import 'package:control_electoral/providers/sync_provider.dart';
import 'package:control_electoral/providers/actas_provider.dart';
import 'package:control_electoral/presentation/shared/widgets/app_states.dart';
import 'package:control_electoral/presentation/provincial/crear_coordinador_screen.dart';
import 'package:control_electoral/presentation/provincial/crear_recinto_screen.dart';
import 'package:control_electoral/presentation/provincial/dashboard_votos_screen.dart';

class ProvincialDashboard extends ConsumerWidget {
  const ProvincialDashboard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);
    final recintosAsync = ref.watch(recintosProvider);
    final pendingAsync = ref.watch(pendingSyncCountProvider);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppTheme.provincialColor,
        title: const Text('Control Electoral'),
        actions: [
          pendingAsync.when(
            data: (count) => count > 0
                ? Badge(
                    label: Text('$count'),
                    child: IconButton(
                      icon: const Icon(Icons.sync),
                      onPressed: () =>
                          ref.read(syncNotifierProvider.notifier).sync(),
                    ),
                  )
                : const SizedBox.shrink(),
            loading: () => const SizedBox.shrink(),
            error: (_, __) => const SizedBox.shrink(),
          ),
          IconButton(
            icon: const Icon(Icons.bar_chart),
            tooltip: 'Dashboard de votos',
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const DashboardVotosScreen()),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => ref.read(authProvider.notifier).logout(),
          ),
        ],
      ),
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _AppFab(
            heroTag: 'fab_coordinador',
            backgroundColor: AppTheme.provincialColor,
            icon: Icons.person_add_outlined,
            label: 'Coordinador',
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const CrearCoordinadorScreen()),
            ),
          ),
          const Gap(12),
          _AppFab(
            heroTag: 'fab_recinto',
            backgroundColor: AppTheme.primaryDark,
            icon: Icons.add_location_outlined,
            label: 'Recinto',
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const CrearRecintoScreen()),
            ).then((_) => ref.invalidate(recintosProvider)),
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            color: AppTheme.provincialColor,
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Bienvenido, ${user?.nombres ?? ''}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Coordinador Provincial · Pichincha',
                  style: TextStyle(color: Colors.white.withValues(alpha: 0.8)),
                ),
              ],
            ),
          ),
          recintosAsync.when(
            loading: () => const SizedBox.shrink(),
            error: (_, __) => const SizedBox.shrink(),
            data: (r) => _ResumenProgress(recintos: r),
          ),
          Expanded(
            child: recintosAsync.when(
              loading: () => const ShimmerList(),
              error: (e, _) => ErrorView(
                message: e.toString(),
                onRetry: () => ref.invalidate(recintosProvider),
              ),
              data: (recintos) => recintos.isEmpty
                  ? EmptyView(
                      title: 'Sin recintos',
                      subtitle: 'Crea el primer recinto con el botón +',
                      icon: Icons.location_city_outlined,
                      action: ElevatedButton.icon(
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const CrearRecintoScreen(),
                          ),
                        ),
                        icon: const Icon(Icons.add),
                        label: const Text('Crear recinto'),
                      ),
                    )
                  // Padding inferior generoso para que el contenido nunca
                  // quede oculto detrás de los FAB.
                  : ListView.builder(
                      padding: const EdgeInsets.fromLTRB(16, 16, 16, 160),
                      itemCount: recintos.length,
                      itemBuilder: (_, i) => _RecintoCard(recinto: recintos[i]),
                    ),
            ),
          ),
        ],
      ),
    );
  }
}

/// FAB con contraste explícito (texto blanco en negrita + sombra visible)
/// para que se distinga claramente sobre cualquier fondo, incluido el
/// contenido de la lista al hacer scroll debajo.
class _AppFab extends StatelessWidget {
  final String heroTag;
  final Color backgroundColor;
  final IconData icon;
  final String label;
  final VoidCallback onPressed;

  const _AppFab({
    required this.heroTag,
    required this.backgroundColor,
    required this.icon,
    required this.label,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton.extended(
      heroTag: heroTag,
      backgroundColor: backgroundColor,
      foregroundColor: Colors.white,
      elevation: 6,
      highlightElevation: 10,
      icon: Icon(icon, color: Colors.white),
      label: Text(
        label,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 14,
        ),
      ),
      onPressed: onPressed,
    );
  }
}

class _ResumenProgress extends StatelessWidget {
  final List<Recinto> recintos;
  const _ResumenProgress({required this.recintos});

  @override
  Widget build(BuildContext context) {
    final totalMesas = recintos.fold(0, (s, r) => s + r.totalMesas);
    final completas = recintos.fold(0, (s, r) => s + r.mesasCompletas);
    final progreso = totalMesas == 0 ? 0.0 : completas / totalMesas;

    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 8),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Avance general',
                  style: Theme.of(context).textTheme.titleMedium),
              Text(
                '${(progreso * 100).toStringAsFixed(1)}%',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: AppTheme.provincialColor,
                      fontWeight: FontWeight.bold,
                    ),
              ),
            ],
          ),
          const Gap(8),
          LinearProgressIndicator(
            value: progreso,
            backgroundColor: Colors.grey.shade200,
            color: AppTheme.provincialColor,
            minHeight: 8,
            borderRadius: BorderRadius.circular(4),
          ),
          const Gap(4),
          Text(
            '$completas de $totalMesas mesas · ${recintos.length} recintos',
            style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class _RecintoCard extends ConsumerWidget {
  final Recinto recinto;
  const _RecintoCard({required this.recinto});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final completo =
        recinto.mesasCompletas == recinto.totalMesas && recinto.totalMesas > 0;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => context.go('/provincial/recinto/${recinto.id}'),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      recinto.nombre,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: (completo ? AppTheme.success : Colors.grey)
                          .withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color:
                            completo ? AppTheme.success : Colors.grey.shade300,
                      ),
                    ),
                    child: Text(
                      completo ? 'Completo' : 'En progreso',
                      style: TextStyle(
                        color:
                            completo ? AppTheme.success : Colors.grey.shade700,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.edit_outlined),
                    tooltip: 'Editar recinto',
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => CrearRecintoScreen(recinto: recinto),
                      ),
                    ).then((_) {
                      ref.invalidate(recintosProvider);
                      ref.invalidate(recintoDetalleProvider(recinto.id));
                      ref.invalidate(mesasByRecintoProvider(recinto.id));
                      ref.invalidate(mesasByRecintoDetalleProvider(recinto.id));
                    }),
                  ),
                ],
              ),
              const Gap(4),
              Text(
                recinto.parroquia,
                style: TextStyle(color: Colors.grey.shade600),
              ),
              const Gap(8),
              // Chip con fondo para que "Coordinador asignado" / "Sin
              // coordinador" resalte tanto como el badge de estado de arriba.
              _CoordinadorChip(recinto: recinto),
              const Gap(10),
              LinearProgressIndicator(
                value: recinto.porcentajeAvance,
                backgroundColor: Colors.grey.shade200,
                color: recinto.porcentajeAvance >= 1.0
                    ? AppTheme.success
                    : recinto.porcentajeAvance >= 0.5
                        ? AppTheme.secondary
                        : AppTheme.errorColor,
                borderRadius: BorderRadius.circular(4),
                minHeight: 6,
              ),
              const Gap(4),
              Text(
                '${recinto.mesasCompletas}/${recinto.totalMesas} mesas',
                style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CoordinadorChip extends StatelessWidget {
  final Recinto recinto;
  const _CoordinadorChip({required this.recinto});

  @override
  Widget build(BuildContext context) {
    final tiene = recinto.tieneCoordinador;
    final color = tiene ? AppTheme.provincialColor : AppTheme.warning;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            tiene ? Icons.person : Icons.person_off_outlined,
            size: 14,
            color: color,
          ),
          const Gap(4),
          Flexible(
            child: Text(
              tiene ? recinto.coordinadorNombre! : 'Sin coordinador',
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: color,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ProvincialRecintoDetalle extends ConsumerWidget {
  final String recintoId;
  const ProvincialRecintoDetalle({super.key, required this.recintoId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(recintoDetalleProvider(recintoId));
    final mesasAsync = ref.watch(mesasByRecintoDetalleProvider(recintoId));

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppTheme.provincialColor,
        title: const Text('Detalle Recinto'),
      ),
      body: async.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => ErrorView(message: e.toString()),
        data: (recinto) => ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      recinto.nombre,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const Gap(4),
                    Text('Parroquia: ${recinto.parroquia}'),
                    const Gap(8),
                    _CoordinadorChip(recinto: recinto),
                    const Gap(12),
                    LinearProgressIndicator(
                      value: recinto.porcentajeAvance,
                      minHeight: 8,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    const Gap(4),
                    Text(
                      '${recinto.mesasCompletas}/${recinto.totalMesas} mesas completadas',
                    ),
                    const Gap(12),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: OutlinedButton.icon(
                        icon: const Icon(Icons.edit_outlined),
                        label: const Text('Editar recinto'),
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                CrearRecintoScreen(recinto: recinto),
                          ),
                        ).then((_) {
                          ref.invalidate(recintosProvider);
                          ref.invalidate(recintoDetalleProvider(recinto.id));
                          ref.invalidate(
                              mesasByRecintoProvider(recinto.id));
                          ref.invalidate(
                              mesasByRecintoDetalleProvider(recinto.id));
                        }),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const Gap(16),
            Text(
              'Mesas y Actas',
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            const Gap(8),
            mesasAsync.when(
              loading: () => const ShimmerList(itemCount: 3),
              error: (e, _) => ErrorView(message: e.toString()),
              data: (mesas) => Column(
                children: mesas.map((m) => _MesaDetalleCard(mesa: m)).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MesaDetalleCard extends ConsumerWidget {
  final Mesa mesa;
  const _MesaDetalleCard({required this.mesa});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final actasAsync = ref.watch(actasByMesaProvider(mesa.id));

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'JRV ${mesa.numeroJrv}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            if (mesa.tieneVeedor)
              Text(
                'Veedor: ${mesa.veedorNombre}',
                style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
              ),
            const Gap(8),
            actasAsync.when(
              loading: () => const LinearProgressIndicator(),
              error: (_, __) => const SizedBox.shrink(),
              data: (actas) {
                final alcalde =
                    actas.where((a) => a.tipo == TipoActa.alcalde).firstOrNull;

                final prefecto =
                    actas.where((a) => a.tipo == TipoActa.prefecto).firstOrNull;

                return Column(
                  children: [
                    _ActaInfoRow(label: 'Alcalde', acta: alcalde),
                    const Gap(4),
                    _ActaInfoRow(label: 'Prefecto', acta: prefecto),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _ActaInfoRow extends StatelessWidget {
  final String label;
  final Acta? acta;

  const _ActaInfoRow({
    required this.label,
    required this.acta,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          acta != null ? Icons.check_circle : Icons.cancel_outlined,
          size: 16,
          color: acta != null ? AppTheme.success : Colors.grey,
        ),
        const Gap(6),
        Text(label, style: const TextStyle(fontSize: 13)),
        const Spacer(),
        if (acta?.tieneUbicacion == true)
          Row(
            children: [
              const Icon(
                Icons.location_on,
                size: 12,
                color: AppTheme.success,
              ),
              Text(
                '${acta!.latitud!.toStringAsFixed(4)}, ${acta!.longitud!.toStringAsFixed(4)}',
                style: const TextStyle(
                  fontSize: 10,
                  color: AppTheme.success,
                ),
              ),
            ],
          )
        else
          Text(
            acta != null ? 'Sin GPS' : 'Pendiente',
            style: TextStyle(
              color: acta != null ? AppTheme.warning : Colors.grey,
              fontSize: 11,
            ),
          ),
      ],
    );
  }
}


          
================================================
📄 ARCHIVO: lib\presentation\recinto\crear_veedor_screen.dart
================================================

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:control_electoral/core/constants/app_constants.dart';
import 'package:control_electoral/core/constants/roles.dart';
import 'package:control_electoral/core/theme/app_theme.dart';
import 'package:control_electoral/core/utils/validators.dart';
import 'package:control_electoral/domain/entities/mesa.dart';
import 'package:control_electoral/providers/auth_provider.dart';
import 'package:control_electoral/providers/mesas_provider.dart';
import 'package:control_electoral/providers/providers.dart';

class CrearVeedorScreen extends ConsumerStatefulWidget {
  final String recintoId;
  const CrearVeedorScreen({super.key, required this.recintoId});

  @override
  ConsumerState<CrearVeedorScreen> createState() => _CrearVeedorScreenState();
}

class _CrearVeedorScreenState extends ConsumerState<CrearVeedorScreen> {
  final _formKey = GlobalKey<FormState>();
  final _cedulaCtrl = TextEditingController();
  final _nombresCtrl = TextEditingController();
  final _apellidosCtrl = TextEditingController();
  final _telefonoCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  Mesa? _mesaSeleccionada;
  bool _isLoading = false;

  @override
  void dispose() {
    _cedulaCtrl.dispose();
    _nombresCtrl.dispose();
    _apellidosCtrl.dispose();
    _telefonoCtrl.dispose();
    _emailCtrl.dispose();
    super.dispose();
  }

  Future<void> _crear() async {
    if (!_formKey.currentState!.validate()) return;
    if (_mesaSeleccionada == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('Selecciona una mesa'),
            backgroundColor: AppTheme.errorColor),
      );
      return;
    }

    setState(() => _isLoading = true);
    final user = ref.read(currentUserProvider);
    final uc = ref.read(crearUsuarioUseCaseProvider);

    final result = await uc(
      cedula: _cedulaCtrl.text.trim(),
      nombres: _nombresCtrl.text.trim(),
      apellidos: _apellidosCtrl.text.trim(),
      telefono: _telefonoCtrl.text.trim(),
      email: _emailCtrl.text.trim(),
      rol: UserRole.veedor,
      createdBy: user?.id ?? '',
    );

    if (result.failure != null) {
      setState(() => _isLoading = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text(result.failure!.message),
              backgroundColor: AppTheme.errorColor),
        );
      }
      return;
    }

    try {
      await ref
          .read(mesasRepositoryProvider)
          .asignarVeedor(_mesaSeleccionada!.id, result.user!.id);
    } catch (e) {
      setState(() => _isLoading = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text('Veedor creado pero error al asignar mesa: $e'),
              backgroundColor: AppTheme.warning),
        );
      }
      return;
    }

    setState(() => _isLoading = false);
    if (mounted) {
      ref.invalidate(mesasByRecintoProvider(widget.recintoId));
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            result.correoEnviado
                ? 'Veedor creado y asignado. Se envió el correo de verificación.'
                : 'Veedor creado, pero falló el correo:\n${result.errorCorreo ?? "error desconocido"}',
          ),
          backgroundColor:
              result.correoEnviado ? AppTheme.success : AppTheme.warning,
          duration: const Duration(seconds: 8),
        ),
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final mesasAsync = ref.watch(mesasByRecintoProvider(widget.recintoId));

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppTheme.recintoColor,
        title: const Text('Nuevo Veedor de Mesa'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            _buildField(
                _cedulaCtrl, 'Cédula de identidad', Icons.badge_outlined,
                keyboardType: TextInputType.number,
                maxLength: 10,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(10),
                ],
                validator: Validators.cedulaValidator),
            const Gap(14),
            _buildField(_nombresCtrl, 'Nombres completos', Icons.person_outline,
                keyboardType: TextInputType.name,
                inputFormatters: [
                  FilteringTextInputFormatter.allow(
                    RegExp(r"[a-zA-ZáéíóúÁÉÍÓÚñÑüÜ\s'-]"),
                  ),
                ],
                validator: (v) => Validators.soloLetras(v, campo: 'Nombres')),
            const Gap(14),
            _buildField(
                _apellidosCtrl, 'Apellidos completos', Icons.person_outline,
                keyboardType: TextInputType.name,
                inputFormatters: [
                  FilteringTextInputFormatter.allow(
                    RegExp(r"[a-zA-ZáéíóúÁÉÍÓÚñÑüÜ\s'-]"),
                  ),
                ],
                validator: (v) => Validators.soloLetras(v, campo: 'Apellidos')),
            const Gap(14),
            _buildField(_telefonoCtrl, 'Teléfono', Icons.phone_outlined,
                keyboardType: TextInputType.phone,
                maxLength: 10,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(10),
                ],
                validator: (v) => Validators.telefono(v)),
            const Gap(14),
            _buildField(_emailCtrl, 'Correo electrónico', Icons.email_outlined,
                keyboardType: TextInputType.emailAddress, validator: (v) {
              if (v == null || v.isEmpty) return 'El correo es obligatorio';
              if (!Validators.validarEmail(v)) return 'Correo inválido';
              return null;
            }),
            const Gap(20),
            Text('Mesa asignada',
                style: Theme.of(context)
                    .textTheme
                    .titleSmall
                    ?.copyWith(fontWeight: FontWeight.bold)),
            const Gap(8),
            mesasAsync.when(
              loading: () => const LinearProgressIndicator(),
              error: (e, _) => Text('Error: $e'),
              data: (mesas) => DropdownButtonFormField<Mesa>(
                initialValue: _mesaSeleccionada,
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.table_restaurant_outlined),
                  hintText: 'Selecciona una mesa',
                ),
                items: mesas
                    .map((m) => DropdownMenuItem(
                          value: m,
                          child: Text(
                              'JRV ${m.numeroJrv}${m.tieneVeedor ? " (asignada)" : ""}'),
                        ))
                    .toList(),
                onChanged: (m) => setState(() => _mesaSeleccionada = m),
                validator: (v) => v == null ? 'Selecciona una mesa' : null,
              ),
            ),
            const Gap(16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.blue.shade200),
              ),
              child: Row(children: [
                const Icon(Icons.info_outline, color: Colors.blue, size: 18),
                const Gap(8),
                Expanded(
                  child: Text(
                    'Contraseña inicial: ${AppConstants.defaultPassword}. El veedor deberá cambiarla al primer inicio.',
                    style: const TextStyle(fontSize: 12, color: Colors.blue),
                  ),
                ),
              ]),
            ),
            const Gap(28),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.recintoColor),
                onPressed: _isLoading ? null : _crear,
                icon: _isLoading
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                            color: Colors.white, strokeWidth: 2))
                    : const Icon(Icons.person_add_outlined),
                label: const Text('Crear veedor'),
              ),
            ),
          ]),
        ),
      ),
    );
  }

  Widget _buildField(TextEditingController ctrl, String label, IconData icon,
      {TextInputType? keyboardType,
      int? maxLength,
      List<TextInputFormatter>? inputFormatters,
      String? Function(String?)? validator}) {
    return TextFormField(
      controller: ctrl,
      keyboardType: keyboardType,
      maxLength: maxLength,
      inputFormatters: inputFormatters,
      decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon),
          counterText: maxLength != null ? null : ''),
      validator: validator,
    );
  }
}


          
================================================
📄 ARCHIVO: lib\presentation\recinto\recinto_dashboard.dart
================================================

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:control_electoral/core/theme/app_theme.dart';
import 'package:control_electoral/domain/entities/acta.dart';
import 'package:control_electoral/domain/entities/mesa.dart';
import 'package:control_electoral/providers/auth_provider.dart';
import 'package:control_electoral/providers/mesas_provider.dart';
import 'package:control_electoral/providers/recintos_provider.dart';
import 'package:control_electoral/providers/actas_provider.dart';
import 'package:control_electoral/presentation/shared/widgets/app_states.dart';
import 'package:control_electoral/presentation/recinto/crear_veedor_screen.dart';
import 'package:control_electoral/presentation/veedor/veedor_acta_screen.dart';

/// Calcula el estado real de una mesa a partir de las actas que
/// efectivamente existen, en vez de depender del campo `estado` guardado
/// en el documento de la mesa. Ese campo se actualiza en un paso aparte
/// (`_actualizarProgresoMesa` en ActasRepositoryImpl) que puede fallar
/// silenciosamente (p. ej. si el veedor no tiene permiso de escritura
/// sobre la colección `mesas` en Appwrite) sin que el acta deje de estar
/// correctamente guardada. Calculándolo aquí, la UI siempre refleja la
/// realidad aunque ese campo quede desactualizado.
EstadoMesa _estadoDesdeActas(List<Acta> actas) {
  final tieneAlcalde = actas.any((a) => a.tipo == TipoActa.alcalde);
  final tienePrefecto = actas.any((a) => a.tipo == TipoActa.prefecto);
  if (tieneAlcalde && tienePrefecto) return EstadoMesa.completa;
  if (tieneAlcalde || tienePrefecto) return EstadoMesa.parcial;
  return EstadoMesa.pendiente;
}

class RecintoDashboard extends ConsumerWidget {
  const RecintoDashboard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);
    if (user == null) return const LoadingScreen();

    final miRecintoAsync = ref.watch(miRecintoProvider(user.id));

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppTheme.recintoColor,
        title: const Text('Mi Recinto'),
        actions: [
          IconButton(
              icon: const Icon(Icons.logout),
              onPressed: () => ref.read(authProvider.notifier).logout()),
        ],
      ),
      body: miRecintoAsync.when(
        loading: () => const ShimmerList(),
        error: (e, _) => ErrorView(
            message: e.toString(),
            onRetry: () => ref.invalidate(miRecintoProvider(user.id))),
        data: (recinto) {
          // Se consultan las actas del recinto completo en una sola
          // llamada (actasByRecintoProvider ya existe y se usa en el
          // dashboard de votos) y se reparten por mesa en el cliente.
          // Esto evita depender de mesa.estado / recinto.mesasCompletas.
          final mesasAsync = ref.watch(mesasByRecintoProvider(recinto.id));
          final actasAsync = ref.watch(actasByRecintoProvider(recinto.id));

          return Column(children: [
            Container(
              width: double.infinity,
              color: AppTheme.recintoColor,
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(recinto.nombre,
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold)),
                    Text(recinto.parroquia,
                        style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.8))),
                    const Gap(8),
                    _HeaderProgreso(
                        mesasAsync: mesasAsync, actasAsync: actasAsync),
                  ]),
            ),
            Expanded(
              child: mesasAsync.when(
                loading: () => const ShimmerList(),
                error: (e, _) => ErrorView(message: e.toString()),
                data: (mesas) => actasAsync.when(
                  loading: () => const ShimmerList(),
                  error: (e, _) => ErrorView(message: e.toString()),
                  data: (actas) => mesas.isEmpty
                      ? const EmptyView(
                          title: 'Sin mesas',
                          subtitle: 'No hay mesas en este recinto',
                          icon: Icons.table_restaurant_outlined,
                        )
                      // más padding inferior para no quedar tapado por el FAB
                      : ListView.builder(
                          padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
                          itemCount: mesas.length,
                          itemBuilder: (_, i) {
                            final mesa = mesas[i];
                            final actasMesa = actas
                                .where((a) => a.mesaId == mesa.id)
                                .toList();
                            return _MesaCard(
                              mesa: mesa,
                              actas: actasMesa,
                              recintoId: recinto.id,
                            );
                          },
                        ),
                ),
              ),
            ),
          ]);
        },
      ),
      floatingActionButton: miRecintoAsync.maybeWhen(
        data: (recinto) => FloatingActionButton.extended(
          backgroundColor: AppTheme.recintoColor,
          foregroundColor: Colors.white,
          elevation: 6,
          highlightElevation: 10,
          icon: const Icon(Icons.person_add_outlined, color: Colors.white),
          label: const Text(
            'Nuevo veedor',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(
                builder: (_) => CrearVeedorScreen(recintoId: recinto.id)),
          ),
        ),
        orElse: () => null,
      ),
    );
  }
}

/// Barra de progreso del encabezado. Se calcula sumando las mesas cuyo
/// estado real (según las actas ya registradas) es "completa", en vez de
/// usar el contador `mesasCompletas` guardado en el documento del recinto.
class _HeaderProgreso extends StatelessWidget {
  final AsyncValue<List<Mesa>> mesasAsync;
  final AsyncValue<List<Acta>> actasAsync;

  const _HeaderProgreso({required this.mesasAsync, required this.actasAsync});

  @override
  Widget build(BuildContext context) {
    final mesas = mesasAsync.valueOrNull;
    final actas = actasAsync.valueOrNull;

    if (mesas == null || actas == null) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(3),
        child: LinearProgressIndicator(
          backgroundColor: Colors.white.withValues(alpha: 0.3),
          color: Colors.white,
          minHeight: 6,
        ),
      );
    }

    final total = mesas.length;
    final completas = mesas.where((m) {
      final actasMesa = actas.where((a) => a.mesaId == m.id).toList();
      return _estadoDesdeActas(actasMesa) == EstadoMesa.completa;
    }).length;
    final progreso = total == 0 ? 0.0 : completas / total;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        LinearProgressIndicator(
          value: progreso,
          backgroundColor: Colors.white.withValues(alpha: 0.3),
          color: Colors.white,
          minHeight: 6,
          borderRadius: BorderRadius.circular(3),
        ),
        const Gap(4),
        Text(
          '$completas/$total mesas completadas',
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.9),
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}

class _MesaCard extends ConsumerWidget {
  final Mesa mesa;
  final List<Acta> actas;
  final String recintoId;

  const _MesaCard({
    required this.mesa,
    required this.actas,
    required this.recintoId,
  });

  Color _color(EstadoMesa e) => switch (e) {
        EstadoMesa.completa => AppTheme.success,
        EstadoMesa.parcial => AppTheme.secondary,
        EstadoMesa.pendiente => Colors.grey,
      };

  String _label(EstadoMesa e) => switch (e) {
        EstadoMesa.completa => 'Completa',
        EstadoMesa.parcial => 'Parcial',
        EstadoMesa.pendiente => 'Pendiente',
      };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final estadoReal = _estadoDesdeActas(actas);

    Future<void> abrirActa(String tipo) async {
      await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => VeedorActaScreen(mesaId: mesa.id, tipo: tipo),
        ),
      );
      // Al volver de registrar/corregir, refrescar las actas y mesas del
      // recinto para que el badge de esta tarjeta y la barra de progreso
      // del encabezado se actualicen de inmediato.
      ref.invalidate(actasByRecintoProvider(recintoId));
      ref.invalidate(mesasByRecintoProvider(recintoId));
    }

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ExpansionTile(
        leading: Container(
            width: 12,
            height: 12,
            margin: const EdgeInsets.only(top: 4),
            decoration: BoxDecoration(
                shape: BoxShape.circle, color: _color(estadoReal))),
        title: Text('JRV ${mesa.numeroJrv}',
            style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(
            mesa.tieneVeedor
                ? 'Veedor: ${mesa.veedorNombre}'
                : 'Sin veedor asignado',
            style: TextStyle(
                color:
                    mesa.tieneVeedor ? Colors.grey.shade600 : AppTheme.warning,
                fontSize: 12,
                fontWeight:
                    mesa.tieneVeedor ? FontWeight.normal : FontWeight.w600)),
        trailing: Chip(
          label:
              Text(_label(estadoReal), style: const TextStyle(fontSize: 11)),
          backgroundColor: _color(estadoReal).withValues(alpha: 0.1),
          side: BorderSide(color: _color(estadoReal)),
          padding: EdgeInsets.zero,
        ),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            child: Column(children: [
              // Acta alcalde — el coordinador puede corregirla
              _ActaFilaCoord(
                label: 'Acta Alcalde',
                acta:
                    actas.where((a) => a.tipo == TipoActa.alcalde).firstOrNull,
                onTap: () => abrirActa('alcalde'),
              ),
              const Gap(6),
              _ActaFilaCoord(
                label: 'Acta Prefecto',
                acta: actas
                    .where((a) => a.tipo == TipoActa.prefecto)
                    .firstOrNull,
                onTap: () => abrirActa('prefecto'),
              ),
            ]),
          ),
        ],
      ),
    );
  }
}

class _ActaFilaCoord extends StatelessWidget {
  final String label;
  final Acta? acta;
  final VoidCallback onTap;
  const _ActaFilaCoord(
      {required this.label, required this.acta, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final registrada = acta != null;
    return ListTile(
      dense: true,
      contentPadding: EdgeInsets.zero,
      leading: Icon(
        registrada ? Icons.check_circle : Icons.radio_button_unchecked,
        color: registrada ? AppTheme.success : Colors.grey,
      ),
      title: Text(label),
      subtitle: registrada
          ? Text(
              'GPS: ${acta!.latitud?.toStringAsFixed(4) ?? "N/A"}, ${acta!.longitud?.toStringAsFixed(4) ?? "N/A"}',
              style: const TextStyle(fontSize: 10))
          : const Text('Sin registrar', style: TextStyle(fontSize: 11)),
      trailing: TextButton(
        onPressed: onTap,
        child: Text(registrada ? 'Corregir' : 'Registrar'),
      ),
    );
  }
}

          
================================================
📄 ARCHIVO: lib\presentation\shared\widgets\app_states.dart
================================================

import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:shimmer/shimmer.dart';
import 'package:control_electoral/core/theme/app_theme.dart';

// ── Loading con shimmer (reemplaza pantallas en blanco) ───────────────────
class ShimmerList extends StatelessWidget {
  final int itemCount;
  const ShimmerList({super.key, this.itemCount = 5});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: ListView.builder(
        itemCount: itemCount,
        padding: const EdgeInsets.all(16),
        itemBuilder: (_, __) => Container(
          margin: const EdgeInsets.only(bottom: 12),
          height: 72,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }
}

// ── Error con botón de reintentar ─────────────────────────────────────────
class ErrorView extends StatelessWidget {
  final String message;
  final VoidCallback? onRetry;

  const ErrorView({super.key, required this.message, this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline, size: 56, color: AppTheme.errorColor),
            const Gap(16),
            Text(
              'Algo salió mal',
              style: Theme.of(context)
                  .textTheme
                  .titleLarge
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            const Gap(8),
            Text(
              message,
              textAlign: TextAlign.center,
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(color: Colors.grey.shade600),
            ),
            if (onRetry != null) ...[
              const Gap(24),
              OutlinedButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh),
                label: const Text('Reintentar'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// ── Estado vacío ──────────────────────────────────────────────────────────
class EmptyView extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Widget? action;

  const EmptyView({
    super.key,
    required this.title,
    required this.subtitle,
    this.icon = Icons.inbox_outlined,
    this.action,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 64, color: Colors.grey.shade400),
            const Gap(16),
            Text(
              title,
              style: Theme.of(context).textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
            const Gap(8),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey.shade600),
            ),
            if (action != null) ...[const Gap(24), action!],
          ],
        ),
      ),
    );
  }
}

// ── Pantalla de carga inicial ─────────────────────────────────────────────
class LoadingScreen extends StatelessWidget {
  const LoadingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(color: AppTheme.primary),
            Gap(16),
            Text('Cargando...'),
          ],
        ),
      ),
    );
  }
}

          
================================================
📄 ARCHIVO: lib\presentation\shared\widgets\blocking_alert.dart
================================================

import 'package:flutter/material.dart';
import 'package:control_electoral/core/theme/app_theme.dart';

/// Diálogo bloqueante para errores críticos que impiden continuar el flujo
/// (GPS denegado, GPS desactivado, foto rechazada repetidamente, etc).
/// A diferencia de un SnackBar, exige interacción explícita del usuario
/// y puede ofrecer una acción secundaria (ej. abrir Configuración).
class BlockingAlert {
  static Future<void> show(
    BuildContext context, {
    required String title,
    required String message,
    IconData icon = Icons.warning_amber_rounded,
    Color color = AppTheme.errorColor,
    String confirmLabel = 'Entendido',
    VoidCallback? onConfirm,
    String? secondaryLabel,
    VoidCallback? onSecondary,
  }) {
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        icon: Icon(icon, color: color, size: 32),
        title: Text(title),
        content: Text(message),
        actions: [
          if (secondaryLabel != null)
            TextButton(
              onPressed: () {
                Navigator.of(ctx).pop();
                onSecondary?.call();
              },
              child: Text(secondaryLabel),
            ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: color),
            onPressed: () {
              Navigator.of(ctx).pop();
              onConfirm?.call();
            },
            child: Text(confirmLabel),
          ),
        ],
      ),
    );
  }
}

          
================================================
📄 ARCHIVO: lib\presentation\veedor\veedor_acta_screen.dart
================================================

import 'dart:io';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:control_electoral/core/theme/app_theme.dart';
import 'package:control_electoral/core/utils/gps_helper.dart';
import 'package:control_electoral/domain/entities/acta.dart';
import 'package:control_electoral/domain/entities/organizacion_politica.dart';
import 'package:control_electoral/providers/actas_provider.dart';
import 'package:control_electoral/providers/auth_provider.dart';
import 'package:control_electoral/providers/organizaciones_provider.dart';
import 'package:control_electoral/providers/providers.dart';
import 'package:control_electoral/presentation/shared/widgets/app_states.dart';
import 'package:control_electoral/core/errors/exceptions.dart';
import 'package:control_electoral/presentation/shared/widgets/blocking_alert.dart';

class VeedorActaScreen extends ConsumerStatefulWidget {
  final String mesaId;
  final String tipo;
  const VeedorActaScreen({super.key, required this.mesaId, required this.tipo});

  @override
  ConsumerState<VeedorActaScreen> createState() => _VeedorActaScreenState();
}

class _VeedorActaScreenState extends ConsumerState<VeedorActaScreen> {
  final _formKey = GlobalKey<FormState>();
  final _sufragantesCtrl = TextEditingController();
  final _nulosCtrl = TextEditingController();
  final _blancosCtrl = TextEditingController();
  final Map<String, TextEditingController> _votosControllers = {};

  File? _fotoFile;
  bool _isLoading = false;
  bool _validandoFoto = false;
  String? _errorFoto;
  double? _latitud;
  double? _longitud;
  String _totalCalculado = '0';
  Acta? _actaExistente;
  bool _modoEdicion = false;

  TipoActa get _tipoActa =>
      widget.tipo == 'alcalde' ? TipoActa.alcalde : TipoActa.prefecto;

  @override
  void initState() {
    super.initState();
    _sufragantesCtrl.addListener(_recalcularTotal);
    _nulosCtrl.addListener(_recalcularTotal);
    _blancosCtrl.addListener(_recalcularTotal);
    _cargarActaExistente();
  }

  Future<void> _cargarActaExistente() async {
    final repo = ref.read(actasRepositoryProvider);
    final acta = await repo.getActaByMesaTipo(widget.mesaId, _tipoActa);
    if (acta != null && mounted) {
      setState(() {
        _actaExistente = acta;
        _modoEdicion = true;
        _sufragantesCtrl.text = acta.totalSufragantes.toString();
        _nulosCtrl.text = acta.votosNulos.toString();
        _blancosCtrl.text = acta.votosBlancos.toString();
        _latitud = acta.latitud;
        _longitud = acta.longitud;
      });
    }
  }

  void _recalcularTotal() {
    final nulos = int.tryParse(_nulosCtrl.text) ?? 0;
    final blancos = int.tryParse(_blancosCtrl.text) ?? 0;
    int candidatos = 0;
    for (final ctrl in _votosControllers.values) {
      candidatos += int.tryParse(ctrl.text) ?? 0;
    }
    setState(() => _totalCalculado = (nulos + blancos + candidatos).toString());
  }

  void _initControllers(List<OrganizacionPolitica> orgs) {
    if (_votosControllers.isNotEmpty) return;
    for (final org in orgs) {
      final ctrl = TextEditingController();
      // Si hay acta existente, precargar votos
      if (_actaExistente != null) {
        final voto = _actaExistente!.votosDetalle
            .where((v) => v.organizacionId == org.id)
            .firstOrNull;
        ctrl.text = voto?.votos.toString() ?? '0';
      } else {
        ctrl.text = '0';
      }
      ctrl.addListener(_recalcularTotal);
      _votosControllers[org.id] = ctrl;
    }
    _recalcularTotal();
  }

  Future<void> _tomarFoto() async {
    final cameras = await availableCameras();
    if (!mounted) return;
    final foto = await Navigator.push<File>(
      context,
      MaterialPageRoute(
        builder: (_) => _CameraScreen(cameras: cameras),
      ),
    );
    if (foto == null) return;

    setState(() {
      _validandoFoto = true;
      _errorFoto = null;
    });

    // Validar nitidez
    final bytes = await foto.readAsBytes();
    final nitidezUC = ref.read(validarNitidezUseCaseProvider);
    final result = await nitidezUC(bytes);

    if (!mounted) return;

    if (!result.esNitida) {
      setState(() {
        _validandoFoto = false;
        _errorFoto = result.failure?.message ?? 'Foto borrosa';
        _fotoFile = null;
      });
      await BlockingAlert.show(
        context,
        title: 'Foto rechazada',
        message: result.failure?.message ??
            'La foto está borrosa. Tómala nuevamente con buena iluminación '
                'y sin mover el dispositivo.',
        icon: Icons.image_not_supported_outlined,
        confirmLabel: 'Reintentar',
        onConfirm: _tomarFoto,
      );
      return;
    }

    // Obtener GPS al mismo tiempo que se toma la foto
    try {
      final pos = await GpsHelper.getCurrentPosition();
      setState(() {
        _latitud = pos.latitude;
        _longitud = pos.longitude;
      });
    } on LocationPermissionDeniedException {
      setState(() {
        _validandoFoto = false;
        _fotoFile = null;
        _errorFoto = null;
      });
      if (!mounted) return;
      await BlockingAlert.show(
        context,
        title: 'Permiso de ubicación requerido',
        message: 'No puedes registrar el acta sin otorgar el permiso de GPS. '
            'Actívalo en la configuración de la aplicación para continuar.',
        icon: Icons.location_off_outlined,
        confirmLabel: 'Cerrar',
        secondaryLabel: 'Abrir configuración',
        onSecondary: () => GpsHelper.openSettings(),
      );
      return;
    } on LocationException catch (e) {
      setState(() {
        _validandoFoto = false;
        _fotoFile = null;
        _errorFoto = null;
      });
      if (!mounted) return;
      await BlockingAlert.show(
        context,
        title: 'GPS desactivado',
        message:
            '${e.message} No es posible continuar sin activar la ubicación.',
        icon: Icons.location_disabled_outlined,
        confirmLabel: 'Cerrar',
        secondaryLabel: 'Activar GPS',
        onSecondary: () => GpsHelper.openLocationSettings(),
      );
      return;
    } catch (e) {
      setState(() {
        _validandoFoto = false;
        _fotoFile = null;
        _errorFoto = null;
      });
      if (!mounted) return;
      await BlockingAlert.show(
        context,
        title: 'Error de ubicación',
        message: 'No se pudo obtener tu ubicación: $e',
        icon: Icons.error_outline,
      );
      return;
    }

    setState(() {
      _fotoFile = foto;
      _validandoFoto = false;
    });
  }

  Future<void> _guardar(List<OrganizacionPolitica> orgs) async {
    if (!_formKey.currentState!.validate()) return;

    if (_fotoFile == null && !_modoEdicion) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Debes fotografiar el acta antes de guardar'),
          backgroundColor: AppTheme.errorColor,
        ),
      );
      return;
    }

    final sufragantes = int.tryParse(_sufragantesCtrl.text) ?? 0;
    final nulos = int.tryParse(_nulosCtrl.text) ?? 0;
    final blancos = int.tryParse(_blancosCtrl.text) ?? 0;

    final votosDetalle = orgs.map((org) {
      final votos = int.tryParse(_votosControllers[org.id]?.text ?? '0') ?? 0;
      return VotoOrganizacion(
        organizacionId: org.id,
        nombreOrganizacion: org.nombre,
        votos: votos,
      );
    }).toList();

    // Validar con use case
    final validador = ref.read(validarVotosUseCaseProvider);
    final error = validador(
      totalSufragantes: sufragantes,
      votosNulos: nulos,
      votosBlancos: blancos,
      votosDetalle: votosDetalle,
    );

    if (error != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text(error.message), backgroundColor: AppTheme.errorColor),
      );
      return;
    }

    setState(() => _isLoading = true);

    final user = ref.read(currentUserProvider);

    if (_modoEdicion && _actaExistente != null) {
      // MODO EDICIÓN
      final actaActualizada = Acta(
        id: _actaExistente!.id,
        mesaId: widget.mesaId,
        tipo: _tipoActa,
        totalSufragantes: sufragantes,
        votosNulos: nulos,
        votosBlancos: blancos,
        votosDetalle: votosDetalle,
        fotoFileId: _actaExistente!.fotoFileId,
        latitud: _latitud ?? _actaExistente!.latitud,
        longitud: _longitud ?? _actaExistente!.longitud,
        registradaPor: user?.id ?? '',
        estado: EstadoActa.corregida,
        syncPendiente: false,
      );
      try {
        await ref.read(actasRepositoryProvider).updateActa(
              actaActualizada,
              nuevaFoto: _fotoFile,
            );
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Acta corregida exitosamente'),
              backgroundColor: AppTheme.success,
            ),
          );
          ref.invalidate(actasByMesaProvider(widget.mesaId));
          Navigator.pop(context);
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
                content: Text('Error: $e'),
                backgroundColor: AppTheme.errorColor),
          );
        }
      }
    } else {
      // MODO CREACIÓN
      final uc = ref.read(registrarActaUseCaseProvider);
      final result = await uc(
        mesaId: widget.mesaId,
        tipo: _tipoActa,
        totalSufragantes: sufragantes,
        votosNulos: nulos,
        votosBlancos: blancos,
        votosDetalle: votosDetalle,
        fotoFile: _fotoFile!,
        latitud: _latitud ?? 0.0,
        longitud: _longitud ?? 0.0,
        registradaPor: user?.id ?? '',
      );

      if (mounted) {
        if (result.failure != null && result.acta?.syncPendiente == false) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
                content: Text(result.failure!.message),
                backgroundColor: AppTheme.errorColor),
          );
        } else {
          final msg = result.acta?.syncPendiente == true
              ? 'Acta guardada localmente. Se sincronizará al recuperar conexión.'
              : 'Acta registrada exitosamente';
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(msg), backgroundColor: AppTheme.success),
          );
          ref.invalidate(actasByMesaProvider(widget.mesaId));
          Navigator.pop(context);
        }
      }
    }

    setState(() => _isLoading = false);
  }

  @override
  void dispose() {
    _sufragantesCtrl.dispose();
    _nulosCtrl.dispose();
    _blancosCtrl.dispose();
    for (final c in _votosControllers.values) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final orgAsync = ref.watch(organizacionesProvider);
    final titulo =
        _tipoActa == TipoActa.alcalde ? 'Acta Alcalde' : 'Acta Prefecto';

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppTheme.veedorColor,
        title: Text(_modoEdicion ? 'Corregir $titulo' : 'Registrar $titulo'),
      ),
      body: orgAsync.when(
        loading: () => const LoadingScreen(),
        error: (e, _) => ErrorView(
          message: e.toString(),
          onRetry: () => ref.invalidate(organizacionesProvider),
        ),
        data: (orgs) {
          _initControllers(orgs);
          return Form(
            key: _formKey,
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                if (_modoEdicion)
                  Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppTheme.warning.withValues(alpha: 0.1),
                      border: Border.all(color: AppTheme.warning),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Row(children: [
                      Icon(Icons.edit, color: AppTheme.warning, size: 18),
                      Gap(8),
                      Expanded(
                          child: Text(
                              'Modo corrección — el acta ya fue registrada')),
                    ]),
                  ),

                // ── Total sufragantes ──────────────────────────────────
                const _SectionTitle('Totales'),
                const Gap(8),
                _CampoVotos(
                  label: 'Total de sufragantes',
                  controller: _sufragantesCtrl,
                  icon: Icons.people_outline,
                ),
                const Gap(10),
                _CampoVotos(
                  label: 'Votos nulos',
                  controller: _nulosCtrl,
                  icon: Icons.cancel_outlined,
                ),
                const Gap(10),
                _CampoVotos(
                  label: 'Votos en blanco',
                  controller: _blancosCtrl,
                  icon: Icons.check_box_outline_blank,
                ),
                const Gap(20),

                // ── Votos por organización ─────────────────────────────
                _SectionTitle(
                  _tipoActa == TipoActa.alcalde
                      ? 'Votos por candidato a Alcalde'
                      : 'Votos por candidato a Prefecto',
                ),
                const Gap(8),
                ...orgs.map((org) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: _CampoVotosOrg(
                        org: org,
                        tipo: _tipoActa,
                        controller: _votosControllers[org.id]!,
                      ),
                    )),
                const Gap(12),

                // ── Indicador de total calculado ───────────────────────
                _TotalIndicador(
                  totalCalculado: _totalCalculado,
                  totalSufragantes: _sufragantesCtrl.text,
                ),
                const Gap(20),

                // ── Foto del acta ──────────────────────────────────────
                const _SectionTitle('Foto del acta'),
                const Gap(8),
                _FotoWidget(
                  fotoFile: _fotoFile,
                  validando: _validandoFoto,
                  error: _errorFoto,
                  tieneActaConFoto:
                      _modoEdicion && _actaExistente?.tieneFoto == true,
                  latitud: _latitud,
                  longitud: _longitud,
                  onTomarFoto: _tomarFoto,
                ),
                const Gap(32),

                // ── Botón guardar ──────────────────────────────────────
                ElevatedButton.icon(
                  onPressed: _isLoading ? null : () => _guardar(orgs),
                  icon: _isLoading
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                              color: Colors.white, strokeWidth: 2),
                        )
                      : const Icon(Icons.save_outlined),
                  label: Text(
                      _modoEdicion ? 'Guardar corrección' : 'Registrar acta'),
                ),
                const Gap(24),
              ],
            ),
          );
        },
      ),
    );
  }
}

// ── Widgets auxiliares ────────────────────────────────────────────────────

class _SectionTitle extends StatelessWidget {
  final String text;
  const _SectionTitle(this.text);
  @override
  Widget build(BuildContext context) => Text(
        text,
        style: Theme.of(context)
            .textTheme
            .titleMedium
            ?.copyWith(fontWeight: FontWeight.bold, color: AppTheme.primary),
      );
}

class _CampoVotos extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final IconData icon;
  const _CampoVotos(
      {required this.label, required this.controller, required this.icon});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: TextInputType.number,
      inputFormatters: [
        FilteringTextInputFormatter.digitsOnly,
        LengthLimitingTextInputFormatter(5),
      ],
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
      ),
      validator: (v) {
        if (v == null || v.isEmpty) return 'Requerido';
        final n = int.tryParse(v);
        if (n == null || n < 0) return 'Número válido ≥ 0';
        return null;
      },
    );
  }
}

class _CampoVotosOrg extends StatelessWidget {
  final OrganizacionPolitica org;
  final TipoActa tipo;
  final TextEditingController controller;
  const _CampoVotosOrg(
      {required this.org, required this.tipo, required this.controller});

  @override
  Widget build(BuildContext context) {
    final candidato =
        tipo == TipoActa.alcalde ? org.candidatoAlcalde : org.candidatoPrefecto;
    return TextFormField(
      controller: controller,
      keyboardType: TextInputType.number,
      inputFormatters: [
        FilteringTextInputFormatter.digitsOnly,
        LengthLimitingTextInputFormatter(5),
      ],
      decoration: InputDecoration(
        labelText: 'Lista ${org.numeroLista} — ${org.nombre}',
        helperText: candidato.isNotEmpty ? 'Candidato: $candidato' : null,
        prefixIcon: const Icon(Icons.how_to_vote_outlined),
      ),
      validator: (v) {
        if (v == null || v.isEmpty) return 'Requerido';
        final n = int.tryParse(v);
        if (n == null || n < 0) return 'Número válido ≥ 0';
        return null;
      },
    );
  }
}

class _TotalIndicador extends StatelessWidget {
  final String totalCalculado;
  final String totalSufragantes;
  const _TotalIndicador(
      {required this.totalCalculado, required this.totalSufragantes});

  @override
  Widget build(BuildContext context) {
    final calc = int.tryParse(totalCalculado) ?? 0;
    final sufr = int.tryParse(totalSufragantes) ?? 0;
    final ok = sufr > 0 && calc <= sufr;
    final color = calc == 0
        ? Colors.grey
        : ok
            ? AppTheme.success
            : AppTheme.errorColor;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        border: Border.all(color: color),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(children: [
        Icon(ok && calc > 0 ? Icons.check_circle : Icons.info_outline,
            color: color),
        const Gap(10),
        Expanded(
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Total calculado: $totalCalculado',
                style: TextStyle(
                    fontWeight: FontWeight.bold, color: color, fontSize: 15)),
            if (sufr > 0)
              Text('Sufragantes: $sufr — Diferencia: ${sufr - calc}',
                  style: TextStyle(color: color, fontSize: 12)),
          ]),
        ),
      ]),
    );
  }
}

class _FotoWidget extends StatelessWidget {
  final File? fotoFile;
  final bool validando;
  final String? error;
  final bool tieneActaConFoto;
  final double? latitud;
  final double? longitud;
  final VoidCallback onTomarFoto;

  const _FotoWidget({
    required this.fotoFile,
    required this.validando,
    required this.error,
    required this.tieneActaConFoto,
    required this.latitud,
    required this.longitud,
    required this.onTomarFoto,
  });

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      if (validando)
        const Center(
            child: Column(children: [
          CircularProgressIndicator(),
          Gap(8),
          Text('Validando nitidez de la foto...'),
        ]))
      else if (fotoFile != null) ...[
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Image.file(fotoFile!,
              height: 200, width: double.infinity, fit: BoxFit.cover),
        ),
        const Gap(8),
        if (latitud != null && longitud != null)
          Row(children: [
            const Icon(Icons.location_on, size: 14, color: AppTheme.success),
            const Gap(4),
            Text(
              'GPS: ${latitud!.toStringAsFixed(5)}, ${longitud!.toStringAsFixed(5)}',
              style: const TextStyle(fontSize: 11, color: AppTheme.success),
            ),
          ]),
        TextButton.icon(
          onPressed: onTomarFoto,
          icon: const Icon(Icons.camera_alt_outlined),
          label: const Text('Tomar otra foto'),
        ),
      ] else if (error != null) ...[
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppTheme.errorColor.withValues(alpha: 0.08),
            border: Border.all(color: AppTheme.errorColor),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(children: [
            const Icon(Icons.warning_amber, color: AppTheme.errorColor),
            const Gap(8),
            Expanded(
                child: Text(error!,
                    style: const TextStyle(color: AppTheme.errorColor))),
          ]),
        ),
        const Gap(8),
        OutlinedButton.icon(
          onPressed: onTomarFoto,
          icon: const Icon(Icons.camera_alt_outlined),
          label: const Text('Tomar foto nuevamente'),
        ),
      ] else ...[
        if (tieneActaConFoto)
          const Text('El acta ya tiene una foto. Puedes reemplazarla.',
              style: TextStyle(color: Colors.grey)),
        const Gap(8),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            onPressed: onTomarFoto,
            icon: const Icon(Icons.camera_alt_outlined),
            label:
                Text(tieneActaConFoto ? 'Reemplazar foto' : 'Fotografiar acta'),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
          ),
        ),
      ],
    ]);
  }
}

// ── Pantalla de cámara ────────────────────────────────────────────────────

class _CameraScreen extends StatefulWidget {
  final List<CameraDescription> cameras;
  const _CameraScreen({required this.cameras});

  @override
  State<_CameraScreen> createState() => _CameraScreenState();
}

class _CameraScreenState extends State<_CameraScreen> {
  late CameraController _controller;
  bool _ready = false;
  bool _taking = false;

  @override
  void initState() {
    super.initState();
    _initCamera();
  }

  Future<void> _initCamera() async {
    _controller = CameraController(
      widget.cameras.first,
      ResolutionPreset.medium,
      enableAudio: false,
    );
    await _controller.initialize();
    if (mounted) setState(() => _ready = true);
  }

  Future<void> _capturar() async {
    if (!_controller.value.isInitialized || _taking) return;
    setState(() => _taking = true);
    final xfile = await _controller.takePicture();
    if (mounted) Navigator.pop(context, File(xfile.path));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text('Fotografiar acta',
            style: TextStyle(color: Colors.white)),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: _ready
          ? Stack(children: [
              Center(child: CameraPreview(_controller)),
              Positioned(
                bottom: 40,
                left: 0,
                right: 0,
                child: Center(
                  child: GestureDetector(
                    onTap: _capturar,
                    child: Container(
                      width: 72,
                      height: 72,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white,
                        border:
                            Border.all(color: Colors.grey.shade400, width: 4),
                      ),
                      child: _taking
                          ? const Padding(
                              padding: EdgeInsets.all(16),
                              child: CircularProgressIndicator(strokeWidth: 3),
                            )
                          : const Icon(Icons.camera_alt,
                              size: 32, color: Colors.black87),
                    ),
                  ),
                ),
              ),
              const Positioned(
                top: 16,
                left: 0,
                right: 0,
                child: Center(
                  child: Text(
                    'Asegúrate de que el acta sea legible y esté bien iluminada',
                    style: TextStyle(color: Colors.white70, fontSize: 12),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ])
          : const Center(child: CircularProgressIndicator(color: Colors.white)),
    );
  }
}


          
================================================
📄 ARCHIVO: lib\presentation\veedor\veedor_dashboard.dart
================================================

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:gap/gap.dart';
import 'package:control_electoral/core/theme/app_theme.dart';
import 'package:control_electoral/domain/entities/acta.dart';
import 'package:control_electoral/domain/entities/mesa.dart';
import 'package:control_electoral/providers/auth_provider.dart';
import 'package:control_electoral/providers/mesas_provider.dart';
import 'package:control_electoral/providers/actas_provider.dart';
import 'package:control_electoral/providers/sync_provider.dart';
import 'package:control_electoral/presentation/shared/widgets/app_states.dart';

class VeedorDashboard extends ConsumerWidget {
  const VeedorDashboard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);
    if (user == null) return const LoadingScreen();

    final mesasAsync = ref.watch(mesasByVeedorProvider(user.id));
    final pendingAsync = ref.watch(pendingSyncCountProvider);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppTheme.veedorColor,
        title: const Text('Mis Mesas'),
        actions: [
          pendingAsync.when(
            data: (count) => count > 0
                ? Badge(
                    label: Text('$count'),
                    child: IconButton(
                      icon: const Icon(Icons.sync),
                      tooltip: '$count actas pendientes de sync',
                      onPressed: () =>
                          ref.read(syncNotifierProvider.notifier).sync(),
                    ),
                  )
                : const SizedBox.shrink(),
            loading: () => const SizedBox.shrink(),
            error: (_, __) => const SizedBox.shrink(),
          ),
          IconButton(
              icon: const Icon(Icons.logout),
              onPressed: () => ref.read(authProvider.notifier).logout()),
        ],
      ),
      body: Column(children: [
        Container(
          width: double.infinity,
          color: AppTheme.veedorColor,
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('${user.nombres} ${user.apellidos}',
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold)),
            Text('Veedor de Mesa',
                style: TextStyle(color: Colors.white.withValues(alpha: 0.8))),
          ]),
        ),
        Expanded(
          child: mesasAsync.when(
            loading: () => const ShimmerList(),
            error: (e, _) => ErrorView(
                message: e.toString(),
                onRetry: () => ref.invalidate(mesasByVeedorProvider(user.id))),
            data: (mesas) => mesas.isEmpty
                ? const EmptyView(
                    title: 'Sin mesas asignadas',
                    subtitle: 'Tu coordinador de recinto te asignará mesas',
                    icon: Icons.table_restaurant_outlined)
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: mesas.length,
                    itemBuilder: (_, i) => _VeedorMesaCard(mesa: mesas[i])),
          ),
        ),
      ]),
    );
  }
}

class _VeedorMesaCard extends ConsumerWidget {
  final Mesa mesa;
  const _VeedorMesaCard({required this.mesa});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final actasAsync = ref.watch(actasByMesaProvider(mesa.id));

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('JRV ${mesa.numeroJrv}',
              style:
                  const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const Gap(12),
          actasAsync.when(
            loading: () => const LinearProgressIndicator(),
            error: (_, __) => const SizedBox.shrink(),
            data: (actas) {
              final actaAlcalde =
                  actas.where((a) => a.tipo == TipoActa.alcalde).firstOrNull;
              final actaPrefecto =
                  actas.where((a) => a.tipo == TipoActa.prefecto).firstOrNull;
              return Column(children: [
                _ActaBoton(
                  label: 'Acta Alcalde',
                  acta: actaAlcalde,
                  onTap: () => context.go('/veedor/acta/${mesa.id}/alcalde'),
                ),
                const Gap(8),
                _ActaBoton(
                  label: 'Acta Prefecto',
                  acta: actaPrefecto,
                  onTap: () => context.go('/veedor/acta/${mesa.id}/prefecto'),
                ),
              ]);
            },
          ),
        ]),
      ),
    );
  }
}

/// Botón de acta para el veedor. SIEMPRE es tocable: si el acta ya está
/// registrada, permite entrar a corregirla (la pantalla de destino,
/// VeedorActaScreen, ya soporta modo edición precargando los datos).
/// Antes este botón se deshabilitaba (`onPressed: null`) apenas el acta
/// quedaba registrada, lo cual impedía cualquier corrección posterior.
class _ActaBoton extends StatelessWidget {
  final String label;
  final Acta? acta;
  final VoidCallback onTap;
  const _ActaBoton(
      {required this.label, required this.acta, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final registrada = acta != null;

    return SizedBox(
      width: double.infinity,
      child: OutlinedButton.icon(
        onPressed: onTap,
        icon: Icon(
          registrada ? Icons.edit_outlined : Icons.add_circle_outline,
          color: registrada ? AppTheme.success : AppTheme.veedorColor,
        ),
        label: Text(registrada ? 'Corregir $label ✓' : 'Registrar $label'),
        style: OutlinedButton.styleFrom(
          foregroundColor:
              registrada ? AppTheme.success : AppTheme.veedorColor,
          side: BorderSide(
            color: registrada ? AppTheme.success : AppTheme.veedorColor,
            width: registrada ? 1.5 : 1,
          ),
          padding: const EdgeInsets.symmetric(vertical: 12),
        ),
      ),
    );
  }
}

          
================================================
📄 ARCHIVO: lib\providers\actas_provider.dart
================================================

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:control_electoral/domain/entities/acta.dart';
import 'package:control_electoral/domain/repositories/actas_repository.dart';
import 'package:control_electoral/providers/providers.dart';

final actasByMesaProvider = FutureProvider.family<List<Acta>, String>(
  (ref, mesaId) => ref.read(actasRepositoryProvider).getActasByMesa(mesaId),
);

final actasByRecintoProvider = FutureProvider.family<List<Acta>, String>(
  (ref, recintoId) =>
      ref.read(actasRepositoryProvider).getActasByRecinto(recintoId),
);

// Exponer repositorio directamente para uso en pantallas
final actasRepositoryProvider2 = Provider<ActasRepository>(
  (ref) => ref.read(actasRepositoryProvider),
);

          
================================================
📄 ARCHIVO: lib\providers\auth_provider.dart
================================================

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:control_electoral/domain/entities/user_profile.dart';
import 'package:control_electoral/domain/usecases/login_usecase.dart';
import 'package:control_electoral/providers/providers.dart';

// Estado de autenticación con todos los casos posibles
sealed class AuthState {
  const AuthState();
}

class AuthInitial extends AuthState {
  const AuthInitial();
}

class AuthLoading extends AuthState {
  const AuthLoading();
}

class AuthAuthenticated extends AuthState {
  final UserProfile user;
  const AuthAuthenticated(this.user);
}

class AuthMustChangePassword extends AuthState {
  final UserProfile user;
  final String? currentPassword;
  const AuthMustChangePassword(this.user, {this.currentPassword});
}

class AuthError extends AuthState {
  final String message;
  const AuthError(this.message);
}

class AuthUnauthenticated extends AuthState {
  const AuthUnauthenticated();
}

// Notifier que gestiona todo el ciclo de autenticación
class AuthNotifier extends StateNotifier<AuthState> {
  final Ref _ref;

  AuthNotifier(this._ref) : super(const AuthInitial()) {
    _checkCurrentSession();
  }

  // Al iniciar la app, verificar si hay sesión activa
  Future<void> _checkCurrentSession() async {
    state = const AuthLoading();
    try {
      final repo = _ref.read(authRepositoryProvider);
      final user = await repo.getCurrentUser();
      if (user == null) {
        state = const AuthUnauthenticated();
      } else if (user.mustChangePassword) {
        state = AuthMustChangePassword(user);
      } else {
        state = AuthAuthenticated(user);
      }
    } catch (_) {
      state = const AuthUnauthenticated();
    }
  }

  Future<void> login(String cedula, String password) async {
    state = const AuthLoading();

    final useCase = _ref.read(loginUseCaseProvider);
    final result = await useCase(cedula, password);

    switch (result) {
      case LoginSuccess(:final user):
        state = AuthAuthenticated(user);
      case LoginMustChangePassword(:final user):
        state = AuthMustChangePassword(user, currentPassword: password);
      case LoginError(:final failure):
        state = AuthError(failure.message);
    }
  }

  Future<void> logout() async {
    state = const AuthLoading();
    try {
      final repo = _ref.read(authRepositoryProvider);
      await repo.logout();
      state = const AuthUnauthenticated();
    } catch (_) {
      state = const AuthUnauthenticated();
    }
  }

  Future<void> onPasswordChanged() async {
    // Después del cambio de contraseña, recargar el usuario actualizado
    final repo = _ref.read(authRepositoryProvider);
    final user = await repo.getCurrentUser();
    if (user != null) {
      state = AuthAuthenticated(user);
    } else {
      state = const AuthUnauthenticated();
    }
  }
}

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>(
  (ref) => AuthNotifier(ref),
);

// Provider del usuario actual (null si no autenticado)
final currentUserProvider = Provider<UserProfile?>((ref) {
  final authState = ref.watch(authProvider);
  return switch (authState) {
    AuthAuthenticated(:final user) => user,
    AuthMustChangePassword(:final user) => user,
    _ => null,
  };
});


          
================================================
📄 ARCHIVO: lib\providers\mesas_provider.dart
================================================

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:control_electoral/domain/entities/mesa.dart';
import 'package:control_electoral/providers/providers.dart';

final mesasByRecintoProvider = FutureProvider.family<List<Mesa>, String>(
  (ref, recintoId) =>
      ref.read(mesasRepositoryProvider).getMesasByRecinto(recintoId),
);

// Alias para uso en ProvincialRecintoDetalle
final mesasByRecintoDetalleProvider = FutureProvider.family<List<Mesa>, String>(
  (ref, recintoId) =>
      ref.read(mesasRepositoryProvider).getMesasByRecinto(recintoId),
);

final mesasByVeedorProvider = FutureProvider.family<List<Mesa>, String>(
  (ref, veedorId) =>
      ref.read(mesasRepositoryProvider).getMesasByVeedor(veedorId),
);

          
================================================
📄 ARCHIVO: lib\providers\organizaciones_provider.dart
================================================

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:control_electoral/domain/entities/organizacion_politica.dart';
import 'package:control_electoral/providers/providers.dart';

final organizacionesProvider = FutureProvider<List<OrganizacionPolitica>>(
  (ref) => ref.read(organizacionesRepositoryProvider).getOrganizaciones(),
);

          
================================================
📄 ARCHIVO: lib\providers\providers.dart
================================================

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:control_electoral/data/datasources/auth_datasource.dart';
import 'package:control_electoral/data/datasources/actas_datasource.dart';
import 'package:control_electoral/data/datasources/appwrite_mesas_datasource.dart';
import 'package:control_electoral/data/datasources/appwrite_recintos_datasource.dart';
import 'package:control_electoral/data/datasources/local_db_datasource.dart';
import 'package:control_electoral/data/datasources/organizaciones_datasource.dart';
import 'package:control_electoral/data/repositories/auth_repository_impl.dart';
import 'package:control_electoral/data/repositories/actas_repository_impl.dart';
import 'package:control_electoral/data/repositories/mesas_repository_impl.dart';
import 'package:control_electoral/data/repositories/recintos_repository_impl.dart';
import 'package:control_electoral/data/repositories/users_repository_impl.dart';
import 'package:control_electoral/data/repositories/organizaciones_repository_impl.dart';
import 'package:control_electoral/domain/repositories/auth_repository.dart';
import 'package:control_electoral/domain/repositories/actas_repository.dart';
import 'package:control_electoral/domain/repositories/mesas_repository.dart';
import 'package:control_electoral/domain/repositories/recintos_repository.dart';
import 'package:control_electoral/domain/repositories/users_repository.dart';
import 'package:control_electoral/domain/repositories/organizaciones_repository.dart';
import 'package:control_electoral/domain/usecases/login_usecase.dart';
import 'package:control_electoral/domain/usecases/change_password_usecase.dart';
import 'package:control_electoral/domain/usecases/registrar_acta_usecase.dart';
import 'package:control_electoral/domain/usecases/validar_nitidez_usecase.dart';
import 'package:control_electoral/domain/usecases/validar_votos_usecase.dart';
import 'package:control_electoral/domain/usecases/sync_offline_usecase.dart';
import 'package:control_electoral/domain/usecases/crear_usuario_usecase.dart';

// ── Datasources ──────────────────────────────────────────────────────────
final authDatasourceProvider         = Provider((_) => AuthDatasource());
final actasDatasourceProvider        = Provider((_) => ActasDatasource());
final mesasDatasourceProvider        = Provider((_) => AppwriteMesasDatasource());
final recintosDatasourceProvider     = Provider((_) => AppwriteRecintosDatasource());
final localDbProvider                = Provider((_) => LocalDbDatasource());
final organizacionesDatasourceProvider = Provider((_) => OrganizacionesDatasource());

// ── Repositorios ─────────────────────────────────────────────────────────
final authRepositoryProvider = Provider<AuthRepository>(
  (ref) => AuthRepositoryImpl(ref.read(authDatasourceProvider)));

final actasRepositoryProvider = Provider<ActasRepository>(
  (ref) => ActasRepositoryImpl(
    ref.read(actasDatasourceProvider),
    ref.read(localDbProvider),
    ref.read(mesasDatasourceProvider),
    ref.read(recintosDatasourceProvider),
  ),
);

final mesasRepositoryProvider = Provider<MesasRepository>(
  (ref) => MesasRepositoryImpl(ref.read(mesasDatasourceProvider)));

final recintosRepositoryProvider = Provider<RecintosRepository>(
  (ref) => RecintosRepositoryImpl(ref.read(recintosDatasourceProvider)));

final usersRepositoryProvider = Provider<UsersRepository>(
  (_) => UsersRepositoryImpl());

final organizacionesRepositoryProvider = Provider<OrganizacionesRepository>(
  (ref) => OrganizacionesRepositoryImpl(ref.read(organizacionesDatasourceProvider)));

// ── Use Cases ─────────────────────────────────────────────────────────────
final loginUseCaseProvider          = Provider((ref) => LoginUseCase(ref.read(authRepositoryProvider)));
final changePasswordUseCaseProvider = Provider((ref) => ChangePasswordUseCase(ref.read(authRepositoryProvider)));
final registrarActaUseCaseProvider  = Provider((ref) => RegistrarActaUseCase(
      ref.read(actasRepositoryProvider),
      ref.read(localDbProvider),
    ));
final validarNitidezUseCaseProvider = Provider((_) => ValidarNitidezUseCase());
final validarVotosUseCaseProvider   = Provider((_) => const ValidarVotosUseCase());
final syncOfflineUseCaseProvider    = Provider((ref) => SyncOfflineUseCase(ref.read(actasRepositoryProvider)));
final crearUsuarioUseCaseProvider   = Provider((ref) => CrearUsuarioUseCase(ref.read(usersRepositoryProvider)));

          
================================================
📄 ARCHIVO: lib\providers\recintos_provider.dart
================================================

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:control_electoral/domain/entities/recinto.dart';
import 'package:control_electoral/providers/providers.dart';

final recintosProvider = FutureProvider<List<Recinto>>(
  (ref) => ref.read(recintosRepositoryProvider).getAllRecintos(),
);

final miRecintoProvider = FutureProvider.family<Recinto, String>(
  (ref, coordinadorId) =>
      ref.read(recintosRepositoryProvider).getRecintoByCordinador(coordinadorId),
);

final recintoDetalleProvider = FutureProvider.family<Recinto, String>(
  (ref, recintoId) =>
      ref.read(recintosRepositoryProvider).getRecintoById(recintoId),
);

          
================================================
📄 ARCHIVO: lib\providers\sync_provider.dart
================================================

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:control_electoral/providers/providers.dart';

final pendingSyncCountProvider = FutureProvider<int>(
  (ref) => ref.read(localDbProvider).getPendingCount(),
);

final connectivityProvider = StreamProvider<List<ConnectivityResult>>(
  (_) => Connectivity().onConnectivityChanged,
);

class SyncNotifier extends StateNotifier<AsyncValue<void>> {
  final Ref _ref;

  SyncNotifier(this._ref) : super(const AsyncValue.data(null)) {
    // Auto-sync al recuperar conectividad (puntaje extra)
    _ref.listen(connectivityProvider, (_, next) {
      next.whenData((results) {
        final tieneConexion = results.any((r) =>
            r == ConnectivityResult.wifi ||
            r == ConnectivityResult.mobile ||
            r == ConnectivityResult.ethernet);
        if (tieneConexion) {
          sync();
        }
      });
    });
  }

  Future<void> sync() async {
    // No sincronizar si ya está en progreso
    if (state is AsyncLoading) return;

    final count = await _ref.read(localDbProvider).getPendingCount();
    if (count == 0) return;

    state = const AsyncValue.loading();
    final result = await _ref.read(syncOfflineUseCaseProvider).call();

    if (result.failure != null) {
      state = AsyncValue.error(result.failure!.message, StackTrace.current);
    } else {
      state = const AsyncValue.data(null);
      _ref.invalidate(pendingSyncCountProvider);
    }
  }
}

final syncNotifierProvider =
    StateNotifierProvider<SyncNotifier, AsyncValue<void>>(
  (ref) => SyncNotifier(ref),
);

          
================================================
📄 ARCHIVO: pubspec.yaml
================================================

name: control_electoral
description: App de control electoral - Cantón Rumiñahui
publish_to: 'none'
version: 1.0.0+1

environment:
  sdk: '>=3.5.0 <4.0.0'

dependencies:
  flutter:
    sdk: flutter

  # Backend
  appwrite: ^13.0.0

  # Estado — Riverpod con generación de código
  flutter_riverpod: ^2.5.1
  riverpod_annotation: ^2.3.5

  # Navegación declarativa con guardias de ruta
  go_router: ^14.2.0

  # Cámara y procesamiento de imagen
  camera: ^0.11.0+2
  image_picker: ^1.1.2
  image: ^4.2.0          # Validación de nitidez en Dart puro

  # GPS y permisos
  geolocator: ^12.0.0
  permission_handler: ^11.3.1

  # Offline
  sqflite: ^2.3.3+1
  path: ^1.9.0
  connectivity_plus: ^6.0.3

  # Utilidades
  shared_preferences: ^2.3.2
  intl: ^0.19.0
  uuid: ^4.4.2
  flutter_secure_storage: ^9.2.2
  cached_network_image: ^3.3.1
  url_launcher: ^6.3.0
  flutter_dotenv: ^5.1.0
  http: ^1.2.2

  # UI
  gap: ^3.0.1
  shimmer: ^3.0.0
  collection: ^1.18.0
  flutter_svg: ^2.0.10+1

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^4.0.0
  build_runner: ^2.4.12
  riverpod_generator: ^2.4.3
  mockito: ^5.4.4

# flutter_web_auth_2 3.x usa el viejo API v1 de Android (Registrar)
# que fue eliminado. 5.x usa la API v2 y Auth Tab.
dependency_overrides:
  flutter_web_auth_2: ^5.0.3

flutter:
  uses-material-design: true
  assets:
    - .env
    - assets/


          
================================================
📄 ARCHIVO: README.md
================================================

# control_electoral

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.


          
================================================
📄 ARCHIVO: test\core\utils\validators_test.dart
================================================

import 'package:control_electoral/core/utils/validators.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Validators.validarCedula', () {
    test('acepta cédulas ecuatorianas válidas', () {
      expect(Validators.validarCedula('1710034065'), isTrue);
      expect(Validators.validarCedula('0926687856'), isTrue);
      expect(Validators.validarCedula(' 1710034065 '), isTrue);
    });

    test('rechaza longitud, caracteres y provincias inválidas', () {
      expect(Validators.validarCedula('171003406'), isFalse);
      expect(Validators.validarCedula('17100340655'), isFalse);
      expect(Validators.validarCedula('171003406A'), isFalse);
      expect(Validators.validarCedula('0010034065'), isFalse);
      expect(Validators.validarCedula('2510034065'), isFalse);
    });

    test('rechaza tercer dígito inválido y checksum incorrecto', () {
      expect(Validators.validarCedula('1760034065'), isFalse);
      expect(Validators.validarCedula('1710034064'), isFalse);
      expect(Validators.validarCedula('2222222222'), isFalse);
    });
  });

  group('Validators de formularios', () {
    test('cedulaValidator muestra errores específicos', () {
      expect(Validators.cedulaValidator('171003406'),
          'La cédula debe tener 10 dígitos');
      expect(Validators.cedulaValidator('17100340655'),
          'La cédula debe tener 10 dígitos');
      expect(Validators.cedulaValidator('171003406A'),
          'La cédula solo debe contener números');
    });

    test('soloLetras rechaza números en nombres', () {
      expect(Validators.soloLetras('Juan Carlos', campo: 'Nombres'), isNull);
      expect(
        Validators.soloLetras('Juan 2', campo: 'Nombres'),
        'Nombres solo debe contener letras',
      );
    });

    test('telefono acepta solo números y longitud razonable', () {
      expect(Validators.telefono('0991234567'), isNull);
      expect(Validators.telefono('099ABC4567'),
          'Teléfono solo debe contener números');
      expect(Validators.telefono('123'),
          'Teléfono debe tener entre 7 y 10 dígitos');
    });
  });
}


          
================================================
📄 ARCHIVO: test\widget_test.dart
================================================

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:control_electoral/domain/entities/user_profile.dart';
import 'package:control_electoral/domain/repositories/auth_repository.dart';
import 'package:control_electoral/main.dart';
import 'package:control_electoral/providers/providers.dart';

class _FakeAuthRepository implements AuthRepository {
  @override
  Future<UserProfile> login(String cedula, String password) {
    throw UnimplementedError();
  }

  @override
  Future<void> logout() async {}

  @override
  Future<UserProfile?> getCurrentUser() async => null;

  @override
  Future<void> changePassword(String newPassword,
      {String? oldPassword}) async {}

  @override
  Future<void> sendPasswordRecovery(String email) async {}

  @override
  Future<void> updateMustChangePassword(String userId, bool value) async {}
}

void main() {
  setUpAll(() async {
    // Cargar .env antes de cualquier test
    await dotenv.load(fileName: '.env');
  });

  testWidgets('App arranca sin errores', (WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authRepositoryProvider.overrideWith((ref) => _FakeAuthRepository()),
        ],
        child: const ControlElectoralApp(),
      ),
    );
    // Verifica que la pantalla de carga o login aparece
    await tester.pump();
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}


