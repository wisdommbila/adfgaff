import 'dart:async';

import 'package:api/api_calls/tickets.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:twogeda/core/app_export.dart';
import 'package:twogeda/core/providers/connect_provider.dart';
import 'package:twogeda/core/providers/poll_provider.dart';
import 'package:twogeda/core/providers/post_provider.dart';
import 'package:twogeda/core/providers/user_profile_provider.dart';
import 'package:twogeda/screens/auth/token_manager.dart';
import 'package:twogeda/screens/business/cubit/business_cubit.dart';
import 'package:twogeda/screens/chats/bloc/chat_bloc.dart';
import 'package:twogeda/screens/chats/cubit/broadcast/broadcast_cubit.dart';
import 'package:twogeda/screens/chats/cubit/contacts/contact_cubit.dart';
import 'package:twogeda/screens/chats/cubit/conversations/conversation_cubit.dart';
import 'package:twogeda/screens/chats/cubit/direct_messages/direct_messages_cubit.dart';
import 'package:twogeda/screens/chats/cubit/plans/plans_cubit.dart';
import 'package:provider/provider.dart';
import 'package:twogeda/utils/snackbar.dart';
import 'package:upgrader/upgrader.dart';
import 'core/providers/media_upload_models.dart';
import 'local_data/shared_pref.dart';
import 'package:repository/repository.dart';
import 'package:api/api.dart';
import 'dart:io' show Platform;
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import 'screens/commerce/provider/commerce_provider.dart';
import 'screens/intro/splash.dart';
import 'utils/authprovider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

// Global variables for notifications
final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
FlutterLocalNotificationsPlugin();

// Background message handler - MUST be a top-level function
@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  // Initialize Firebase if not already initialized
  await Firebase.initializeApp();

  print("Handling a background message: ${message.messageId}");
  print("Background message data: ${message.data}");

  // Show local notification for background messages
  await _showLocalNotification(message);
}

