import 'package:cafenest_app/models/product_model.dart';
import 'package:cafenest_app/pages/product/product_detail_page.dart';
import 'package:cafenest_app/services/firestore_service.dart';
import 'package:cafenest_app/theme/app_theme.dart';
import 'package:cafenest_app/widgets/product_card.dart';
import 'package:flutter/material.dart';
import 'package:cafenest_app/pages/cart/cart_page.dart';
import 'package:cafenest_app/pages/history/history_page.dart';
import 'package:cafenest_app/pages/home/home_page.dart';
import 'package:cafenest_app/pages/profile/profile_page.dart';
import 'package:cafenest_app/widgets/custom_bottom_navbar.dart';

class ProductPage extends StatefulWidget {
  final String initialCategory;

  const ProductPage({super.key, this.initialCategory = "Semua"});

  @override
  State<ProductPage> createState() => _ProductPageState();
}

class _ProductPageState extends State<ProductPage> {
  String search = "";
  late String selectedCategory;

  final List<String> categories = [
    "Semua",
    "Coffee",
    "Non Coffee",
    "Food",
    "Dessert",
  ];

  @override
  void initState() {
    super.initState();
    selectedCategory = widget.initialCategory;
  }

  void changeTab(int index) {
    if (index == 1) return;

    Widget page;

    switch (index) {
      case 0:
        page = const HomePage();
        break;
      case 1:
        page = const ProductPage();
        break;
      case 2:
        page = const CartPage();
        break;
      case 3:
        page = const HistoryPage();
        break;
      case 4:
        page = const ProfilePage();
        break;
      default:
        page = const HomePage();
    }

    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        pageBuilder: (_, __, ___) => page,
        transitionDuration: Duration.zero,
        reverseTransitionDuration: Duration.zero,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(65),
        child: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: AppColors.primary,
          elevation: 0,
          centerTitle: true,

          title: Text(
            "Menu",
            style: Theme.of(context).appBarTheme.titleTextStyle?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(
                hintText: "Cari menu...",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
              ),
              onChanged: (value) {
                setState(() {
                  search = value.toLowerCase();
                });
              },
            ),

            const SizedBox(height: 20),

            SizedBox(
              height: 40,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                separatorBuilder: (_, __) => const SizedBox(width: 10),
                itemBuilder: (context, index) {
                  final category = categories[index];

                  return ChoiceChip(
                    label: Text(category),
                    selected: selectedCategory == category,
                    showCheckmark: false,
                    onSelected: (_) {
                      setState(() {
                        selectedCategory = category;
                      });
                    },
                    selectedColor: AppColors.primary,
                    labelStyle: TextStyle(
                      color: selectedCategory == category
                          ? Colors.white
                          : Colors.black,
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: StreamBuilder<List<ProductModel>>(
                stream: FirestoreService.instance.streamProducts(),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  List<ProductModel> products = snapshot.data!;

                  if (selectedCategory != "Semua") {
                    products = products
                        .where((e) => e.category == selectedCategory)
                        .toList();
                  }

                  if (search.isNotEmpty) {
                    products = products
                        .where((e) => e.name.toLowerCase().contains(search))
                        .toList();
                  }

                  if (products.isEmpty) {
                    return const Center(child: Text("Menu tidak ditemukan"));
                  }

                  return GridView.builder(
                    itemCount: products.length,

                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 15,
                          mainAxisSpacing: 15,
                          mainAxisExtent: 260,
                        ),

                    itemBuilder: (context, index) {
                      return ProductCard(
                        product: products[index],
                        onTap: () {
                          Navigator.push(
                            context,
                            PageRouteBuilder(
                              pageBuilder: (_, __, ___) =>
                                  ProductDetailPage(product: products[index]),
                              transitionDuration: Duration.zero,
                              reverseTransitionDuration: Duration.zero,
                            ),
                          );
                        },
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: CustomBottomNavbar(
        currentIndex: 1,
        onTap: changeTab,
      ),
    );
  }
}
