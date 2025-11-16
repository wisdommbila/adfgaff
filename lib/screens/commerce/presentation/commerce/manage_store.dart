import 'package:api/models/commerce/stores/stores.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:twogeda/screens/commerce/presentation/sell_an_item/create_a_business.dart';
import 'package:twogeda/screens/commerce/presentation/sell_an_item/create_a_store.dart';
import 'package:twogeda/screens/commerce/presentation/sell_an_item/mystore.dart';
import 'package:twogeda/screens/commerce/provider/commerce_provider.dart';
import 'package:twogeda/screens/commerce/widgets/store_component.dart';
import 'package:twogeda/screens/home/widget/error_widget.dart';

import '../../../home/widget/home_shimmers.dart';

class ManageStore extends StatefulWidget {
  const ManageStore({super.key});

  @override
  State<ManageStore> createState() => _ManageStoreState();
}

class _ManageStoreState extends State<ManageStore> {
  @override
  void initState() {
    super.initState();
    Provider.of<CommerceProvider>(context, listen: false).getstores();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute<void>(
              builder: (BuildContext context) => const CreateAStore(),
            ),
          );
        },
        backgroundColor: const Color(0xff4e0ca2),
        shape: const CircleBorder(),
        child: const Icon(Icons.add, color: Colors.white),
      ),
      body: Consumer<CommerceProvider>(
          builder: (context, commerceProvider, child) {
        if (commerceProvider.onStoreloading) {
          return const HomeShimmers();
          // return const Center(child: CircularProgressIndicator());
        } else if (commerceProvider.storeapi.isEmpty) {
          return const CustomErrorWidget(
              title: 'No Store available, Create New');

          // return const Center(child: Text('No Store available, Create New'));
        } else {
          final int totalstores = commerceProvider.storeapi.length;
          final List<Store> stores = commerceProvider.storeapi;
          return ListView.builder(
            itemCount: totalstores,
            shrinkWrap: true,
            itemBuilder: (context, index) {
              final Store store = stores[index];
              return InkWell(
                onTap: () {
                  Navigator.push<void>(
                    context,
                    MaterialPageRoute<void>(
                      builder: (BuildContext context) => MyStore(
                        storeid: store.id,
                      ),
                    ),
                  );
                  // Provider.of<CommerceProvider>(context, listen: false)
                  //     .gotomanagestore(store.id);
                },
                child: StoreComponent(
                  name: store.name,
                  description: store.description,
                  imgurl: store.storeImage,
                  id: store.id,
                ),
              );
            },
          );
        }
      }),
    );
  }
}