// Function to show local notification
Future<void> _showLocalNotification(RemoteMessage message) async {
  const AndroidNotificationDetails androidNotificationDetails =
  AndroidNotificationDetails(
    'twogeda_channel',
    'Twogeda Notifications',
    channelDescription: 'Notifications for Twogeda app',
    importance: Importance.max,
    priority: Priority.high,
    showWhen: true,
    icon: '@mipmap/ic_launcher', // Make sure you have this icon
  );

  const DarwinNotificationDetails iosNotificationDetails =
  DarwinNotificationDetails(
    presentAlert: true,
    presentBadge: true,
    presentSound: true,
  );

  const NotificationDetails notificationDetails = NotificationDetails(
    android: androidNotificationDetails,
    iOS: iosNotificationDetails,
  );

  await flutterLocalNotificationsPlugin.show(
    message.hashCode,
    message.notification?.title ?? message.data['title'] ?? 'New Message',
    message.notification?.body ?? message.data['body'] ?? 'You have a new message',
    notificationDetails,
    payload: message.data.toString(),
  );
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await Firebase.initializeApp(
      // options: DefaultFirebaseOptions.currentPlatform,
    );

    // Set the background messaging handler early on, as a named top-level function
    FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

    await Upgrader.clearSavedSettings();

    // unawaited(MobileAds.instance.initialize());

    await Future.wait([UserPreference.init()]);

    // Initialize local notifications
    await _initializeLocalNotifications();

    await _initializeFirebaseMessaging();

    ThemeHelper().changeTheme('primary');
    runApp(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(
            create: (_) => AuthProvider(),
          ),
          ChangeNotifierProvider(create: (_) => CommerceProvider()),
          ChangeNotifierProvider(
            create: (_) => UserProvider(),
          ),
          ChangeNotifierProvider(
            create: (_) => MediaUploadModel(),
          ),
          ChangeNotifierProvider(
            create: (_) => PostProvider(),
          ),
          ChangeNotifierProvider(
            create: (_) => PollProvider(),
          ),
          ChangeNotifierProvider(
            create: (_) => ConnectProvider(),
          ),
        ],
        child: MultiBlocProvider(
          providers: [
            BlocProvider<AuthBloc>(
              lazy: true,
              create: (context) => AuthBloc(
                authCalls: AuthCalls(),
              ),
            ),
            BlocProvider<ProfileBloc>(
              lazy: true,
              create: (context) => ProfileBloc(
                profileCalls: ProfileCalls(),
              ),
            ),
            BlocProvider<PollsBloc>(
              lazy: true,
              create: (context) => PollsBloc(
                pollCalls: PollsCalls(),
              ),
            ),
            BlocProvider<AllPollsBloc>(
              lazy: true,
              create: (context) => AllPollsBloc(
                pollCalls: PollsCalls(),
              ),
            ),
            BlocProvider<ActivePollsBloc>(
              lazy: true,
              create: (context) => ActivePollsBloc(
                pollCalls: PollsCalls(),
              ),
            ),
            BlocProvider<EndedPollsBloc>(
              lazy: true,
              create: (context) => EndedPollsBloc(
                pollCalls: PollsCalls(),
              ),
            ),
            BlocProvider<SuggestedPollsBloc>(
              lazy: true,
              create: (context) => SuggestedPollsBloc(
                pollCalls: PollsCalls(),
              ),
            ),
            BlocProvider<ConnectBloc>(
              lazy: true,
              create: (context) => ConnectBloc(ConnectApi()),
            ),
            BlocProvider<MediaBloc>(
              lazy: true,
              create: (context) => MediaBloc(
                profileCalls: ProfileCalls(),
              ),
            ),
            BlocProvider<RewardsBloc>(
              lazy: true,
              create: (context) => RewardsBloc(
                profileCalls: ProfileCalls(),
              ),
            ),
            BlocProvider<PhoneBloc>(
              lazy: true,
              create: (context) => PhoneBloc(
                profileCalls: ProfileCalls(),
              ),
            ),
            BlocProvider<SongsBloc>(
              lazy: true,
              create: (context) => SongsBloc(
                profileCalls: ProfileCalls(),
              ),
            ),
            BlocProvider<HomeBloc>(
              lazy: true,
              create: (context) => HomeBloc(
                homeApi: HomeApi(),
              ),
            ),
            BlocProvider<ChatBloc>(create: (context) => ChatBloc()),
            BlocProvider<StatusBloc>(
              lazy: true,
              create: (context) => StatusBloc(
                statusApi: StatusApi(),
              ),
            ),
            BlocProvider<CommentBloc>(
              lazy: true,
              create: (context) => CommentBloc(
                homeApi: HomeApi(),
              ),
            ),
            BlocProvider<ReactionBloc>(
              lazy: true,
              create: (context) => ReactionBloc(
                homeApi: HomeApi(),
              ),
            ),
            BlocProvider<PostBloc>(
              lazy: true,
              create: (context) => PostBloc(
                homeApi: HomeApi(),
              ),
            ),
            BlocProvider<TicketBloc>(
              lazy: true,
              create: (context) => TicketBloc(
                ticketApi: TicketApi(),
              ),
            ),
            BlocProvider<TicketCubit>(
              lazy: true,
              create: (_) => TicketCubit(),
            ),
            BlocProvider<BusinessCubit>(
              lazy: true,
              create: (_) => BusinessCubit(),
            ),
            BlocProvider<ConversationCubit>(
              lazy: true,
              create: (context) => ConversationCubit(),
            ),
            BlocProvider<MessagesCubit>(
              lazy: true,
              create: (context) => MessagesCubit(),
            ),
            BlocProvider<PlansCubit>(
              lazy: true,
              create: (context) => PlansCubit(),
            ),
            BlocProvider<ContactCubit>(
              lazy: true,
              create: (context) => ContactCubit(),
            ),
            BlocProvider<BroadcastCubit>(
              lazy: true,
              create: (context) => BroadcastCubit(),
            ),
            BlocProvider<NotificationBloc>(
              lazy: true,
              create: (context) => NotificationBloc(
                notificationCalls: NotificationCalls(),
              ),
            ),
          ],
          child: MyApp(),
        ),
      ),
    );
  } catch (e) {
    print('Firebase initialization error: $e');
    //showing a user-friendly error screen
    //runApp(const ErrorApp());
  }
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  final _upgrader = Upgrader(
      debugDisplayAlways: true,
      debugLogging: true,
      durationUntilAlertAgain: const Duration(seconds: 10));

  @override
  Widget build(BuildContext context) {
    return Sizer(builder: (context, orientation, deviceType) {
      return GetMaterialApp(
        title: '2geda',
        theme: theme,
        debugShowCheckedModeBanner: false,
        home: const SplashScreen(),
        scaffoldMessengerKey: scaffoldMessengerKey,
      );
    });
  }
}

// Initialize local notifications
Future<void> _initializeLocalNotifications() async {
  if (!kIsWeb && (Platform.isAndroid || Platform.isIOS)) {
    // Android initialization settings
    const AndroidInitializationSettings initializationSettingsAndroid =
    AndroidInitializationSettings('@mipmap/ic_launcher');

    // iOS initialization settings
    const DarwinInitializationSettings initializationSettingsIOS =
    DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    const InitializationSettings initializationSettings =
    InitializationSettings(
      android: initializationSettingsAndroid,
      iOS: initializationSettingsIOS,
    );

    await flutterLocalNotificationsPlugin.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: (NotificationResponse response) async {
        // Handle notification tap
        print('Notification tapped: ${response.payload}');
        _handleNotificationTap(response.payload);
      },
    );

    // Create notification channel for Android
    if (Platform.isAndroid) {
      const AndroidNotificationChannel channel = AndroidNotificationChannel(
        'twogeda_channel',
        'Twogeda Notifications',
        description: 'Notifications for Twogeda app',
        importance: Importance.max,
      );

      await flutterLocalNotificationsPlugin
          .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>()
          ?.createNotificationChannel(channel);
    }
  }
}

