import 'package:flutter/material.dart';
import 'package:twogeda/screens/commerce/presentation/sell_an_item/create_a_business.dart';
import 'package:twogeda/screens/commerce/widgets/labeledradio.dart';

class CreateAStore extends StatefulWidget {
  const CreateAStore({super.key});

  @override
  State<CreateAStore> createState() => _CreateAStoreState();
}

class _CreateAStoreState extends State<CreateAStore> {
  bool _isRadioSelected = false;

  bool? iscompany;

  Widget _buildOptionCard(String title) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Text(
          title,
          style: const TextStyle(fontSize: 18),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final gap = SizedBox(
      height: size.height * .2,
    );
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            height: size.height * .4,
            width: size.width * .6,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                image: const DecorationImage(
                    fit: BoxFit.fill,
                    image: AssetImage("assets/create_a_store.png"))),
          ),
          const Text(
            "Welcome to Commerce",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
          ),
          const Text(
            "Ready to transform your business?",
            style: TextStyle(fontWeight: FontWeight.normal, fontSize: 16),
          ),
          const Text(
            "Choose your path below",
            style: TextStyle(fontWeight: FontWeight.normal, fontSize: 16),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <LabeledRadio>[
              LabeledRadio(
                label: 'Company',
                padding: const EdgeInsets.symmetric(horizontal: 5.0),
                value: true,
                groupValue: _isRadioSelected,
                onChanged: (bool newValue) {
                  setState(() {
                    _isRadioSelected = newValue;
                  });
                },
              ),
              LabeledRadio(
                label: 'Individual',
                padding: const EdgeInsets.symmetric(horizontal: 5.0),
                value: false,
                groupValue: _isRadioSelected,
                onChanged: (bool newValue) {
                  setState(() {
                    _isRadioSelected = newValue;
                  });
                },
              ),
            ],
          ),
          gap,
          Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute<void>(
                        builder: (BuildContext context) =>
                            const CreateABusiness(),
                      ),
                    );
                  },
                  // onPressed: _submit,
                  style: ElevatedButton.styleFrom(
                      fixedSize: Size(size.width * .8, size.width * .09),
                      textStyle: const TextStyle(color: Colors.white)),
                  child: const Text('Continue',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                      )),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Already have an account? "),
                  TextButton(
                    onPressed: () {},
                    // onPressed: _submit,
                    style: TextButton.styleFrom(
                        textStyle: const TextStyle(color: Colors.white)),
                    child: const Text('Login',
                        textAlign: TextAlign.center, style: TextStyle()),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
