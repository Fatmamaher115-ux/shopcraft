import 'package:flutter/material.dart';
import 'package:shopcraft/colors/colors.dart';

class Home extends StatefulWidget {
  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int? hoveredCardIndex;
  bool isHovered=true;
  final List<String> featuredImages = [
    'assets/images/11.jpg',
    'assets/images/10.jpg',
    'assets/images/9.jpg',
  ];

  final List<Map<String, String>> products = [
    {
      'title': 'MacBook Pro 16”',
      'price': '\$2,399',
      'image': 'assets/images/5.jpg',
    },
    {
      'title': 'Wireless Headphones',
      'price': '\$299',
      'image': 'assets/images/3.jpg',
    },
    {
      'title': 'Smart Watch',
      'price': '\$199',
      'image': 'assets/images/6.jpg',
    },
    {
      'title': 'Iphone',
      'price': '\$129',
      'image': 'assets/images/4.jpg',
    },
    {
      'title': 'Premium Keyboard',
      'price': '\$99',
      'image': 'assets/images/8.jpg',
    },
    {
      'title': 'Wireless Mouse',
      'price': '\$79',
      'image': 'assets/images/7.jpg',
    },
  ];

  final List<Map<String, String>> offers = [
    {
      'title': '50% Off Electronics',
      'subtitle': 'Massive discounts this week on gadgets.',
      'label': '🔥 50% OFF',
    },
    {
      'title': 'Free Shipping Weekend',
      'subtitle': 'Save on shipping fees with every order.',
      'label': 'FREE SHIP',
    },
    {
      'title': 'Buy 2 Get 1 Free',
      'subtitle': 'On selected accessories and gearheads.',
      'label': 'BUY 2 GET 1',
    },
    {
      'title': 'Student Discount',
      'subtitle': 'Extra 10% for users with student ID.',
      'label': 'STUDENT',
    },
    {
      'title': 'Bundle Deals',
      'subtitle': 'Save more when you buy multiple setups.',
      'label': 'BUNDLE',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text("Our Products",style: TextStyle(
          fontSize: 40,
          fontWeight: FontWeight.w600,
          fontFamily: 'Suwannaphum',
          color: AppColors.background,
        ),),
        centerTitle: true,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [AppColors.secondary, AppColors.primary],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        toolbarHeight: 90,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [

            // Featured Products Section
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16.0),
              child: Column(
                children: [
                  Text("Featured Products", style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Suwannaphum',
                    color: AppColors.text,
                  ),),
                  SizedBox(height: 10),
                  SizedBox(
                    height: 300,
                    width: 900,
                    child: Stack(
                      children: [
                        PageView.builder(
                          itemCount: featuredImages.length,
                          scrollDirection: Axis.horizontal,
                          itemBuilder: (context, index) {
                            return Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: ClipRRect(child: Image.asset(featuredImages[index], fit: BoxFit.cover),borderRadius: BorderRadius.circular(12),),
                            );
                          },
                        ),
                        Positioned(
                          bottom: 16,
                          left: 16,
                          child: Text(
                            "Premium Collection",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w500,
                              fontFamily: 'Suwannaphum',
                              color: AppColors.background,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 70.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Text("Shop Our Collection",
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'Suwannaphum',
                          color: AppColors.text,
                        ),),
                  ),
                  SizedBox(height: 10),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: products.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 15,
                      mainAxisSpacing: 15,
                      childAspectRatio: 2,
                    ),
                    itemBuilder: (context, index) {
                      final product = products[index];
                      return Card(
                        elevation: 2,
                        color: AppColors.background,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Product Image
                            Stack(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.vertical(top: Radius.circular(15)),
                                  child: Image.network(
                                    product['image']!,
                                    height: 240,
                                    width: double.infinity,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                Align(
                                  alignment: Alignment.bottomRight,
                                  child: Padding(
                                    padding: const EdgeInsets.all(15.0),
                                    child: MouseRegion(
                                      onEnter: (_)=>setState(() =>isHovered=true),
                                      onExit: (_)=>setState(()=>isHovered=false),
                                      child: GestureDetector(
                                        onTap: () {
                                          ScaffoldMessenger.of(context).showSnackBar(
                                            SnackBar(
                                              content: Text('Item added to cart'),
                                              backgroundColor: AppColors.primary,
                                              behavior: SnackBarBehavior.floating,
                                              duration: Duration(seconds: 2),
                                              shape: RoundedRectangleBorder(
                                                borderRadius: BorderRadius.circular(10),
                                              ),
                                            ),
                                          );
                                        },
                                        child: CircleAvatar(
                                          radius: 14,
                                          backgroundColor: isHovered? AppColors.secondary : AppColors.background,
                                          child: Icon(Icons.add, color: isHovered ? AppColors.background : AppColors.secondary, size: 18),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 10),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    product['title']!,
                                    style: TextStyle(fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      fontFamily: 'Suwannaphum',
                                      color: AppColors.text,),
                                  ),
                                  SizedBox(height: 2),
                                  Text(
                                    product['price']!,
                                    style: TextStyle(fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      fontFamily: 'Suwannaphum',
                                      color: AppColors.secondary,),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Hot Offers", style: TextStyle(fontSize: 30,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Suwannaphum',
                        color: AppColors.text,)),
                      SizedBox(width: 8),
                      Text("🔥", style: TextStyle(fontSize: 25)),
                    ],
                  ),
                  SizedBox(height: 10),
                  ...offers.asMap().entries.map((entry) {
                    int index = entry.key;
                    Map<String, String> offer = entry.value;

                    bool isHovered = hoveredCardIndex == index;

                    return Center(
                      child: MouseRegion(
                        onEnter: (_) => setState(() => hoveredCardIndex = index),
                        onExit: (_) => setState(() => hoveredCardIndex = null),
                        child: AnimatedContainer(
                          duration: Duration(milliseconds: 300),
                          height: 100,
                          width: 800,
                          transform: isHovered
                              ? Matrix4.translationValues(0, -6, 0)
                              : Matrix4.identity(),
                          decoration: BoxDecoration(
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(isHovered ? 0.25 : 0.05),
                                blurRadius: isHovered ? 15 : 5,
                                offset: Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Card(
                            color: AppColors.background,
                            elevation: isHovered ? 5 : 2,
                            margin: EdgeInsets.symmetric(vertical: 6),
                            child: ListTile(
                              title: AnimatedDefaultTextStyle(
                                duration: Duration(milliseconds: 300),
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: isHovered ? FontWeight.bold : FontWeight.w500,
                                  fontFamily: 'Suwannaphum',
                                  color: AppColors.text,
                                ),
                                child: Text(offer['title']!),
                              ),
                              subtitle: AnimatedOpacity(
                                duration: Duration(milliseconds: 300),
                                opacity: isHovered ? 1 : 0.7,
                                child: Text(
                                  offer['subtitle']!,
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontFamily: 'Suwannaphum',
                                    color: AppColors.text,
                                  ),
                                ),
                              ),
                              trailing: AnimatedScale(
                                duration: Duration(milliseconds: 300),
                                scale: isHovered ? 1.05 : 1.0,
                                child: Container(
                                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: [AppColors.secondary, AppColors.primary],
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                    ),
                                    borderRadius: BorderRadius.circular(30),
                                  ),
                                  child: Text(
                                    offer['label']!,
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w600,
                                      fontFamily: 'Suwannaphum',
                                      color: AppColors.background,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
