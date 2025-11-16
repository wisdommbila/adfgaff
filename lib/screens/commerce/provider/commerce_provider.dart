import 'dart:convert';

import 'package:api/api_calls/commerce.dart';
// import 'package:api/models/commerce/product/product.dart';
import 'package:api/models/commerce/stores/stores.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:twogeda/constants/app_constants.dart';
import 'package:twogeda/core/app_export.dart';
// import 'package:twogeda/models/product_model.dart';
import 'package:twogeda/screens/auth/token_manager.dart';

import '../../../utils/snackbar.dart';
import '../model/cart.dart';
import '../model/product.dart';

class CommerceProvider extends ChangeNotifier {
  /// ---- Post products --------
  TextEditingController productNameController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  TextEditingController itemPriceController = TextEditingController();
  TextEditingController itemsinstoreController = TextEditingController();
  String itemcategory = '';
  String itemlocation = '';
  List variation = [
    {"size": null},
    {"color": null},
    {"weight": null},
  ];

  TextEditingController emailOrPhoneNumberController = TextEditingController();
  bool isManagestorescreen = false;
  String selectedCurrency = "₦";
  List<String> currenys = ["₦", "£", "\$"];

  void onchangeCurrency(String? currency) {
    if (currency != null) {
      selectedCurrency = currency;
    }
    notifyListeners();
  }

  int storeid = 0;

  String _selectedProductVariation = "Select Variation";
  bool _isLoading = false;
  bool _cartonloading = false;
  bool _onStoreloading = false;
  bool _productisloading = false;

  get isLoading => _isLoading;
  get cartisloading => _cartonloading;
  get onStoreloading => _onStoreloading;
  get productisloading => _productisloading;
  String error = '';
  bool resolvedwitherror = false;
  List<Product> productsap = [];

  CommerceCalls commerceCalls = CommerceCalls();

  final List<String> _productVariations = [
    "Select Variation",
    "Size",
    "Colour",
    "Weight"
  ];
  List productsapi = [];
  List<Cart> cartapi = [];
  List<Store> storeapi = [];
  List<Product> storeitems = [];
  Product? aProductapi;
  List<int> categories = [];

  Map<int, List<Map<String, dynamic>>> categorizedProducts = {};

  final List<int> sizes = [24, 26, 28, 30, 32, 34, 36, 38, 40, 42, 44];
  final List<String> colors = [
    "Black",
    "White",
    "Blue",
    "yellow",
    "Red",
    "Green",
    "Purple",
    "Pink"
  ];
  final List<String> weight = [
    "small",
    "Medium",
    "Large",
  ];
  void initializessize() {
    for (var size in sizes) {
      selectedSizes[size] = false;
    }
    notifyListeners();
  }

  void initializesweight() {
    for (var size in sizes) {
      selectedSizes[size] = false;
    }
    notifyListeners();
  }

  void toggleSize(int size) {
    print("toggled $size");
    selectedSizes[size] = !selectedSizes[size]!;
    notifyListeners();
  }

  void toggleColors(String color) {
    selectedColors[color] = !selectedColors[color]!;
    notifyListeners();
  }

  void toggleWeight(String weight) {
    selectedWeights[weight] = !selectedWeights[weight]!;
    notifyListeners();
  }

  Map<String, Map> selectedvariations = {};

  void addvariation(String name) {
    Map values = name == "Size"
        ? selectedSizes
        : name == "Colour"
            ? selectedColors
            : selectedWeights;
    selectedvariations[name] = values;
    notifyListeners();
  }

  Map<int, bool> selectedSizes = {
    24: false,
    26: false,
    28: false,
    30: false,
    32: false,
    34: false,
    36: false,
    38: false,
    40: false,
    42: false,
    44: false
  };
  Map<String, bool> selectedWeights = {
    "small": false,
    "Medium": false,
    "Large": false,
  };
  Map<String, bool> selectedColors = {
    "Black": false,
    "White": false,
    "Blue": false,
    "yellow": false,
    "Red": false,
    "Green": false,
    "Purple": false,
    "Pink": false
  };

  Map<String, Map<String, bool>> categorywithimageMap = {
    phoneimg: {"Phone": false},
    automobileimg: {"Automobile": false},
    beautyimg: {"Beauty": false},
    foodimg: {"Food": false},
    recreationimg: {"Recreation": false},
    homeandpropertyimg: {"Homes and property": false},
    furnitureimg: {"Furniture": false},
    clothingimg: {"Clothing": false},
    electronicimg: {"Electronic": false},
    kidsandtoysimg: {"Kids and toys": false},
    healthandfitnessimg: {"Health and fitness": false},
    othersimg: {"Others": false},
  };
  void update() {
    notifyListeners();
  }

  bool validatepage(int currentpage) {
    if (currentpage == 0) {
      return productNameController.text.isNotEmpty &&
          descriptionController.text.isNotEmpty &&
          selectedCategoryTitle != null &&
          itemPriceController.text.isNotEmpty &&
          selectedStateKey != null;
    } else {
      return true;
    }
  }

