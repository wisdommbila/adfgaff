import 'package:flutter/material.dart';
import 'package:twogeda/screens/business/presentation/business_claim_form_screen.dart';
// import 'package:twogeda/ui/business/business_claim_form_screen.dart';

class ClaimBusinessScreen extends StatefulWidget {
  const ClaimBusinessScreen({super.key});

  @override
  State<ClaimBusinessScreen> createState() => _ClaimBusinessScreenState();
}

class _ClaimBusinessScreenState extends State<ClaimBusinessScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Claim Business"),
        centerTitle: true,
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        shadowColor: Colors.grey,
        elevation: 8.0,
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Image.asset("assets/images/logo.png"),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Dear business owner,"),
              const SizedBox(
                height: 4,
              ),
              const Text(
                  "hjb hjhnbb vythgb bjmh hvhgnb jhgvnmb uykhkjbj ctyghnb yhgfvhnbv ythgnb ymnb ytghbnbv jghvb hgcvbj cytykhjmb yghvbb cvjhnmv tghjmnb ytghjmbn hhgvb"),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 6.0),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.grey.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  padding: const EdgeInsets.all(12),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Why Ownership verification is important",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      SizedBox(
                        height: 6,
                      ),
                      Text(
                          "HGb jghfghnbythgbn n buyhjbn bjhbjh bhnmb tjhbj by n jhbhhnm b bjg jhn jyhm b thb  jn g hjn yuijm uyukjnuyhjk")
                    ],
                  ),
                ),
              ),
              const SizedBox(
                height: 12,
              ),
              const Text(
                "To claim your business, follow the steps below",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              Row(
                children: [
                  Container(
                    height: 50,
                    width: 50,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(25),
                      color: Colors.green,
                    ),
                    child: const Center(
                      child: Icon(
                        Icons.check,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(
                    width: 6,
                  ),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("STEP 1"),
                      Text("Provide business information"),
                    ],
                  )
                ],
              ),
              const SizedBox(
                height: 4.0,
              ),
              Row(
                children: [
                  const SizedBox(
                    width: 25,
                  ),
                  Container(
                    height: 50,
                    width: 4.0,
                    color: Colors.green,
                  ),
                ],
              ),
              const SizedBox(
                height: 4.0,
              ),
              Row(
                children: [
                  Container(
                    height: 50,
                    width: 50,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(25),
                      color: Colors.green,
                    ),
                    child: const Center(
                      child: Icon(
                        Icons.check,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(
                    width: 6,
                  ),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("STEP 2"),
                      Text("Provide business information"),
                    ],
                  )
                ],
              ),
              const SizedBox(
                height: 4.0,
              ),
              Row(
                children: [
                  const SizedBox(
                    width: 25,
                  ),
                  Container(
                    height: 50,
                    width: 4.0,
                    color: Colors.green,
                  ),
                ],
              ),
              const SizedBox(
                height: 4.0,
              ),
              Row(
                children: [
                  Container(
                    height: 50,
                    width: 50,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(25),
                      color: Colors.green,
                    ),
                    child: const Center(
                      child: Icon(
                        Icons.check,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(
                    width: 6,
                  ),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("STEP 3"),
                      Text("Provide business information"),
                    ],
                  )
                ],
              ),
              const SizedBox(
                height: 12.0,
              ),
              const Text(
                  "IMPORTANT NOTE: tghbnb jhb ngyujhmnb hgnvb hjmbgb m nbgjhmbn gjhbmn  hgjmnb jhn hjbmntyhjkngjhmn"),
              Center(
                child: MaterialButton(
                  minWidth: 200,
                  onPressed: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => const BusinessClaimFormScreen(),
                    ),
                  ),
                  color: Theme.of(context).primaryColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  child: const Text(
                    "Proceed to claim",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
