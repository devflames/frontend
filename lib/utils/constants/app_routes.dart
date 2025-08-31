import 'package:flutter/material.dart';
import 'package:pinksurfing/screens/Navigation/chat/video_call.dart';
import 'package:pinksurfing/screens/Navigation/dashboard/dashboard_page.dart';
import 'package:pinksurfing/screens/authentication/intro_page.dart';
import 'package:pinksurfing/screens/authentication/landing_page.dart';
import 'package:pinksurfing/screens/authentication/splash_screen.dart';
import 'package:pinksurfing/screens/Navigation/account/business_card.dart';
import 'package:pinksurfing/screens/Navigation/account/paychat_card.dart';
import 'package:pinksurfing/screens/Navigation/account/profile.dart';
import 'package:pinksurfing/screens/Navigation/business_details/business_card_page.dart';
import 'package:pinksurfing/screens/Navigation/business_details/business_user_details_page.dart';
import 'package:pinksurfing/screens/Navigation/call_screens/call_screen.dart';
import 'package:pinksurfing/screens/Navigation/chat/chat.dart';
import 'package:pinksurfing/screens/Navigation/chat/group_details.dart';
import 'package:pinksurfing/screens/Navigation/chat/teams.dart';
import 'package:pinksurfing/screens/Navigation/chats_2/group_chat_page.dart';
import 'package:pinksurfing/screens/Navigation/chats_2/personal_chats_page.dart';
import 'package:pinksurfing/screens/Navigation/chats_2/user_details_page.dart';
import 'package:pinksurfing/screens/Navigation/explore/create_invoice/create_invoice_page.dart';
import 'package:pinksurfing/screens/Navigation/explore/pay_and_recieve/pay_and_receive_page.dart';
import 'package:pinksurfing/screens/Navigation/navigation.dart';
import 'package:pinksurfing/screens/Navigation/notifications/notifications_page.dart';
import 'package:pinksurfing/screens/Navigation/pay_chat/channel_chat.dart';
import 'package:pinksurfing/screens/Navigation/pay_chat/paychat.dart';
import 'package:pinksurfing/screens/Navigation/pay_chat/ps_pay_chat_card_screen.dart';
import 'package:pinksurfing/screens/Navigation/profile/profile_details_page.dart';
import 'package:pinksurfing/screens/Navigation/settings_2/bank_details_page.dart';
import 'package:pinksurfing/screens/Navigation/settings_2/document_verification_page.dart';
import 'package:pinksurfing/screens/Navigation/settings_2/edit_business_profile_page.dart';
import 'package:pinksurfing/screens/Navigation/settings_2/edit_profile_page.dart';
import 'package:pinksurfing/screens/Navigation/settings_2/notification_preferences_page.dart';
import 'package:pinksurfing/screens/Navigation/settings_2/preferences_page.dart';
import 'package:pinksurfing/screens/Navigation/settings_2/settings_page.dart';
import 'package:pinksurfing/screens/Navigation/settings_2/two_step_verification_page.dart';
import 'package:pinksurfing/screens/Navigation/settings_2/upload_document_page.dart';
import 'package:pinksurfing/screens/Navigation/share.dart';
import 'package:pinksurfing/screens/Navigation/shop.dart';
import 'package:pinksurfing/screens/authentication/forgot_password.dart';
import 'package:pinksurfing/screens/authentication/login.dart';
import 'package:pinksurfing/screens/authentication/onboard.dart';
import 'package:pinksurfing/screens/authentication/otp_verification.dart';
import 'package:pinksurfing/screens/authentication/signup.dart';

Map<String, Widget Function(BuildContext)> appRoutes = {
  SplashScreen.routeName: (context) => const SplashScreen(),
  LandingPage.routeName: (context) => const LandingPage(),
  IntroPage.routeName: (context) => const IntroPage(),
  DashboardPage.routeName: (context) => const DashboardPage(),
  ProfileDetailsPage.routeName: (context) => const ProfileDetailsPage(),
  SettingsPreferencesPage.routeName: (context) =>
      const SettingsPreferencesPage(),
  NotificationsPage.routeName: (context) => const NotificationsPage(),
  NotificationPreferencesPage.routeName: (context) =>
      const NotificationPreferencesPage(),
  DocumentVerificationPage.routeName: (context) =>
      const DocumentVerificationPage(),
  UploadDocumentPage.routeName: (context) => const UploadDocumentPage(),
  TwoStepVerificationPage.routeName: (context) =>
      const TwoStepVerificationPage(),
  BankDetailsPage.routeName: (context) => const BankDetailsPage(),
  PersonalChatsPage.routeName: (context) => PersonalChatsPage(),
  ChatUserDetailsPage.routeName: (context) => const ChatUserDetailsPage(),
  GroupChatPage.routeName: (context) => GroupChatPage(),
  PayAndReceivePage.routeName: (context) => const PayAndReceivePage(),
  CreateInvoicePage.routeName: (context) => const CreateInvoicePage(),
  BusinessCardPage.routeName: (context) => const BusinessCardPage(),
  BusinessUserDetailsPage.routeName: (context) =>
      const BusinessUserDetailsPage(),
  EditProfilePage.routeName: (context) => const EditProfilePage(),
  EditBusinessProfilePage.routeName: (context) =>
      const EditBusinessProfilePage(),
  BusinessCard.routeName: (context) => const BusinessCard(),
  PayChatCard.routeName: (context) => const PayChatCard(),
  Login.routeName: (context) => const Login(),
  Signup.routeName: (context) => const Signup(),
  Navigation.routeName: (context) => const Navigation(),
  Chat.routeName: (context) => const Chat(),
  PayChat.routeName: (context) => const PayChat(),
  Profile.routeName: (context) => const Profile(),
  SharePage.routeName: (context) => const SharePage(),
  Shop.routeName: (context) => const Shop(),
  SettingsPage.routeName: (context) => const SettingsPage(),
  OnBoardingScreen.routeName: (context) => const OnBoardingScreen(),
  OtpScreen.routeName: (context) {
    final Map<String, dynamic> args =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    return OtpScreen(
      phone: args['phone_number'],
      email: args['email'],
      password: args['password'],
      firstName: args['firstName'],
      lastName: args['lastName'],
    );
  },
  ForgotPassword.routeName: (context) => const ForgotPassword(),
  PsPayChatCardScreen.routeName: (context) => const PsPayChatCardScreen(),
  ChannelChat.routeName: (context) => const ChannelChat(),
  Teams.routeName: (context) => const Teams(),
  GroupDetails.routeName: (context) => const GroupDetails(),
  CallScreen.routeName: (context) => const CallScreen(),
  VideoCall.routeName:(context) => const VideoCall(),
};
