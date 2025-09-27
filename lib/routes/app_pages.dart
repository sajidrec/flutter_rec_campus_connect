import 'package:flutter_rec_campus_connect/presentation/chatroom/pages/chatroom_page.dart';
import 'package:flutter_rec_campus_connect/presentation/home/pages/home_page.dart';
import 'package:flutter_rec_campus_connect/presentation/login/pages/login_page.dart';
import 'package:flutter_rec_campus_connect/presentation/my_profile/pages/my_profile_page.dart';
import 'package:flutter_rec_campus_connect/presentation/notice_board/pages/notice_board_page.dart';
import 'package:flutter_rec_campus_connect/presentation/review_board/pages/review_board_page.dart';
import 'package:flutter_rec_campus_connect/presentation/signup/pages/signup_page.dart';
import 'package:flutter_rec_campus_connect/routes/app_routes.dart';
import 'package:get/get.dart';

class AppPages {
  static final List<GetPage> pages = [
    GetPage(name: AppRoutes.home, page: () => HomePage()),
    GetPage(name: AppRoutes.noticeBoard, page: () => NoticeBoardPage()),
    GetPage(name: AppRoutes.reviewBoard, page: () => ReviewBoardPage()),
    GetPage(name: AppRoutes.chatRoom, page: () => ChatroomPage()),
    GetPage(name: AppRoutes.myProfile, page: () => MyProfilePage()),
    GetPage(name: AppRoutes.login, page: () => LoginPage()),
    GetPage(name: AppRoutes.signup, page: () => SignupPage()),
  ];
}