  String? selectedCategoryKey;
  String? selectedCategoryTitle;
  Map<String, bool> states = {
    "Show all": false,
    "Abia": false,
    "Adamawa": false,
    "Akwa Ibom": false,
    "Anambra": false,
    "Bauchi": false,
    "Bayelsa": false,
    "Benue": false,
    "Borno": false,
    "Cross River": false,
    "Delta": false,
    "Ebonyi": false,
    "Edo": false,
  };

  String? selectedStateKey;

  void onStateChanged(String key, bool value) {
    states.updateAll((key, value) => false);

    if (key == "Show all") {
      // states.updateAll((key, value) => true);
    } else {
      states[key] = value;
      selectedStateKey = key;
    }
    notifyListeners();
  }

  final ImagePicker picker = ImagePicker();
  List<XFile>? imageFilesList = [];

  Future<void> pickImage() async {
    final List<XFile> selectedImages = await picker.pickMultiImage();
    imageFilesList!.addAll(selectedImages);
    notifyListeners();
  }

  void onCategoryChanged(String key, String title) {
    selectedCategoryKey = key;
    selectedCategoryTitle = title;
    notifyListeners();
  }

  double rating = 0;
  void setrating(double productrating) {
    rating = productrating;
    notifyListeners();
  }

  void showsuccessorFailure() {}
  void showpreviewDialogy(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CustomImageView(
                height: 150,
                imagePath: ImageConstant.success,
              ),
              const SizedBox(height: 10),
              const Text(
                "Hooray! your promotion campain has officially \nbegun! Get ready to witness the impact of your \nfantastic deals and watch your product grow. Here's to a  \nsuccessful and rewarding campaign!",
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.all(Radius.circular(4)),
                          ),
                        ),
                        onPressed: () {},
                        child: const Padding(
                          padding: EdgeInsets.all(8.0),
                          child: Text(
                            "View in outlet",
                            style: TextStyle(color: Colors.white, fontSize: 12),
                          ),
                        )),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          shape: const RoundedRectangleBorder(
                            side: BorderSide(
                              color: mypurple,
                            ),
                            borderRadius: BorderRadius.all(Radius.circular(4)),
                          ),
                        ),
                        onPressed: () {},
                        child: const Padding(
                          padding: EdgeInsets.symmetric(vertical: 8.0),
                          child: Text(
                            "Back to feeds",
                            style: TextStyle(color: mypurple, fontSize: 12),
                          ),
                        )),
                  ),
                ],
              )
            ],
          ),
        );
      },
    );
  }

  void postRating(int product, int rating, String review) async {
    try {
      final authToken = await TokenManager().getToken();

      final response =
          await commerceCalls.postrating(authToken!, product, rating, review);
    } catch (e) {
      error = e.toString();
    }
    error = commerceCalls.commerceError;
    if (error != '') {
      hideSnackBar();
      showsnackBar(error);
      resolvedwitherror = true;
    }
    _isLoading = false;
    notifyListeners();
  }

  void fetchProducts(String authToken) async {
    _isLoading = true;
    resolvedwitherror = false;
    error = '';
    notifyListeners();
    try {
      final List products = await commerceCalls.getAllProduct(authToken);
      productsapi = products;

      // sort Products into categories
      for (var product in products) {
        int category = product['category'];
        if (!categorizedProducts.containsKey(category)) {
          categorizedProducts[category] = [];
          categories.add(category);
        }
        categorizedProducts[category]!.add(product);
      }
    } catch (e) {
      error = e.toString();
    }
    error = commerceCalls.commerceError;
    if (error != '') {
      hideSnackBar();
      showsnackBar(error);
      resolvedwitherror = true;
    }
    _isLoading = false;
    notifyListeners();
  }

  /// ------------------- Cart --------------------------
  void printhello() {
    print("hello");
  }

  void fetchCart() async {
    final authToken = await TokenManager().getToken();
    _cartonloading = true;
    resolvedwitherror = false;
    error = '';
    notifyListeners();
    try {
      final cartresponse = await commerceCalls.getCarts(authToken!);
      if (cartresponse.statusCode == 200) {
        List result = cartresponse.data;
        final List<Cart?> cartItems = result
            .map((items) {
              try {
                final data = Cart.fromJson(items);
                cartapi.add(data);
                // print(data);
                return data;
              } catch (e) {
                print("Error in fromJson: $e");
                return null;
              }
            })
            .where((item) => item != null)
            .toList();
      } else {
        throw cartresponse.data;
      }
    } catch (e) {
      error = e.toString();
    }
    error = commerceCalls.commerceError;
    if (error != '') {
      hideSnackBar();
      showsnackBar(error);
      resolvedwitherror = true;
    }
    _cartonloading = false;
    notifyListeners();
  }

  void addtoCart(product, int quantity) async {
    final authToken = await TokenManager().getToken();
    final data = jsonEncode(product);
    _cartonloading = true;
    resolvedwitherror = false;
    error = '';
    notifyListeners();
    try {
      final products = await commerceCalls.postCart(
        authToken!,
        data,
      );
      error = commerceCalls.commerceError;
    } catch (e) {
      error = e.toString();
    }
    error = commerceCalls.commerceError;
    if (error != '') {
      showsnackBar(error);
      hideSnackBar();
      resolvedwitherror = true;
    }
    _cartonloading = false;

    notifyListeners();
  }

