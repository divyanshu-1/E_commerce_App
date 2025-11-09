import 'package:flutter/material.dart';
import 'package:e_commerce/screens/product_detail_screen.dart';

class CategoryScreen extends StatelessWidget {
  final String categoryName;
  final IconData categoryIcon;

  const CategoryScreen({
    Key? key,
    required this.categoryName,
    required this.categoryIcon,
  }) : super(key: key);

  List<Map<String, String>> _getCategoryProducts() {
    switch (categoryName) {
      case 'Sports':
        return [
          {
            'title': 'Volleyball',
            'brand': 'Spartan',
            'assetPath': 'assets/images/volleyball.jpg',
            'price': '\$150 - \$200',
            'description':
                'Nike Air Zoom running shoes with responsive cushioning and breathable mesh upper. Perfect for long-distance running and training sessions.',
          },
          {
            'title': 'Adidas Football',
            'brand': 'Adidas',
            'assetPath': 'assets/images/football.jpg',
            'price': '\$30 - \$50',
            'description':
                'Official match football with superior grip and durability. FIFA-approved design for professional and amateur play.',
          },
          {
            'title': 'Cricket Bat',
            'brand': 'SG',
            'assetPath': 'assets/images/bat.jpg',
            'price': '\$70 - \$90',
            'description':
                'Premium non-slip yoga mat with extra cushioning. Eco-friendly material, perfect for yoga, pilates, and floor exercises.',
          },
          {
            'title': 'Tennis Racket',
            'brand': 'Wilson',
            'assetPath': 'assets/images/tennisracket.jpg',
            'price': '\$120 - \$180',
            'description':
                'Professional-grade tennis racket with carbon fiber frame. Excellent power and control for intermediate to advanced players.',
          },
        ];
      case 'Furniture':
        return [
          {
            'title': 'Modern Sofa',
            'brand': 'IKEA',
            'assetPath': 'assets/images/modernsofa.jpg',
            'price': '\$599 - \$899',
            'description':
                'Contemporary 3-seater sofa with premium fabric upholstery. Comfortable cushions and sturdy wooden frame for lasting durability.',
          },
          {
            'title': 'Office Chair',
            'brand': 'Herman Miller',
            'assetPath': 'assets/images/officechair.jpg',
            'price': '\$450 - \$650',
            'description':
                'Ergonomic office chair with adjustable lumbar support and armrests. Breathable mesh back for all-day comfort.',
          },
          {
            'title': 'Dining Table',
            'brand': 'West Elm',
            'assetPath': 'assets/images/dining_table.jpg',
            'price': '\$799 - \$1200',
            'description':
                'Solid wood dining table seats 6-8 people. Classic design with durable finish, perfect for family gatherings.',
          },
          {
            'title': 'Bookshelf',
            'brand': 'Crate & Barrel',
            'assetPath': 'assets/images/bookshelf.jpg',
            'price': '\$250 - \$400',
            'description':
                '5-tier wooden bookshelf with ample storage space. Modern minimalist design fits any room decor.',
          },
        ];
      case 'Electronics':
        return [
          {
            'title': 'MacBook Pro',
            'brand': 'Apple',
            'assetPath': 'assets/images/mackbook.jpg',
            'price': '\$1999 - \$2999',
            'description':
                'MacBook Pro with M2 chip, 16GB RAM, and 512GB SSD. Stunning Retina display and all-day battery life for professionals.',
          },
          {
            'title': 'AirPods Pro',
            'brand': 'Apple',
            'assetPath': 'assets/images/airpods.jpg',
            'price': '\$249 - \$299',
            'description':
                'Wireless earbuds with active noise cancellation and transparency mode. Spatial audio and adaptive EQ for immersive sound.',
          },
          {
            'title': 'Smart Watch',
            'brand': 'Samsung',
            'assetPath': 'assets/images/smartwatch.jpg',
            'price': '\$299 - \$449',
            'description':
                'Galaxy Watch with fitness tracking, heart rate monitor, and sleep tracking. Water-resistant with 40+ hour battery life.',
          },
          {
            'title': 'Tablet 10"',
            'brand': 'Samsung',
            'assetPath': 'assets/images/tablet.jpg',
            'price': '\$349 - \$499',
            'description':
                'Android tablet with 10-inch display, 128GB storage. Perfect for streaming, reading, and productivity on the go.',
          },
        ];
      case 'Clothes':
        return [
          {
            'title': 'Denim Jacket',
            'brand': 'Levi\'s',
            'assetPath': 'assets/images/denimjacket.jpg',
            'price': '\$80 - \$120',
            'description':
                'Classic denim jacket with button closure and chest pockets. Timeless style that pairs with any outfit.',
          },
          {
            'title': 'Cotton T-Shirt',
            'brand': 'H&M',
            'assetPath': 'assets/images/tshirts.jpg',
            'price': '\$15 - \$25',
            'description':
                '100% organic cotton t-shirt with comfortable fit. Available in multiple colors, perfect for casual everyday wear.',
          },
          {
            'title': 'Formal Shirt',
            'brand': 'Ralph Lauren',
            'assetPath': 'assets/images/shirts.jpg',
            'price': '\$90 - \$140',
            'description':
                'Premium cotton dress shirt with slim fit. Wrinkle-resistant fabric ideal for office and formal occasions.',
          },
          {
            'title': 'Hooded Sweater',
            'brand': 'Gap',
            'assetPath': 'assets/images/sweaters.jpg',
            'price': '\$50 - \$75',
            'description':
                'Cozy fleece hoodie with kangaroo pocket. Soft interior lining keeps you warm during cold weather.',
          },
        ];
      case 'Shoes':
        return [
          {
            'title': 'Running Shoes',
            'brand': 'Adidas',
            'assetPath': 'assets/images/shoes.jpg',
            'price': '\$110 - \$160',
            'description':
                'Lightweight running shoes with boost cushioning. Breathable knit upper and responsive midsole for maximum comfort.',
          },
          {
            'title': 'Sneakers',
            'brand': 'Converse',
            'assetPath': 'assets/images/sneakers.jpg',
            'price': '\$60 - \$80',
            'description':
                'Classic canvas sneakers with iconic design. Durable rubber sole and comfortable fit for all-day wear.',
          },
          {
            'title': 'Formal Shoes',
            'brand': 'Clarks',
            'assetPath': 'assets/images/formalshoes.jpg',
            'price': '\$100 - \$150',
            'description':
                'Leather oxford shoes with cushioned insole. Professional look perfect for business meetings and formal events.',
          },
          {
            'title': 'Sandals',
            'brand': 'Birkenstock',
            'assetPath': 'assets/images/sandals.jpg',
            'price': '\$90 - \$130',
            'description':
                'Comfortable cork footbed sandals with adjustable straps. Contoured design provides arch support and all-day comfort.',
          },
        ];
      default:
        return [];
    }
  }

  @override
  Widget build(BuildContext context) {
    final products = _getCategoryProducts();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0XFF0857A0),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          children: [
            Icon(categoryIcon, color: Colors.white, size: 24),
            const SizedBox(width: 10),
            Text(
              categoryName,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Explore $categoryName',
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '${products.length} products available',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey.shade600,
                ),
              ),
              const SizedBox(height: 20),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.75,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                ),
                itemCount: products.length,
                itemBuilder: (context, index) {
                  final product = products[index];
                  return _buildProductCard(
                    context,
                    title: product['title']!,
                    brand: product['brand']!,
                    assetPath: product['assetPath']!,
                    price: product['price']!,
                    description: product['description']!,
                  );
                },
              ),
            ],
          ),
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
              child: ClipRRect(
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

