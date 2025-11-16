import 'package:flutter/material.dart';
import 'package:twogeda/constants/app_constants.dart';
import 'package:twogeda/screens/commerce/order_fulfilment.dart';

class MyOrders extends StatelessWidget {
  const MyOrders({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: Colors.grey.shade100,
        appBar: AppBar(
          title: const Text('My Orders'),
          centerTitle: true,
          actions: const [Icon(Icons.more)],
          scrolledUnderElevation: 8,
        ),
        body: Column(
          children: [
            Container(
              color: Colors.grey.shade100,
              padding: const EdgeInsets.all(16),
              child: const TabBar(
                dividerColor: Colors.transparent,
                // overlayColor: WidgetStatePropertyAll(Colors.transparent),
                indicatorSize: TabBarIndicatorSize.tab,
                labelColor: Colors.white,
                indicator: BoxDecoration(
                    color: mypurple,
                    borderRadius: BorderRadius.all(Radius.circular(25.0))),
                tabs: [
                  Tab(text: 'All'),
                  Tab(text: 'Completed'),
                  Tab(text: 'Pending'),
                ],
              ),
            ),
            Expanded(
              child: TabBarView(
                children: [
                  OrdersList(status: 'all'),
                  OrdersList(status: 'completed'),
                  OrdersList(status: 'pending'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class OrdersList extends StatelessWidget {
  final String status;

  OrdersList({super.key, required this.status});

  final List<Map<String, String>> orders = [
    {
      'date': '9 Jun 2023',
      'title': 'Serendipitous Whispers of Enchanted Moonlight',
      'total': 'N16,098',
      'orderNo': '#12348901',
      'orderBy': 'Faith Awokunle',
      'status': 'all',
    },
    // Add more orders here
  ];

  @override
  Widget build(BuildContext context) {
    List<Map<String, String>> filteredOrders = orders.where((order) {
      if (status == 'all') return true;
      return order['status'] == status;
    }).toList();

    return ListView.builder(
      itemCount: filteredOrders.length,
      itemBuilder: (context, index) {
        var order = filteredOrders[index];
        return Card(
          margin: const EdgeInsets.all(10),
          child: ListTile(
            leading: Image.network(
              'https://via.placeholder.com/150', // Replace with your image URL
              width: 50,
              height: 50,
              fit: BoxFit.cover,
            ),

            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Order Date: ${order['date']}',
                  style: const TextStyle(color: Colors.grey),
                ),
                const SizedBox(height: 4),
                Text(
                  order['title']!,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Total: ${order['total']}',
                      style: const TextStyle(color: Colors.grey),
                    ),
                    Text(
                      'Order No: ${order['orderNo']}',
                      style: const TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  'Order By: ${order['orderBy']}',
                  style: const TextStyle(color: Colors.grey),
                ),
                const SizedBox(height: 4),
                ElevatedButton(
                  onPressed: () {
                    // Add your mark as fulfilled logic here
                    Navigator.push(
                      context,
                      MaterialPageRoute<void>(
                        builder: (BuildContext context) =>
                            const OrderFulfillment(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                      shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.all(Radius.circular(4)))),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      order['status'] == 'completed'
                          ? 'Order fulfilled'
                          : 'Mark as fulfilled',
                      style: TextStyle(
                          color: order['status'] == 'completed'
                              ? Colors.grey
                              : Colors.white),
                    ),
                  ),
                ),
              ],
            ),
            // trailing:
          ),
        );
      },
    );
  }
}