// Handle notification tap
void _handleNotificationTap(String? payload) {
  if (payload != null) {
    print('Handling notification tap with payload: $payload');
    // Navigate to specific screen based on payload
    // You can parse the payload and navigate accordingly
    // Example: Get.toNamed('/chat', arguments: payload);
  }
}

Future<void> _initializeFirebaseMessaging() async {
  if (!kIsWeb && (Platform.isAndroid || Platform.isIOS)) {
    try {
      final messaging = FirebaseMessaging.instance;

      // Request permissions (iOS/macOS only)
      if (Platform.isIOS || Platform.isMacOS) {
        final settings = await messaging.requestPermission(
          alert: true,
          announcement: false,
          badge: true,
          carPlay: false,
          criticalAlert: false,
          provisional: false,
          sound: true,
        );
        print('Permission granted: ${settings.authorizationStatus}');
      }

      // Get and print token
      String? token = await messaging.getToken();
      print('FCM Token: $token');

      // Store token in SharedPreferences or send to your server
      if (token != null) {
        await UserPreference.setString('fcm_token', token);
        await TokenManager().saveFCMToken(token);
        // TODO: Send token to your server
        // await _sendTokenToServer(token);
      }

      // Listen for token refresh
      FirebaseMessaging.instance.onTokenRefresh.listen((fcmToken) async {
        print('FCM Token refreshed: $fcmToken');
        await TokenManager().saveFCMToken(fcmToken);
        UserPreference.setString('fcm_token', fcmToken);

        // TODO: Send new token to your server
        // _sendTokenToServer(fcmToken);
      });

      // Configure foreground message handling
      FirebaseMessaging.onMessage.listen((RemoteMessage message) {
        print('Got a message whilst in the foreground!');
        print('Message data: ${message.data}');
        print('Message notification: ${message.notification?.title}');

        // Show local notification when app is in foreground
        _showLocalNotification(message);

        // You can also show in-app notification or update UI
        // _handleForegroundMessage(message);
      });

      // Handle when user taps on notification while app is in background/terminated
      FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
        print('A new onMessageOpenedApp event was published!');
        print('Message data: ${message.data}');

        // Navigate to specific screen based on message data
        _handleNotificationNavigation(message);
      });

      // Check if app was opened from a terminated state via notification
      RemoteMessage? initialMessage = await messaging.getInitialMessage();
      if (initialMessage != null) {
        print('App opened from terminated state via notification');
        print('Initial message data: ${initialMessage.data}');

        // Handle the initial message (e.g., navigate to specific screen)
        Future.delayed(const Duration(seconds: 1), () {
          _handleNotificationNavigation(initialMessage);
        });
      }

    } catch (e) {
      print('Firebase Messaging initialization error: $e');
    }
  }
}

// Handle foreground messages (when app is active)
void _handleForegroundMessage(RemoteMessage message) {
  // You can show a banner, dialog, or update specific parts of your UI
  // Example: Update chat list if it's a chat message

  if (scaffoldMessengerKey.currentState != null) {
    scaffoldMessengerKey.currentState!.showSnackBar(
      SnackBar(
        content: Text(message.notification?.body ?? 'New notification'),
        duration: const Duration(seconds: 3),
        action: SnackBarAction(
          label: 'View',
          onPressed: () => _handleNotificationNavigation(message),
        ),
      ),
    );
  }
}

// Handle navigation when notification is tapped
void _handleNotificationNavigation(RemoteMessage message) {
  // Parse the message data and navigate accordingly
  final data = message.data;

  if (data.containsKey('screen')) {
    switch (data['screen']) {
      case 'chat':
        Get.toNamed('/chat', arguments: data);
        break;
      case 'profile':
        Get.toNamed('/profile', arguments: data);
        break;
      case 'post':
        Get.toNamed('/post', arguments: data);
        break;
      default:
        Get.toNamed('/home');
    }
  } else {
    // Default navigation
    Get.toNamed('/home');
  }
}

// Optional: Send token to your server
Future<void> _sendTokenToServer(String token) async {
  try {
    // TODO: Implement your API call to send token to server
    // Example:
    // await ApiService.sendFCMToken(token);
    print('Token sent to server: $token');
  } catch (e) {
    print('Error sending token to server: $e');
  }
}