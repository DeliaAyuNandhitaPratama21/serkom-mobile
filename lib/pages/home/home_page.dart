import 'dart:async';
import 'package:cafenest_app/models/product_model.dart';
import 'package:cafenest_app/services/auth_service.dart';
import 'package:cafenest_app/services/firestore_service.dart';
import 'package:cafenest_app/widgets/product_card.dart';
import 'package:flutter/material.dart';
import 'package:cafenest_app/widgets/custom_bottom_navbar.dart';
import 'package:cafenest_app/widgets/custom_textfield.dart';
import 'package:cafenest_app/theme/app_theme.dart';
import 'package:flutter/services.dart';
import 'package:cafenest_app/pages/product/product_detail_page.dart';
import 'package:cafenest_app/pages/product/recommendation_page.dart';
import 'package:cafenest_app/pages/product/product_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final user = AuthService.instance.currentUser;

  final TextEditingController searchController = TextEditingController();

  String searchQuery = "";

  final PageController _pageController = PageController();

  final ValueNotifier<int> currentBanner = ValueNotifier<int>(0);

  int currentIndex = 0;

  Widget sectionTitle(String title, {String? action, VoidCallback? onTap}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: Theme.of(context).textTheme.titleLarge),
        if (action != null)
          TextButton(
            onPressed: onTap,
            child: Text(
              action,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
      ],
    );
  }

  Widget categoryItem(IconData icon, String title) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          PageRouteBuilder(
            pageBuilder: (_, __, ___) => ProductPage(initialCategory: title),
            transitionDuration: Duration.zero,
            reverseTransitionDuration: Duration.zero,
          ),
        );
      },
      child: Column(
        children: [
          Container(
            height: 65,
            width: 65,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 8,
                  offset: Offset(0, 3),
                ),
              ],
            ),
            child: Icon(icon, color: AppColors.primary, size: 32),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _promoCard(String title, String subtitle, Color color, String image) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 2),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(22),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 12,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: Stack(
          children: [
            /// Background gambar
            Positioned.fill(child: Image.asset(image, fit: BoxFit.cover)),

            /// Overlay biar tulisan tetap kebaca
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                    colors: [
                      AppColors.primary.withOpacity(0.72),
                      AppColors.primary.withOpacity(0.20),
                    ],
                  ),
                ),
              ),
            ),

            /// Isi banner
            Padding(
              padding: const EdgeInsets.all(22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    title,
                    style: Theme.of(
                      context,
                    ).textTheme.headlineMedium?.copyWith(color: Colors.white),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    subtitle,
                    style: Theme.of(
                      context,
                    ).textTheme.bodyLarge?.copyWith(color: Colors.white70),
                  ),

                  const SizedBox(height: 24),

                  SizedBox(
                    width: 140,
                    height: 45,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: color,
                        minimumSize: const Size(140, 45),
                      ),
                      child: const Text("Order"),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Timer? _timer;

  @override
  void initState() {
    super.initState();

    _timer = Timer.periodic(const Duration(seconds: 3), (_) {
      if (!_pageController.hasClients) return;

      int next = currentBanner.value + 1;

      if (next == 3) next = 0;

      _pageController.animateToPage(
        next,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    });

    _pageController.addListener(() {
      final page = _pageController.page?.round() ?? 0;

      if (page != currentBanner.value) {
        currentBanner.value = page;
      }
    });
  }

  @override
  void dispose() {
    currentBanner.dispose();
    _timer?.cancel();
    _pageController.dispose();
    searchController.dispose();
    super.dispose();
  }

  void changeTab(int index) {
    if (index == currentIndex) return;

    switch (index) {
      case 0:
        break;

      case 1:
        Navigator.pushNamed(context, "/product");
        break;

      case 2:
        Navigator.pushNamed(context, "/cart");
        break;

      case 3:
        Navigator.pushNamed(context, "/history");
        break;

      case 4:
        Navigator.pushNamed(context, "/profile");
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: RefreshIndicator(
        onRefresh: () async {
          setState(() {});
        },
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            // HEADER
            Container(
              padding: EdgeInsets.fromLTRB(
                20,
                MediaQuery.of(context).padding.top + 20,
                20,
                25,
              ),
              decoration: const BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      const CircleAvatar(
                        radius: 26,
                        backgroundColor: Colors.white,
                        child: Icon(
                          Icons.person,
                          color: AppColors.primary,
                          size: 30,
                        ),
                      ),

                      const SizedBox(width: 12),

                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Halo, ${user?.displayName ?? "Guest"}",
                              style: Theme.of(context).textTheme.titleLarge
                                  ?.copyWith(color: Colors.white),
                            ),

                            const SizedBox(height: 3),

                            Text(
                              "Mau ngopi apa hari ini? ☕",
                              style: Theme.of(context).textTheme.bodyMedium
                                  ?.copyWith(color: Colors.white70),
                            ),
                          ],
                        ),
                      ),

                      IconButton(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.notifications_none,
                          color: Colors.white,
                          size: 28,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 25),

                  CustomTextField(
                    hint: "Cari menu favoritmu...",
                    controller: searchController,
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: const Icon(Icons.tune),
                    onChanged: (value) {
                      setState(() {
                        searchQuery = value.toLowerCase();
                      });
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 190,
                    child: PageView(
                      controller: _pageController,
                      children: [
                        _promoCard(
                          "Diskon 30%",
                          "Semua Coffee",
                          AppColors.primary,
                          "assets/images/banner1.png",
                        ),

                        _promoCard(
                          "Buy 1 Get 1",
                          "Weekend Only",
                          AppColors.primary,
                          "assets/images/banner2.png",
                        ),

                        _promoCard(
                          "Gratis Dessert",
                          "Min. Belanja 100K",
                          AppColors.primary,
                          "assets/images/banner3.png",
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 15),

                  ValueListenableBuilder<int>(
                    valueListenable: currentBanner,
                    builder: (context, banner, _) {
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(
                          3,
                          (index) => AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            width: banner == index ? 18 : 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: banner == index
                                  ? AppColors.primary
                                  : AppColors.border,
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 20),

                  sectionTitle("Kategori"),

                  const SizedBox(height: 15),

                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        categoryItem(Icons.grid_view_rounded, "Semua"),
                        const SizedBox(width: 12),
                        categoryItem(Icons.coffee, "Coffee"),
                        const SizedBox(width: 12),
                        categoryItem(Icons.local_cafe, "Non Coffee"),
                        const SizedBox(width: 12),
                        categoryItem(Icons.restaurant, "Food"),
                        const SizedBox(width: 12),
                        categoryItem(Icons.cookie, "Dessert"),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  sectionTitle(
                    "Rekomendasi",
                    action: "Lihat Semua",
                    onTap: () {
                      Navigator.push(
                        context,
                        PageRouteBuilder(
                          pageBuilder: (_, __, ___) =>
                              const RecommendationPage(),
                          transitionDuration: Duration.zero,
                          reverseTransitionDuration: Duration.zero,
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 15),

                  StreamBuilder<List<ProductModel>>(
                    stream: FirestoreService.instance.streamProducts(),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(
                          child: Padding(
                            padding: EdgeInsets.all(40),
                            child: CircularProgressIndicator(),
                          ),
                        );
                      }

                      if (!snapshot.hasData || snapshot.data!.isEmpty) {
                        return const Padding(
                          padding: EdgeInsets.symmetric(vertical: 30),
                          child: Center(child: Text("Belum ada menu.")),
                        );
                      }

                      final allProducts = snapshot.data!;

                      // Tampilkan hanya produk best seller di Home
                      List<ProductModel> products = allProducts
                          .where((product) => product.isPopular)
                          .toList();

                      // Tetap bisa dicari dari Home
                      if (searchQuery.isNotEmpty) {
                        products = products
                            .where(
                              (product) => product.name.toLowerCase().contains(
                                searchQuery,
                              ),
                            )
                            .toList();
                      }

                      // Tampilkan maksimal 4 produk di Home
                      products = products.take(4).toList();

                      if (products.isEmpty) {
                        return const Padding(
                          padding: EdgeInsets.symmetric(vertical: 30),
                          child: Center(
                            child: Text(
                              "Menu tidak ditemukan",
                              style: TextStyle(fontSize: 16),
                            ),
                          ),
                        );
                      }

                      return GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        padding: const EdgeInsets.only(bottom: 20),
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
                                      ProductDetailPage(
                                        product: products[index],
                                      ),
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
                ],
              ),
            ),
          ],
        ),
      ),

      bottomNavigationBar: CustomBottomNavbar(
        currentIndex: currentIndex,
        onTap: changeTab,
      ),
    );
  }
}
