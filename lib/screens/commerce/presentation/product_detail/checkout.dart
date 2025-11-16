import 'package:flutter/material.dart';

class Checkout extends StatelessWidget {
  const Checkout({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Checkout"),
        centerTitle: true,
      ),
      body: const Column(
        children: [CheckoutCard(ismessageseller: false)],
      ),
    );
  }
}

class CheckoutCard extends StatefulWidget {
  const CheckoutCard({
    super.key,
    required this.ismessageseller,
  });
  final bool ismessageseller;

  @override
  State<CheckoutCard> createState() => _CheckoutCardState();
}

class _CheckoutCardState extends State<CheckoutCard> {
  int _ordercount = 0;

  void _incrementcounter() {
    setState(() {
      _ordercount++;
    });
  }

  void _decrementcounter() {
    setState(() {
      _ordercount--;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          color: Colors.white, borderRadius: BorderRadius.circular(9.0)),
      padding: const EdgeInsets.all(10),
      child: Row(
        children: [
          Container(
            height: 50,
            width: 50,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                image: const DecorationImage(
                    fit: BoxFit.fill,
                    image: AssetImage(
                        "assets/images/img_unsplash_sq5p00l7lxc.png"))),
          ),
          const SizedBox(
            width: 10,
          ),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Toyota Camry 07",
                  style: TextStyle(fontSize: 17),
                ),
                Text(
                  "N2,000,000",
                  style: TextStyle(fontSize: 17),
                ),
              ],
            ),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const SizedBox(
                height: 10,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                      onPressed: _incrementcounter,
                      icon: const Icon(Icons.remove)),
                  Text("$_ordercount"),
                  IconButton(
                      onPressed: _decrementcounter,
                      icon: const Icon(
                        Icons.add,
                        size: 10,
                      )),
                ],
              )
            ],
          ),
        ],
      ),
    );
  }
}
