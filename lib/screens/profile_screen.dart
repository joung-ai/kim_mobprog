import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:kim_mobprog/constants.dart';
import 'package:kim_mobprog/data/posts.dart';
import 'package:kim_mobprog/widgets/custom_text.dart';
import 'package:kim_mobprog/widgets/user_avatar.dart';
import 'package:material_ui/material_ui.dart';

/// Page for the new Profile item in the bottom navigation bar.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: ScreenUtil().screenWidth,
      padding: EdgeInsets.all(ScreenUtil().setSp(20)),
      child: Column(
        children: [
          UserAvatar(name: 'Kim', radius: 45),
          SizedBox(height: ScreenUtil().setHeight(10)),
          CustomText(
            text: 'Kim',
            fontSize: ScreenUtil().setSp(22),
            color: fbDarkPrimary,
            fontWeight: FontWeight.bold,
          ),
          CustomText(
            text: 'Welcome to $appName!',
            fontSize: ScreenUtil().setSp(13),
            color: fbSecondary,
          ),
          SizedBox(height: ScreenUtil().setHeight(20)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _stat('Posts', posts.length),
              _stat('Friends', 250),
              _stat('Photos', 12),
            ],
          ),
        ],
      ),
    );
  }

  Widget _stat(String label, int value) {
    return Column(
      children: [
        CustomText(
          text: value.toString(),
          fontSize: ScreenUtil().setSp(18),
          color: fbPrimary,
          fontWeight: FontWeight.bold,
        ),
        CustomText(
          text: label,
          fontSize: ScreenUtil().setSp(12),
          color: Colors.grey,
        ),
      ],
    );
  }
}
