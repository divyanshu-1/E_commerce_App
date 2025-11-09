import 'package:flutter/material.dart';
import 'package:e_commerce/screens/product_detail_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({Key? key}) : super(key: key);

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<Map<String, String>> _searchResults = [];
  bool _isSearching = false;

  final List<Map<String, String>> _allProducts = [
    // Sports
    {
      'title': 'Volleyball',
      'brand': 'Spartan',
      'assetPath': 'assets/images/volleyball.jpg',
      'price': '\$150 - \$200',
      'category': 'Sports',
      'description':
          'Nike Air Zoom running shoes with responsive cushioning and breathable mesh upper. Perfect for long-distance running and training sessions.',
    },
    {
      'title': 'Adidas Football',
      'brand': 'Adidas',
      'assetPath': 'assets/images/football.jpg',
      'price': '\$30 - \$50',
      'category': 'Sports',
      'description':
          'Official match football with superior grip and durability. FIFA-approved design for professional and amateur play.',
    },
    {
      'title': 'Cricket Bat',
      'brand': 'SG',
      'assetPath': 'assets/images/bat.jpg',
      'price': '\$70 - \$90',
      'category': 'Sports',
      'description':
          'Premium non-slip yoga mat with extra cushioning. Eco-friendly material, perfect for yoga, pilates, and floor exercises.',
    },
    {
      'title': 'Tennis Racket',
      'brand': 'Wilson',
      'assetPath': 'assets/images/tennisracket.jpg',
      'price': '\$120 - \$180',
      'category': 'Sports',
      'description':
          'Professional-grade tennis racket with carbon fiber frame. Excellent power and control for intermediate to advanced players.',
    },
    // Furniture
    {
      'title': 'Modern Sofa',
      'brand': 'IKEA',
      'assetPath': 'assets/images/modernsofa.jpg',
      'price': '\$599 - \$899',
      'category': 'Furniture',
      'description':
          'Contemporary 3-seater sofa with premium fabric upholstery. Comfortable cushions and sturdy wooden frame for lasting durability.',
    },
    {
      'title': 'Office Chair',
      'brand': 'Herman Miller',
      'assetPath': 'assets/images/officechair.jpg',
      'price': '\$450 - \$650',
      'category': 'Furniture',
      'description':
          'Ergonomic office chair with adjustable lumbar support and armrests. Breathable mesh back for all-day comfort.',
    },
    {
      'title': 'Dining Table',
      'brand': 'West Elm',
      'assetPath': 'assets/images/dining_table.jpg',
      'price': '\$799 - \$1200',
      'category': 'Furniture',
      'description':
          'Solid wood dining table seats 6-8 people. Classic design with durable finish, perfect for family gatherings.',
    },
    {
      'title': 'Bookshelf',
      'brand': 'Crate & Barrel',
      'assetPath': 'assets/images/bookshelf.jpg',
      'price': '\$250 - \$400',
      'category': 'Furniture',
      'description':
          '5-tier wooden bookshelf with ample storage space. Modern minimalist design fits any room decor.',
    },
    // Electronics
    {
      'title': 'MacBook Pro',
      'brand': 'Apple',
      'assetPath': 'assets/images/mackbook.jpg',
      'price': '\$1999 - \$2999',
      'category': 'Electronics',
      'description':
          'MacBook Pro with M2 chip, 16GB RAM, and 512GB SSD. Stunning Retina display and all-day battery life for professionals.',
    },
    {
      'title': 'AirPods Pro',
      'brand': 'Apple',
      'assetPath': 'assets/images/airpods.jpg',
      'price': '\$249 - \$299',
      'category': 'Electronics',
      'description':
          'Wireless earbuds with active noise cancellation and transparency mode. Spatial audio and adaptive EQ for immersive sound.',
    },
    {
      'title': 'Smart Watch',
      'brand': 'Samsung',
      'assetPath': 'assets/images/smartwatch.jpg',
      'price': '\$299 - \$449',
      'category': 'Electronics',
      'description':
          'Galaxy Watch with fitness tracking, heart rate monitor, and sleep tracking. Water-resistant with 40+ hour battery life.',
    },
    {
      'title': 'Tablet 10"',
      'brand': 'Samsung',
      'assetPath': 'assets/images/tablet.jpg',
      'price': '\$349 - \$499',
      'category': 'Electronics',
      'description':
          'Android tablet with 10-inch display, 128GB storage. Perfect for streaming, reading, and productivity on the go.',
    },
    // Clothes
    {
      'title': 'Denim Jacket',
      'brand': 'Levi\'s',
      'assetPath': 'assets/images/denimjacket.jpg',
      'price': '\$80 - \$120',
      'category': 'Clothes',
      'description':
          'Classic denim jacket with button closure and chest pockets. Timeless style that pairs with any outfit.',
    },
    {
      'title': 'Cotton T-Shirt',
      'brand': 'H&M',
      'assetPath': 'assets/images/tshirts.jpg',
      'price': '\$15 - \$25',
      'category': 'Clothes',
      'description':
          '100% organic cotton t-shirt with comfortable fit. Available in multiple colors, perfect for casual everyday wear.',
    },
    {
      'title': 'Formal Shirt',
      'brand': 'Ralph Lauren',
      'assetPath': 'assets/images/shirts.jpg',
      'price': '\$90 - \$140',
      'category': 'Clothes',
      'description':
          'Premium cotton dress shirt with slim fit. Wrinkle-resistant fabric ideal for office and formal occasions.',
    },
    {
      'title': 'Hooded Sweater',
      'brand': 'Gap',
      'assetPath': 'assets/images/sweaters.jpg',
      'price': '\$50 - \$75',
      'category': 'Clothes',
      'description':
          'Cozy fleece hoodie with kangaroo pocket. Soft interior lining keeps you warm during cold weather.',
    },
    // Shoes
    {
      'title': 'Running Shoes',
      'brand': 'Adidas',
      'assetPath': 'assets/images/shoes.jpg',
      'price': '\$110 - \$160',
      'category': 'Shoes',
      'description':
          'Lightweight running shoes with boost cushioning. Breathable knit upper and responsive midsole for maximum comfort.',
    },
    {
      'title': 'Sneakers',
      'brand': 'Converse',
      'assetPath': 'assets/images/sneakers.jpg',
      'price': '\$60 - \$80',
      'category': 'Shoes',
      'description':
          'Classic canvas sneakers with iconic design. Durable rubber sole and comfortable fit for all-day wear.',
    },
    {
      'title': 'Formal Shoes',
      'brand': 'Clarks',
      'assetPath': 'assets/images/formalshoes.jpg',
      'price': '\$100 - \$150',
      'category': 'Shoes',
      'description':
          'Leather oxford shoes with cushioned insole. Professional look perfect for business meetings and formal events.',
    },
    {
      'title': 'Sandals',
      'brand': 'Birkenstock',
      'assetPath': 'assets/images/sandals.jpg',
      'price': '\$90 - \$130',
      'category': 'Shoes',
      'description':
          'Comfortable cork footbed sandals with adjustable straps. Contoured design provides arch support and all-day comfort.',
    },
    // HomePage products
    {
      'title': 'iPhone 11 64GB',
      'brand': 'Apple',
      'assetPath': 'assets/images/iphone_11.webp',
      'price': '\$399 - \$599',
      'category': 'Electronics',
      'description':
          'The iPhone 11 features a stunning 6.1-inch Liquid Retina display, powerful A13 Bionic chip, and advanced dual-camera system for incredible photos and videos. Available in multiple colors and storage options.',
    },
    {
      'title': 'Nike Air Max',
      'brand': 'Nike',
      'assetPath': 'assets/images/nike.jpg',
      'price': '\$120 - \$180',
      'category': 'Shoes',
      'description':
          'Experience ultimate comfort with Nike Air Max technology. These premium running shoes feature breathable mesh, durable rubber outsole, and iconic Air cushioning for all-day wear.',
    },
    {
      'title': 'Galaxy S22',
      'brand': 'Samsung',
      'assetPath': 'assets/images/s22.jpg',
      'price': '\$699 - \$899',
      'category': 'Electronics',
      'description':
          'Samsung Galaxy S22 brings you a brilliant 6.1-inch Dynamic AMOLED display, pro-grade camera with Nightography, and powerful performance powered by Snapdragon processor.',
    },
    {
      'title': 'Sony 32" Smart LED TV',
      'brand': 'Sony',
      'assetPath': 'assets/images/Sony.jpg',
      'price': '\$299 - \$399',
      'category': 'Electronics',
      'description':
          'Sony 32-inch Smart LED TV with built-in WiFi, Dolby Audio, Full HD resolution, and access to popular streaming apps. Perfect for bedroom or small living spaces.',
    },
  ];

  void _performSearch(String query) {
    if (query.trim().isEmpty) {
      setState(() {
        _searchResults = [];
        _isSearching = false;
      });
      return;
    }

    setState(() {
      _isSearching = true;
      _searchResults = _allProducts.where((product) {
        final searchLower = query.toLowerCase();
        return product['title']!.toLowerCase().contains(searchLower) ||
            product['brand']!.toLowerCase().contains(searchLower) ||
            product['category']!.toLowerCase().contains(searchLower) ||
            product['description']!.toLowerCase().contains(searchLower);
      }).toList();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0XFF0857A0),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Search Products',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Column(
        children: [
          // Search Bar
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.white,
            child: TextField(
              controller: _searchController,
              autofocus: true,
              onChanged: _performSearch,
              decoration: InputDecoration(
                hintText: "Search for products, brands, categories...",
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          _performSearch('');
                        },
                      )
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                fillColor: Colors.grey[200],
                filled: true,
              ),
            ),
          ),

          // Search Results
          Expanded(
            child: _buildSearchResults(),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchResults() {
    if (!_isSearching && _searchController.text.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.search,
              size: 100,
              color: Colors.grey.shade300,
            ),
            const SizedBox(height: 16),
            Text(
              'Search for products',
              style: TextStyle(
                fontSize: 18,
                color: Colors.grey.shade600,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Try "shoes", "furniture", or "electronics"',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey.shade400,
              ),
            ),
          ],
        ),
      );
    }

    if (_searchResults.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.search_off,
              size: 100,
              color: Colors.grey.shade300,
            ),
            const SizedBox(height: 16),
            Text(
              'No products found',
              style: TextStyle(
                fontSize: 18,
                color: Colors.grey.shade600,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Try searching with different keywords',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey.shade400,
              ),
            ),
          ],
        ),
      );
    }

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${_searchResults.length} ${_searchResults.length == 1 ? 'product' : 'products'} found',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.grey.shade700,
              ),
            ),
            const SizedBox(height: 16),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.75,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
              ),
              itemCount: _searchResults.length,
              itemBuilder: (context, index) {
                final product = _searchResults[index];
                return _buildProductCard(
                  context,
                  title: product['title']!,
                  brand: product['brand']!,
                  assetPath: product['assetPath']!,
                  price: product['price']!,
                  description: product['description']!,
                  category: product['category']!,
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProductCard(
    BuildContext context, {
    required String title,
    required String brand,
    required String assetPath,
    required String price,
    required String description,
    required String category,
  }) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProductDetailScreen(
              title: title,
              brand: brand,
              assetPath: assetPath,
              price: price,
              description: description,
            ),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.grey[100],
          borderRadius: BorderRadius.circular(15),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 6,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 3,
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(15),
                      topRight: Radius.circular(15),
                    ),
                    child: Container(
                      width: double.infinity,
                      color: Colors.white,
                      padding: const EdgeInsets.all(12),
                      child: Image.asset(
                        assetPath,
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stack) => const Icon(
                          Icons.image_not_supported,
                          size: 50,
                          color: Colors.grey,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: const Color(0XFF0857A0),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        category,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              flex: 2,
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          brand,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Colors.grey,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                    Text(
                      price,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        color: Color(0XFF0857A0),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

