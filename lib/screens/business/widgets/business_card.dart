import 'package:flutter/material.dart';
import 'package:twogeda/models/business_data/business_data.dart';
import 'package:twogeda/screens/business/presentation/claim_business.dart';
import 'package:url_launcher/url_launcher.dart';

class BusinessCard extends StatelessWidget {
  final Business business;
  const BusinessCard({
    required this.business,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Container(
        padding: const EdgeInsets.all(12),
        width: double.maxFinite,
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
          children: [
            Row(
              children: [
                Container(
                  height: 60,
                  width: 60,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: business.displayPicture != null &&
                          business.displayPicture!.isNotEmpty
                      ? Image.network(
                          business.displayPicture!,
                          height: 60,
                          width: 60,
                        )
                      : const Icon(Icons.money),
                ),
                const SizedBox(
                  width: 10,
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      business.businessName ?? "",
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      business.address ?? "",
                      style: const TextStyle(fontSize: 12),
                    )
                  ],
                ),
              ],
            ),
            const SizedBox(
              height: 10,
            ),
            Text(business.bio ?? ""),
            Row(
              children: [
                Flexible(
                  child: Padding(
                    padding: const EdgeInsets.all(4.0),
                    child: Container(
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Icon(
                              Icons.mail,
                              color: Theme.of(context).primaryColor,
                            ),
                          ),
                          Text(
                            "Mail",
                            style: TextStyle(
                                color: Theme.of(context).primaryColor),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Flexible(
                  child: Padding(
                    padding: const EdgeInsets.all(4.0),
                    child: PopupMenuButton(
                      itemBuilder: (context) => business.bizPhoneNumbers != null
                          ? business.bizPhoneNumbers!
                              .map(
                                (numb) => PopupMenuItem(
                                  onTap: () async {
                                    await launchUrl(Uri.parse("tel:$numb"));
                                  },
                                  child: Text(numb),
                                ),
                              )
                              .toList()
                          : [],
                      child: Container(
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Icon(
                                Icons.phone,
                                color: Theme.of(context).primaryColor,
                              ),
                            ),
                            Text(
                              "Call",
                              style: TextStyle(
                                  color: Theme.of(context).primaryColor),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                Flexible(
                  child: Padding(
                    padding: const EdgeInsets.all(4.0),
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
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Icon(
                                Icons.public,
                                color: Theme.of(context).primaryColor,
                              ),
                            ),
                            Text(
                              "View",
                              style: TextStyle(
                                  color: Theme.of(context).primaryColor),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(
              height: 10,
            ),
            Row(
              children: [
                Flexible(
                  child: Padding(
                    padding: const EdgeInsets.all(4.0),
                    child: MaterialButton(
                      minWidth: double.maxFinite,
                      height: 40,
                      // onPressed: () => Navigator.of(context).push(
                      //   MaterialPageRoute(
                      //     builder: (context) => const ClaimBusinessScreen(),
                      //   ),
                      // ),
                      onPressed: () {},
                      color: Colors.black,
                      // alignment: Alignmen?t.center,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                      child: const Text(
                        "Claim Business",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ),
                Flexible(
                  child: Padding(
                    padding: const EdgeInsets.all(4.0),
                    child: MaterialButton(
                      minWidth: double.maxFinite,
                      height: 40,
                      onPressed: () {},
                      // alignment: Alignmen?t.center,
                      color: Theme.of(context).primaryColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                      child: const Text(
                        "Visit Page",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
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
