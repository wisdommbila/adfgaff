import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:twogeda/screens/auth/token_manager.dart';
import 'package:twogeda/screens/chats/cubit/plans/plans_cubit.dart';
import 'package:twogeda/screens/chats/models/message.dart';
import 'package:twogeda/screens/chats/widgets/message_body/text_message_body.dart';
import 'package:twogeda/screens/education/cost_preview.dart';

class BroadcastPage extends StatefulWidget {
  final ChatMessage? message;
  const BroadcastPage({
    super.key,
    this.message,
  });

  @override
  State<BroadcastPage> createState() => _BroadcastPageState();
}

class _BroadcastPageState extends State<BroadcastPage> {
  TextEditingController textMessageController = TextEditingController();
  bool recordingAudio = false;
  int? broadcastType;

  @override
  void dispose() {
    textMessageController.dispose();
    super.dispose();
  }

  _sendMessage() async {
    await showModalBottomSheet(
      backgroundColor: Colors.white,
      context: context,
      scrollControlDisabledMaxHeightRatio: 6 / 7,
      builder: (context) => const SubscriptionPlanSelector(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 8.0,
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: const Icon(
            Icons.arrow_back,
          ),
        ),
        title: const Text("Two arcade"),
        centerTitle: true,
      ),
      // floatingActionButton: widget.message != null
      //     ? null
      //     : Column(
      //   mainAxisAlignment: MainAxisAlignment.end,
      //   children: [
      //     FloatingActionButton.small(
      //       heroTag: "record",
      //       shape: RoundedRectangleBorder(
      //         borderRadius: BorderRadius.circular(100),
      //       ),
      //       onPressed: () => setState(() => broadcastType = 0),
      //       backgroundColor: Colors.pink,
      //       child: const Icon(
      //         Icons.mic_rounded,
      //         color: Colors.white,
      //       ),
      //     ),
      //     const SizedBox(
      //       height: 10,
      //     ),
      //     FloatingActionButton.small(
      //       heroTag: "edit",
      //       shape: RoundedRectangleBorder(
      //         borderRadius: BorderRadius.circular(100),
      //       ),
      //       onPressed: () => setState(() => broadcastType = 1),
      //       backgroundColor: Colors.deepPurple,
      //       child: const Icon(
      //         Icons.edit_note_sharp,
      //         color: Colors.white,
      //       ),
      //     ),
      //   ],
      // ),
      // body: EmptyMessageScreen(),
      backgroundColor: Colors.grey.withOpacity(0.9),
      body: Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: widget.message != null
                  ? SingleChildScrollView(
                      child: Column(
                        children: [
                          TextMessageBody(message: widget.message!),
                        ],
                      ),
                    )
                  : Center(
                      child: Container(
                        height: 370,
                        width: 350,
                        decoration: BoxDecoration(
                          color: Colors.deepPurple.withOpacity(0.05),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: Colors.grey.withOpacity(0.1),
                          ),
                        ),
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          children: [
                            Image.asset("assets/images/MessageSent.png"),
                            const Text(
                              "Send Message to everyone on 2geda",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            const Text(
                              "reach all app users instantly with a broadcast\n message. start typing now.",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 12,
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
            ),
          ),
          // Padding(
          //   padding: const EdgeInsets.all(8.0),
          //   child: broadcastType == 0
          //       ? voiceNoteForm()
          //       : broadcastType == 1
          //           ? textForm()
          //           : null,
          // ),
          widget.message == null
              ? Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: textForm(),
                )
              : const SizedBox(),
        ],
      ),
    );
  }

  textForm() {
    return Row(
      children: [
        Flexible(
          child: TextFormField(
            controller: textMessageController,
            style: const TextStyle(fontSize: 12),
            decoration: InputDecoration(
                suffixIcon: const Icon(Icons.attach_file),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                hintText: "Type your message"),
          ),
        ),
        const SizedBox(
          width: 5,
        ),
        GestureDetector(
          onTap: () {
            if (textMessageController.text.isNotEmpty) _sendMessage();
          },
          child: Container(
            height: 45,
            width: 45,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22.5),
              color: Colors.pink,
            ),
            child: const Icon(
              Icons.send,
              color: Colors.white,
            ),
          ),
        ),
      ],
    );
  }

  voiceNoteForm() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        height: 90,
        width: double.maxFinite,
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Row(
              children: [
                const Icon(Icons.play_arrow),
                Container(
                  height: 4,
                  width: 100,
                  color: Colors.deepPurple,
                ),
                Spacer(),
                const Text("2:40"),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  onPressed: () => setState(() => recordingAudio = false),
                  icon: Icon(Icons.delete),
                ),
                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.pause),
                ),
                GestureDetector(
                  onTap: () {
                    textMessageController.text.isEmpty
                        ? setState(() => recordingAudio = true)
                        : _sendMessage();
                  },
                  child: Container(
                    height: 30,
                    width: 30,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      color: Colors.pink,
                    ),
                    child: const Icon(
                      Icons.send,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}

class SubscriptionPlanSelector extends StatefulWidget {
  const SubscriptionPlanSelector({
    super.key,
  });

  @override
  State<SubscriptionPlanSelector> createState() =>
      _SubscriptionPlanSelectorState();
}

class _SubscriptionPlanSelectorState extends State<SubscriptionPlanSelector> {
  int? _selectedPlan;

  _reloadPlans() async {
    var cubit = BlocProvider.of<PlansCubit>(context);
    var authToken = await TokenManager().getToken();
    cubit.loadPlans(authToken!);
  }

  @override
  void initState() {
    _reloadPlans();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              IconButton(
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(Icons.clear),
              ),
            ],
          ),
          Image.asset("assets/images/connectIllustration.png"),
          const SizedBox(
            height: 10,
          ),
          const Padding(
            padding: EdgeInsets.all(4.0),
            child: Text(
              "Send Message to everyone on 2geda",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),
          const Padding(
            padding: EdgeInsets.all(4.0),
            child: Text(
              "Want to continue to reach all app users instantly with a broadcast message?",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12,
              ),
            ),
          ),
          const SizedBox(
            height: 8,
          ),
          const Row(
            children: [
              Text(
                "Select a plan",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ],
          ),
          BlocBuilder<PlansCubit, PlansState>(
            builder: (context, state) {
              if (state.status == PlansStateStatus.loading) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              }
              if (state.status == PlansStateStatus.error) {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const Text("Failed to load plans"),
                    IconButton(
                      onPressed: _reloadPlans,
                      icon: const Icon(Icons.refresh),
                    ),
                  ],
                );
              }
              return Wrap(
                alignment: WrapAlignment.center,
                spacing: 12.0,
                runSpacing: 12.0,
                children: state.plans
                    .map(
                      (plan) => GestureDetector(
                        onTap: () => setState(() => _selectedPlan = plan.id),
                        child: Container(
                          width: 160,
                          height: 70,
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Column(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceEvenly,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        plan.name,
                                        style: const TextStyle(
                                          color: Colors.grey,
                                          fontSize: 10,
                                        ),
                                      ),
                                      Text(
                                        "${plan.maxUsers} users",
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 11,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              Column(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: [
                                  Container(
                                    height: 18,
                                    width: 60,
                                    decoration: const BoxDecoration(
                                      color: Colors.deepPurple,
                                      borderRadius: BorderRadius.only(
                                        topLeft: Radius.circular(4),
                                        bottomLeft: Radius.circular(4),
                                      ),
                                    ),
                                    alignment: Alignment.center,
                                    child: Text(
                                      "N ${plan.price}",
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                        fontSize: 9,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    height: 20,
                                    child: Radio(
                                      value: _selectedPlan == plan.id,
                                      groupValue: "plan",
                                      onChanged: (v) {
                                        if (v == true) {
                                          setState(
                                              () => _selectedPlan = plan.id);
                                        }
                                      },
                                    ),
                                  ),
                                ],
                              )
                            ],
                          ),
                        ),
                      ),
                    )
                    .toList(),
              );
            },
          ),
          const Spacer(),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: MaterialButton(
              onPressed: _selectedPlan == null
                  ? null
                  : () => Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => const CostPreview(),
                        ),
                      ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              height: 40,
              minWidth: 200,
              color: Colors.deepPurple,
              child: const Text(
                "Proceed to checkout",
                style: TextStyle(
                  color: Colors.white,
                ),
              ),
            ),
          ),
          const Spacer(),
        ],
      ),
    );
  }
}
