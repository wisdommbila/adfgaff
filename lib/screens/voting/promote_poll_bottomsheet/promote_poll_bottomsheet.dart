import 'package:api/models/polls/paystack.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:repository/home/home.dart';
import 'package:repository/polls/polls.dart';
import 'package:twogeda/core/app_export.dart';
import 'package:twogeda/core/utils/adverts.dart';
import 'package:twogeda/screens/auth/token_manager.dart';
import 'package:twogeda/widgets/custom_toast.dart';

import '../../../utils/webview_page.dart';

class PromotionBottomSheet extends StatefulWidget {
  const PromotionBottomSheet({
    super.key,
    required this.title,
    required this.description,
    this.postId,
    this.pollId,
    this.isPost = true,
    this.onSend,
  });
  final String title;
  final String description;
  final int? postId;
  final String? pollId;
  final bool isPost;
  final void Function()? onSend;
  @override
  State<PromotionBottomSheet> createState() => _PromotionBottomSheetState();
}

class _PromotionBottomSheetState extends State<PromotionBottomSheet> {
  int selectedPlan = 1;
  int amount = 1000;
  bool isLoading = false;
  @override
  Widget build(BuildContext context) {
    return ModalProgressHUD(
      inAsyncCall: isLoading,
      progressIndicator: CircularProgressIndicator(
        color: theme.primaryColor,
      ),
      child: Scaffold(
        body: BlocListener<PollsBloc, PollsState>(
          listener: (context, state) async {
            if (state is PollPromotedState) {
              setState(() {
                isLoading = false;
              });
              final Paystack? paystackInfo = state.promotedPoll.data?.paystack;
              if (paystackInfo != null) {
                final success = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => WebViewPage(
                      paymentUrl: paystackInfo.authorizationUrl,
                    ),
                  ),
                );
                if (success) {
                  if (context.mounted) {
                    showToast(context, state.promotedPoll.message);
                    Navigator.pop(context);
                  }
                } else {
                  if (context.mounted) {
                    showToast(context, 'Failed please try again', true);
                  }
                }
              }
            }
          },
          child: SingleChildScrollView(
            child: Container(
              margin: EdgeInsets.only(bottom: 5.v),
              padding: EdgeInsets.symmetric(horizontal: 20.h, vertical: 16.v),
              decoration: AppDecoration.fillOnErrorContainer
                  .copyWith(borderRadius: BorderRadiusStyle.customBorderTL25),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.close),
                        color: appTheme.black900,
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 10.v,
                  ),
                  CustomImageView(
                    imagePath: Adverts.promote,
                    fit: BoxFit.contain,
                    height: 150,
                    width: 400,
                    alignment: Alignment.center,
                  ),
                  SizedBox(height: 49.v),
                  Text(
                    widget.title,
                    style: theme.textTheme.titleLarge,
                  ),
                  SizedBox(height: 11.v),
                  Text(
                    widget.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyMedium!.copyWith(
                      height: 1.50,
                    ),
                  ),
                  SizedBox(height: 18.v),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Select a plan",
                      style: CustomTextStyles.titleSmallBlack900,
                    ),
                  ),
                  SizedBox(height: 13.v),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      PromotionPlanButton(
                        title: 'Basic',
                        price: '1000',
                        duration: '1',
                        isSelected: selectedPlan == 1,
                        onSelected: () {
                          setState(() {
                            selectedPlan = 1;
                            amount = 1000;
                          });
                        },
                      ),
                      PromotionPlanButton(
                        title: 'Standard',
                        price: '5000',
                        duration: '7',
                        isSelected: selectedPlan == 2,
                        onSelected: () {
                          setState(() {
                            selectedPlan = 2;
                            amount = 5000;
                          });
                        },
                      ),
                    ],
                  ),
                  SizedBox(height: 15.v),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      PromotionPlanButton(
                        title: 'Premium',
                        price: '9000',
                        duration: '14',
                        isSelected: selectedPlan == 3,
                        onSelected: () {
                          setState(() {
                            selectedPlan = 3;
                            amount = 9000;
                          });
                        },
                      ),
                      PromotionPlanButton(
                        title: 'Pro',
                        price: '24,000',
                        duration: '30',
                        isSelected: selectedPlan == 4,
                        onSelected: () {
                          setState(() {
                            selectedPlan = 4;
                            amount = 24000;
                          });
                        },
                      ),
                    ],
                  ),
                  SizedBox(height: 56.v),
                  _buildProceedToCheckout(context),
                  SizedBox(height: 18.v)
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProceedToCheckout(BuildContext context) {
    return CustomElevatedButton(
      height: 45.v,
      text: "Proceed to checkout",
      margin: EdgeInsets.symmetric(horizontal: 7.h),
      buttonStyle: CustomButtonStyles.fillPrimaryTL10,
      buttonTextStyle: CustomTextStyles.bodyLargeOnErrorContainer,
      onPressed: () async {
        final token = await TokenManager().getToken();
        if (widget.isPost) {
          final postBloc = BlocProvider.of<PostBloc>(context);
          postBloc.add(
            PromotePost(
              token: token!,
              data: {
                'plan': selectedPlan,
                'post': widget.postId,
                'description': 'promoting post',
              },
            ),
          );
          if (widget.onSend != null) {
            widget.onSend!.call();
          }
        } else {
          setState(() {
            isLoading = true;
          });
          final pollBloc = BlocProvider.of<PollsBloc>(context);
          pollBloc.add(
            PromotePoll(
              token: token!,
              pollId: widget.pollId!,
              promotionData: {
                'amount': amount,
              },
            ),
          );
        }
      },
    );
  }

  /// Navigates to the paymentSuccessScreen when the action is triggered.
  onTapProceedToCheckout(BuildContext context) {
    //Navigator.pushNamed(context, AppRoutes.paymentSuccessScreen);
  }
}

class PromotionPlanButton extends StatelessWidget {
  const PromotionPlanButton({
    super.key,
    required this.title,
    required this.price,
    required this.duration,
    required this.isSelected,
    required this.onSelected,
  });
  final String title;
  final String duration;
  final String price;
  final bool isSelected;
  final void Function()? onSelected;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onSelected,
      child: Container(
        //height: 0.v,
        width: 180.h,
        padding: const EdgeInsets.only(left: 8, top: 8, bottom: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: appTheme.whiteA700,
          border: Border.all(
            color: isSelected ? theme.primaryColor : appTheme.blueGray10001,
          ),
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: theme.textTheme.titleMedium,
                ),
                Container(
                  padding: const EdgeInsets.all(5),
                  decoration: BoxDecoration(
                    color: theme.primaryColor,
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(7),
                      bottomLeft: Radius.circular(7),
                    ),
                  ),
                  child: Text(
                    'N  $price',
                    style: theme.textTheme.titleSmall
                        ?.copyWith(color: appTheme.whiteA700),
                  ),
                ),
              ],
            ),
            SizedBox(
              height: 10.v,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '$duration day',
                  style: theme.textTheme.titleMedium!.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: Icon(
                    isSelected
                        ? Icons.radio_button_on
                        : Icons.radio_button_unchecked,
                    color: isSelected
                        ? theme.primaryColor
                        : appTheme.blueGray10001,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
