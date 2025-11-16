import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:twogeda/core/app_export.dart';
import 'package:twogeda/models/business_data/business_data.dart';
import 'package:twogeda/screens/auth/token_manager.dart';
import 'package:twogeda/screens/business/cubit/business_cubit.dart';
import 'package:twogeda/screens/business/widgets/business_card.dart';
import 'package:url_launcher/url_launcher.dart';
// import 'package:twogeda/ui/business/claim_business.dart';

class BusinessDirectorycreen extends StatefulWidget {
  const BusinessDirectorycreen({super.key});

  @override
  State<BusinessDirectorycreen> createState() => _BusinessDirectorycreenState();
}

class _BusinessDirectorycreenState extends State<BusinessDirectorycreen> {
  void getBusinesses() async {
    final businessCubit = BlocProvider.of<BusinessCubit>(context);
    final authToken = await TokenManager().getToken();
    businessCubit.fetchBusinesses(authToken!);
  }

  @override
  void initState() {
    getBusinesses();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Business Directory"),
        centerTitle: true,
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        shadowColor: Colors.grey,
        elevation: 8.0,
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Image.asset("assets/2geda-white.png"),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: BlocBuilder<BusinessCubit, BusinessesState>(
          builder: (context, state) {
            if (state is BusinessLoading || state is BusinessesInitial) {
              return Center(
                child: CircularProgressIndicator(
                  color: theme.primaryColor,
                ),
              );
            }
            if (state is BusinessesLoadingError) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("An Error has occured while loading business"),
                    MaterialButton(
                      onPressed: () => getBusinesses(),
                      color: theme.primaryColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Text(
                        "Retry",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ],
                ),
              );
            }
            final businesses = (state as BusinessesLoaded).businesses;

            if (businesses.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("Sorry! no businesses are available now"),
                    MaterialButton(
                      onPressed: () => getBusinesses(),
                      color: theme.primaryColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Text(
                        "Reload",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ],
                ),
              );
            }

            return SingleChildScrollView(
              child: Column(
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: TextFormField(
                          decoration: InputDecoration(
                              prefixIcon: const Icon(Icons.search),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(6),
                              ),
                              hintText: "Find Business"),
                        ),
                      ),
                      const SizedBox(
                        width: 4.0,
                      ),
                      Container(
                        height: 55,
                        width: 55,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(color: Colors.grey),
                        ),
                        alignment: Alignment.center,
                        child: const Icon(Icons.sort),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Image.asset(
                    "assets/adverts/innoson.jpg",
                    width: double.maxFinite,
                    height: 60,
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  const Row(
                    children: [
                      Text(
                        "Businesses Around You",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: businesses
                            .map(
                              (buz) => _businessAroundMe(context, buz),
                            )
                            .toList(),
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Top Businesses",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      DropdownButton(
                        onChanged: (value) {},
                        items: const [
                          DropdownMenuItem(
                            value: 1,
                            child: Text("All"),
                          ),
                        ],
                        value: 1,
                      )
                    ],
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  // businesses
                  ...businesses.map(
                    (buz) => BusinessCard(
                      business: buz,
                    ),
                  ),
                  // --------
                  const SizedBox(
                    height: 10,
                  ),
                  Image.asset(
                    "assets/adverts/innoson.jpg",
                    width: double.maxFinite,
                    height: 60,
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Padding _businessAroundMe(BuildContext context, Business business) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: GestureDetector(
        onTap: () async {
          if (business.websiteLink != null &&
              business.websiteLink!.isNotEmpty) {
            await launchUrl(
              Uri.https(business.websiteLink!),
            );
          }
        },
        child: Container(
          padding: const EdgeInsets.all(12),
          height: 90,
          width: 90,
          decoration: BoxDecoration(
            border: Border.all(
              color: Theme.of(context).primaryColor,
              width: 3.0,
            ),
            borderRadius: BorderRadius.circular(8.0),
            color: const Color(0xAAFF8A15),
          ),
          alignment: Alignment.center,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                height: 35,
                width: 35,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: business.displayPicture != null &&
                        business.displayPicture!.isNotEmpty
                    ? Image.network(
                        business.displayPicture!,
                        height: 35,
                        width: 35,
                      )
                    : const Icon(Icons.money),
              ),
              Text(
                business.businessName ?? "",
                softWrap: true,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