//---------- Stores ------------
  void getstores() async {
    final authToken = await TokenManager().getToken();
    _onStoreloading = true;
    resolvedwitherror = false;
    error = '';
    notifyListeners();
    try {
      final stores = await commerceCalls.getStores(authToken!);
      // print(stores);
      storeapi = stores.map((store) => Store.fromJson(store)).toList();
    } catch (e) {
      error = e.toString();
    }
    error = commerceCalls.commerceError;
    if (error != '') {
      hideSnackBar();
      showsnackBar(error);
      resolvedwitherror = true;
    }
    _onStoreloading = false;
    notifyListeners();
  }

  void createaStore(String storename, String description) async {
    final authToken = await TokenManager().getToken();
    _onStoreloading = true;
    resolvedwitherror = false;
    error = '';
    notifyListeners();
    try {
      final stores =
          await commerceCalls.postStores(authToken!, storename, description);
      print(stores.data);
      print(stores.statusCode);
      if (stores.data != null) {
        hideSnackBar();
        showsnackBar("Succesfully create $storename");
      }
    } catch (e) {
      error = e.toString();
    }
    error = commerceCalls.commerceError;
    if (error != '') {
      hideSnackBar();
      showsnackBar(error);
      resolvedwitherror = true;
    }
    _onStoreloading = false;
    notifyListeners();
  }

  void deleteStores(int id) async {
    final authToken = await TokenManager().getToken();
    _onStoreloading = true;
    resolvedwitherror = false;
    error = '';
    notifyListeners();
    try {
      final isstoresdeleted = await commerceCalls.deleteStores(authToken!, id);

      if (isstoresdeleted) {
        hideSnackBar();
        showsnackBar("Successfully deleted Store");
      } else {
        hideSnackBar();
        showsnackBar("Failed deleting stores. Try again");
      }
      getstores();
      _onStoreloading = false;
    } catch (e) {
      error = e.toString();
    }
    error = commerceCalls.commerceError;
    if (error != '') {
      hideSnackBar();
      showsnackBar(error);
      resolvedwitherror = true;
    }
    _onStoreloading = false;
    notifyListeners();
  }

  void getproduct(int id) async {
    print("product");

    // aProductapi = null;
    final authToken = await TokenManager().getToken();
    _productisloading = true;
    resolvedwitherror = false;
    error = '';
    notifyListeners();
    try {
      final product = await commerceCalls.getproductbyId(authToken!, id);
      print(product);
      aProductapi = Product.fromJson(product);
      _productisloading = false;
    } catch (e) {
      error = e.toString();
    }
    error = commerceCalls.commerceError;
    if (error != '') {
      hideSnackBar();
      showsnackBar(error);
      resolvedwitherror = true;
    }
    _onStoreloading = false;
    notifyListeners();
  }

  int? selectedcategor;
  int currenttab = 0;

  void setselectedcategory(int category) {
    print(category);
    selectedcategor = category;
    notifyListeners();
  }

  void clearselectedcategory() {
    selectedcategor = null;
    notifyListeners();
  }

  void gotomanagestore(int storeidwidget) {
    selectedcategor = categoryMap.keys.length + 1;
    storeid = storeidwidget;
    notifyListeners();
  }

  void removemanagestore() {
    isManagestorescreen = false;
    notifyListeners();
  }

// int,[] of product map
  void sortProductsByCategory() {
    categorizedProducts.clear();
    for (var product in productsapi) {
      int category = product['category'];
      if (!categorizedProducts.containsKey(category)) {
        categorizedProducts[category] = [];
        categories.add(category);
      }
      categorizedProducts[category]!.add(product);
    }
    notifyListeners();
  }

  Map<String, dynamic> categoryMap = {
    phoneimg: "Phone",
    automobileimg: "Automobile",
    beautyimg: "Beauty",
    foodimg: "Food",
    recreationimg: "Recreation",
    homeandpropertyimg: "Homes",
    furnitureimg: "Furniture",
    clothingimg: "Clothing",
    electronicimg: "Electronic",
    kidsandtoysimg: "Kids and toys",
    healthandfitnessimg: "Health and fitness",
    othersimg: "Others",
  };

  String get selectedProductVariation => _selectedProductVariation;
  List<String> get productVariations => _productVariations;

  void setSelectedProductVariation(String newValue) {
    _selectedProductVariation = newValue;
    notifyListeners();
  }
}
