import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:twogeda/constants/app_constants.dart';
import 'package:twogeda/screens/commerce/provider/commerce_provider.dart';

class SortByCategory extends StatefulWidget {
  const SortByCategory({super.key});

  @override
  State<SortByCategory> createState() => _SortByCategoryState();
}

class _SortByCategoryState extends State<SortByCategory> {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Sort by Category",
          style: TextStyle(
              color: Colors.purple), // Replace 'mypurple' with Colors.purple
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        surfaceTintColor: Colors.white,
        shadowColor: Colors.grey,
        elevation: 1.0,
      ),
      bottomNavigationBar: Padding(
        padding:
            const EdgeInsets.only(bottom: 16.0, left: 16, right: 16, top: 4),
        child: ElevatedButton(
          onPressed: () {
            Navigator.pop(context);
          },
          style: ElevatedButton.styleFrom(
              fixedSize: Size(size.width * .8, size.width * .09),
              textStyle: const TextStyle(color: Colors.white)),
          child: const Text('Save', style: TextStyle(color: Colors.white)),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Consumer<CommerceProvider>(
          builder: (context, commerceProvider, child) {
            List<String> keys =
                commerceProvider.categorywithimageMap.keys.toList();
            print(keys);
            return ListView.builder(
              itemCount: keys.length,
              itemBuilder: (context, index) {
                String key = keys[index];
                print(key);

                // Get the inner map
                Map<String, bool> innerMap =
                    commerceProvider.categorywithimageMap[key]!;
                List<String> innerKeys = innerMap.keys.toList();

                // Iterate over the inner map entries
                return Column(
                  children: innerKeys.map((title) {
                    print(title);
                    return RadioListTile<String>(
                      title: Row(
                        children: [
                          Image.asset(key),
                          const SizedBox(width: 8),
                          Text(title),
                        ],
                      ),
                      controlAffinity: ListTileControlAffinity.trailing,
                      value: title,
                      groupValue: commerceProvider.selectedCategoryTitle,
                      onChanged: (String? value) {
                        if (value != null) {
                          commerceProvider.onCategoryChanged(key, value);
                        }
                      },
                    );
                  }).toList(),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
