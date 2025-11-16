import '../../../core/utils/size_utils.dart';
import '../../../theme/app_decoration.dart';
import '../../../theme/theme_helper.dart';
import 'widgets/pollshome_item_widget.dart';
import 'package:flutter/material.dart';

class PollsHomePage extends StatefulWidget {
  const PollsHomePage({super.key});

  @override
  PollsHomePageState createState() => PollsHomePageState();
}

class PollsHomePageState extends State<PollsHomePage>
    with AutomaticKeepAliveClientMixin<PollsHomePage> {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
            backgroundColor: appTheme.gray100,
            body: SizedBox(
                width: SizeUtils.width,
                child: SingleChildScrollView(
                    child: Column(children: [
                  SizedBox(height: 16.v),
                  Container(
                      height: 545.v,
                      width: 351.h,
                      margin: EdgeInsets.symmetric(horizontal: 12.h),
                      child: Stack(alignment: Alignment.bottomRight, children: [
                        _buildPollsHome(context),
                        Align(
                            alignment: Alignment.bottomRight,
                            child: GestureDetector(
                                onTap: () {
                                  onTapFortyFour(context);
                                },
                                child: Container(
                                    margin: EdgeInsets.only(
                                        left: 280.h, right: 9.h, bottom: 72.v),
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 21.h, vertical: 9.v),
                                    decoration: AppDecoration
                                        .fillPrimaryContainer
                                        .copyWith(
                                            borderRadius: BorderRadiusStyle
                                                .circleBorder31),
                                    child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          SizedBox(height: 1.v),
                                          Text("+",
                                              style:
                                                  theme.textTheme.displaySmall)
                                        ]))))
                      ]))
                ])))));
  }

  /// Section Widget
  Widget _buildPollsHome(BuildContext context) {
    return Align(
        alignment: Alignment.center,
        child: ListView.separated(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            separatorBuilder: (context, index) {
              return SizedBox(height: 14.v);
            },
            itemCount: 2,
            itemBuilder: (context, index) {
              return PollshomeItemWidget(onTapFrame: () {
                onTapFrame(context);
              });
            }));
  }

  /// Navigates to the pollResultScreen when the action is triggered.
  onTapFrame(BuildContext context) {
    // Navigator.pushNamed(context, AppRoutes.pollResultScreen);
  }

  /// Navigates to the createPollScreen when the action is triggered.
  onTapFortyFour(BuildContext context) {
    // Navigator.pushNamed(context, AppRoutes.createPollScreen);
  }
}
