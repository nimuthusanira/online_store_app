import 'package:flutter/material.dart';
import 'models/product.dart';

void main() {
  runApp(const OnlineStoreApp());
}

class OnlineStoreApp extends StatelessWidget {
  const OnlineStoreApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Online Store',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

class Order {
  final String id;
  final List<Product> items;
  final double total;
  String status;
  final DateTime date;

  Order({
    required this.id,
    required this.items,
    required this.total,
    required this.status,
    required this.date,
  });
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Product> dummyProducts = [
    Product(
      id: '1',
      name: 'Wireless Headphones',
      category: 'Electronics',
      price: 18500.00,
      imageUrl: 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e',
      description: 'Immerse yourself in crystal-clear sound with these high-quality active noise-canceling wireless headphones. Engineered with deep bass resonance, plush memory-foam ear cushions, and an extended 30-hour battery life, they provide supreme comfort and uninterrupted audio performance throughout your day.',
    ),
    Product(
      id: '2',
      name: 'Smart Watch Series 5',
      category: 'Electronics',
      price: 39999.99,
      imageUrl: 'https://images.unsplash.com/photo-1523275335684-37898b6baf30',
      description: 'Stay connected and achieve your health goals on the go. This advanced smart watch features real-time heart rate monitoring, built-in GPS tracking, comprehensive sleep analysis, and seamless smartphone notification syncing, all wrapped in a sleek aluminum case with an AMOLED display.',
    ),
    Product(
      id: '3',
      name: 'Running Sneakers',
      category: 'Footwear',
      price: 24500.00,
      imageUrl: 'https://images.unsplash.com/photo-1542291026-7eec264c27ff',
      description: 'Designed for ultimate endurance and speed, these lightweight running sneakers feature breathable mesh uppers, high-impact responsive cushioning soles, and durable anti-slip traction treads to keep you comfortable during long-distance jogs or daily training sessions.',
    ),
    Product(
      id: '4',
      name: 'Minimalist Backpack',
      category: 'Accessories',
      price: 13999.00,
      imageUrl: 'https://images.unsplash.com/photo-1553062407-98eeb64c6a62',
      description: 'A sleek, water-resistant everyday backpack built for modern commuters and travelers. It features a padded dedicated laptop compartment, hidden security pockets, ergonomic shoulder straps, and a clean minimalist aesthetic that matches any professional or casual outfit.',
    ),
    Product(
      id: '5',
      name: 'DSLR Camera',
      category: 'Electronics',
      price: 185000.00,
      imageUrl: 'https://images.unsplash.com/photo-1516035069371-29a1b244cc32',
      description: 'Capture stunning, high-resolution photographs and cinematic 4K videos with this versatile DSLR camera. Complete with an interchangeable lens system, rapid autofocus performance, and an intuitive manual control layout, it is perfect for both aspiring creators and seasoned professionals.',
    ),
    Product(
      id: '6',
      name: 'Gaming Mouse',
      category: 'Electronics',
      price: 9500.00,
      imageUrl: 'https://images.unsplash.com/photo-1615663245857-ac93bb7c39e7',
      description: 'Gain a competitive edge with this ergonomic RGB gaming mouse. Featuring programmable macro buttons, adjustable DPI settings up to 16,000 for pinpoint accuracy, and customizable lighting profiles to match your ultimate gaming setup.',
    ),
    Product(
      id: '7',
      name: 'Mechanical Keyboard',
      category: 'Electronics',
      price: 22000.00,
      imageUrl: 'https://images.unsplash.com/photo-1587829741301-dc798b83add3',
      description: 'Experience satisfying tactile feedback and rapid response times with mechanical switches built for durability. Includes per-key customizable RGB backlighting, anti-ghosting technology, and an aircraft-grade aluminum top plate for long-lasting performance.',
    ),
    Product(
      id: '8',
      name: 'Bluetooth Speaker',
      category: 'Electronics',
      price: 14500.00,
      imageUrl: 'https://images.unsplash.com/photo-1608043152269-423dbba4e7e1',
      description: 'Bring the party anywhere with this portable, waterproof Bluetooth speaker. Delivers powerful 360-degree room-filling sound with enhanced bass drivers and up to 12 hours of continuous playback on a single charge.',
    ),
    Product(
      id: '9',
      name: 'Fitness Tracker Band',
      category: 'Electronics',
      price: 8999.00,
      imageUrl: 'https://images.unsplash.com/photo-1575311373937-040b8e1fd5b6',
      description: 'Monitor your health effortlessly with this slim fitness tracker band. Tracks daily steps, active calories, continuous heart rate, blood oxygen levels, and advanced sleep stages while providing smart notifications right on your wrist.',
    ),
    Product(
      id: '10',
      name: 'USB-C Hub Multiport',
      category: 'Electronics',
      price: 7500.00,
      imageUrl: 'https://images.unsplash.com/photo-1544652478-6653e09f18a2',
      description: 'Expand your laptop connectivity instantly. This compact aluminium multiport adapter features a 4K HDMI output, high-speed USB 3.0 ports, Power Delivery pass-through charging, and dual SD/MicroSD card reader slots.',
    ),
    Product(
      id: '11',
      name: 'Leather Casual Shoes',
      category: 'Footwear',
      price: 19500.00,
      imageUrl: 'https://images.unsplash.com/photo-1525966222134-fcfa99b8ae77',
      description: 'Crafted from premium genuine leather, these casual shoes combine sophisticated style with everyday versatility. Features cushioned insoles and flexible outsoles to keep your feet relaxed during long hours of walking.',
    ),
    Product(
      id: '12',
      name: 'High-Top Basketball Sneakers',
      category: 'Footwear',
      price: 28999.00,
      imageUrl: 'https://images.unsplash.com/photo-1556906781-9a412961c28c',
      description: 'Engineered for optimal ankle support and explosive movement on the court. These high-top basketball sneakers feature reinforced sidewalls, high-grip rubber outsoles, and impact-absorbing midsole technology.',
    ),
    Product(
      id: '13',
      name: 'Classic Canvas Shoes',
      category: 'Footwear',
      price: 8500.00,
      imageUrl: 'https://images.unsplash.com/photo-1527864550417-7fd91fc51a46',
      description: 'A timeless staple for any wardrobe. These breathable lightweight canvas shoes offer effortless style, vulcanized rubber soles for extra durability, and a comfortable fit ideal for casual outings.',
    ),
    Product(
      id: '14',
      name: 'Running Sandals',
      category: 'Footwear',
      price: 6500.00,
      imageUrl: 'https://images.unsplash.com/photo-1542291026-7eec264c27ff',
      description: 'Durable outdoor sport sandals built for active exploration. Features multi-point adjustable straps for a secure personalized fit and contoured footbeds that provide reliable arch support on rugged terrains.',
    ),
    Product(
      id: '15',
      name: 'Formal Oxford Shoes',
      category: 'Footwear',
      price: 26000.00,
      imageUrl: 'https://images.unsplash.com/photo-1525966222134-fcfa99b8ae77',
      description: 'Exude timeless elegance at corporate meetings and official events with these polished leather oxford shoes. Expertly stitched with refined details, structured heels, and comfortable inner lining.',
    ),
    Product(
      id: '16',
      name: 'Designer Sunglasses',
      category: 'Accessories',
      price: 12500.00,
      imageUrl: 'https://images.unsplash.com/photo-1511499767150-a48a237f0083',
      description: 'Protect your eyes in style with these UV400-rated designer sunglasses. Built with polarized lenses to eliminate glare and lightweight, sturdy frames designed for all-day comfort under bright sunlight.',
    ),
    Product(
      id: '17',
      name: 'Classic Leather Wallet',
      category: 'Accessories',
      price: 5500.00,
      imageUrl: 'https://images.unsplash.com/photo-1553062407-98eeb64c6a62',
      description: 'A slim, bifold genuine leather wallet designed to minimize pocket bulk while maximizing storage. Includes multiple card slots, an ID window, and a full-length cash compartment with RFID-blocking security lining.',
    ),
    Product(
      id: '18',
      name: 'Stainless Steel Watch',
      category: 'Accessories',
      price: 29999.00,
      imageUrl: 'https://images.unsplash.com/photo-1523275335684-37898b6baf30',
      description: 'An elegant analog wristwatch featuring a robust stainless steel link bracelet, scratch-resistant mineral crystal glass face, precise quartz movement, and water resistance for everyday splash protection.',
    ),
    Product(
      id: '19',
      name: 'Travel Duffle Bag',
      category: 'Accessories',
      price: 16500.00,
      imageUrl: 'https://images.unsplash.com/photo-1553062407-98eeb64c6a62',
      description: 'Spacious and rugged canvas duffle bag ideal for weekend getaways, gym trips, and short flights. Features reinforced carry handles, an adjustable shoulder strap, and a separate side compartment for shoes.',
    ),
    Product(
      id: '20',
      name: 'Silk Necktie',
      category: 'Accessories',
      price: 3500.00,
      imageUrl: 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e',
      description: 'Add a refined finishing touch to your formal attire with this premium pure silk tie. Features a smooth texture, subtle modern pattern, and heavy inner lining for a clean, sharp knot every time.',
    ),
    Product(
      id: '21',
      name: 'Stainless Steel Water Bottle',
      category: 'Lifestyle',
      price: 4500.00,
      imageUrl: 'https://images.unsplash.com/photo-1602143407151-7111542de6e8',
      description: 'Eco-friendly double-wall vacuum insulated water bottle. Keeps your cold beverages chilled for up to 24 hours or your hot drinks steaming for 12 hours without condensation on the outer shell.',
    ),
    Product(
      id: '22',
      name: 'Yoga Mat',
      category: 'Lifestyle',
      price: 6000.00,
      imageUrl: 'https://images.unsplash.com/photo-1601925260368-ae2f83cf8b7f',
      description: 'Find your balance on this non-slip, eco-friendly exercise yoga mat. Provides optimal cushioning thickness to protect joints and knees during floor workouts, stretching routines, and yoga sessions.',
    ),
    Product(
      id: '23',
      name: 'Adjustable Dumbbell Set',
      category: 'Lifestyle',
      price: 35000.00,
      imageUrl: 'https://images.unsplash.com/photo-1516035069371-29a1b244cc32',
      description: 'A space-saving fitness solution for home gyms. This adjustable weight dumbbell set allows you to easily switch resistance levels on the fly, replacing multiple traditional dumbbell pairs with one compact unit.',
    ),
    Product(
      id: '24',
      name: 'Ceramic Coffee Mug',
      category: 'Lifestyle',
      price: 2200.00,
      imageUrl: 'https://images.unsplash.com/photo-1514432324607-a09d9b4aefdd',
      description: 'Handcrafted ceramic coffee mug designed for a comfortable grip and heat retention. Microwave and dishwasher safe, making it an essential companion for your morning coffee, tea, or hot cocoa.',
    ),
    Product(
      id: '25',
      name: 'LED Desk Lamp',
      category: 'Lifestyle',
      price: 7800.00,
      imageUrl: 'https://images.unsplash.com/photo-1534349762230-e0cadf39f571',
      description: 'Protect your eyes during late-night study or work sessions with this touch-control LED desk lamp. Features adjustable brightness levels, multiple color temperature modes, and a flexible gooseneck design.',
    ),
    Product(
      id: '26',
      name: 'Portable Power Bank 20000mAh',
      category: 'Electronics',
      price: 11500.00,
      imageUrl: 'https://images.unsplash.com/photo-1609592424158-4509170a8d6b',
      description: 'Never run out of battery while traveling. This high-capacity 20000mAh fast-charging power bank features dual USB output ports, intelligent circuit protection, and a clear digital percentage battery indicator.',
    ),
    Product(
      id: '27',
      name: 'Wireless Charging Pad',
      category: 'Electronics',
      price: 5999.00,
      imageUrl: 'https://images.unsplash.com/photo-1586816879360-004f5b0c51e3',
      description: 'Declutter your nightstand or desk with this sleek Qi-certified fast wireless charging pad. Delivers safe, optimized power delivery to your smartphone or wireless earbuds upon direct placement.',
    ),
    Product(
      id: '28',
      name: 'Cotton Graphic Hoodie',
      category: 'Clothing',
      price: 11000.00,
      imageUrl: 'https://images.unsplash.com/photo-1556905055-8f358a7a47b2',
      description: 'Stay warm and cozy in this premium fleece-lined pullover hoodie. Designed with a spacious front kangaroo pocket, adjustable drawstring hood, and durable custom graphic prints that withstand regular washing.',
    ),
    Product(
      id: '29',
      name: 'Slim Fit Denim Jeans',
      category: 'Clothing',
      price: 14000.00,
      imageUrl: 'https://images.unsplash.com/photo-1542272604-787c3835535d',
      description: 'Tailored for a modern silhouette without compromising mobility. These stretchable premium denim jeans offer a comfortable slim fit through the hip and thigh, complete with sturdy hardware and classic styling.',
    ),
    Product(
      id: '30',
      name: 'Waterproof Windbreaker Jacket',
      category: 'Clothing',
      price: 17500.00,
      imageUrl: 'https://images.unsplash.com/photo-1544441893-675973e31985',
      description: 'Be prepared for unpredictable weather changes. This lightweight, windproof, and water-resistant jacket features secure zippered pockets, an adjustable hood, and breathable mesh lining for outdoor comfort.',
    ),
    Product(
      id: '31',
      name: 'Casual Polo T-Shirt',
      category: 'Clothing',
      price: 6500.00,
      imageUrl: 'https://images.unsplash.com/photo-1581655353564-df123a1eb820',
      description: 'A versatile wardrobe essential crafted from breathable cotton-blend pique fabric. Features a classic ribbed collar, two-button placket, and a tailored fit ideal for smart-casual daily wear.',
    ),
    Product(
      id: '32',
      name: 'Athletic Training Shorts',
      category: 'Clothing',
      price: 5200.00,
      imageUrl: 'https://images.unsplash.com/photo-1519085360753-af0119f7cbe7',
      description: 'Maximize your workout performance with these flexible, moisture-wicking athletic shorts. Equipped with an elastic drawstring waistband and deep side pockets to securely hold your essentials while you exercise.',
    ),
  ];

  final List<Product> cart = [];
  final List<Order> activeOrders = [];
  final List<Order> orderHistory = [];
  int loyaltyPoints = 150;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Store Catalog'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4.0),
              child: Chip(
                backgroundColor: Colors.amber[100],
                label: Text('⭐ $loyaltyPoints pts', style: const TextStyle(fontWeight: FontWeight.bold)),
              ),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.history),
            tooltip: 'Orders & History',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => OrderManagementScreen(
                    activeOrders: activeOrders,
                    orderHistory: orderHistory,
                    onCancelOrder: (order) {
                      setState(() {
                        activeOrders.remove(order);
                        order.status = 'Cancelled';
                        orderHistory.add(order);
                      });
                    },
                  ),
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => CartScreen(
                    cart: cart,
                    onOrderComplete: (newOrder) {
                      setState(() {
                        int earned = (newOrder.total / 1000).floor();
                        loyaltyPoints += earned;
                        activeOrders.add(newOrder);
                        cart.clear();
                      });
                    },
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: GridView.builder(
          itemCount: dummyProducts.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.72,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
          ),
          itemBuilder: (context, index) {
            final product = dummyProducts[index];
            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ProductDetailScreen(
                      product: product,
                      onAddToCart: (p) {
                        setState(() {
                          cart.add(p);
                        });
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('${p.name} added to cart!')),
                        );
                      },
                    ),
                  ),
                );
              },
              child: Card(
                elevation: 3,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: ClipRRect(
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                        child: Image.network(product.imageUrl, fit: BoxFit.cover, width: double.infinity),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(product.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14), maxLines: 1),
                          const SizedBox(height: 4),
                          Text('LKR ${product.price.toStringAsFixed(2)}', style: TextStyle(color: Theme.of(context).colorScheme.primary, fontWeight: FontWeight.w600)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class ProductDetailScreen extends StatelessWidget {
  final Product product;
  final Function(Product) onAddToCart;

  const ProductDetailScreen({super.key, required this.product, required this.onAddToCart});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(product.name)),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.network(product.imageUrl, height: 250, width: double.infinity, fit: BoxFit.cover),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(product.category.toUpperCase(), style: TextStyle(color: Colors.grey[600], fontWeight: FontWeight.bold, fontSize: 12)),
                const SizedBox(height: 8),
                Text(product.name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Text('LKR ${product.price.toStringAsFixed(2)}', style: TextStyle(fontSize: 20, color: Theme.of(context).colorScheme.primary, fontWeight: FontWeight.w600)),
                const SizedBox(height: 16),
                const Text('Description', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Text(product.description, style: const TextStyle(fontSize: 14, color: Colors.black87)),
              ],
            ),
          ),
          const Spacer(),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 14), backgroundColor: Theme.of(context).colorScheme.primary, foregroundColor: Colors.white),
                onPressed: () {
                  onAddToCart(product);
                  Navigator.pop(context);
                },
                icon: const Icon(Icons.add_shopping_cart),
                label: const Text('Add to Cart', style: TextStyle(fontSize: 16)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class CartScreen extends StatelessWidget {
  final List<Product> cart;
  final Function(Order) onOrderComplete;

  const CartScreen({super.key, required this.cart, required this.onOrderComplete});

  @override
  Widget build(BuildContext context) {
    double total = cart.fold(0, (sum, item) => sum + item.price);

    return Scaffold(
      appBar: AppBar(title: const Text('Shopping Cart')),
      body: cart.isEmpty
          ? const Center(child: Text('Your cart is empty.'))
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: cart.length,
                    itemBuilder: (context, index) {
                      final item = cart[index];
                      return ListTile(
                        leading: Image.network(item.imageUrl, width: 50, height: 50, fit: BoxFit.cover),
                        title: Text(item.name),
                        trailing: Text('LKR ${item.price.toStringAsFixed(2)}'),
                      );
                    },
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    border: Border(top: BorderSide(color: Colors.grey.shade300)),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Total:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                          Text('LKR ${total.toStringAsFixed(2)}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        ],
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            backgroundColor: Colors.green,
                            foregroundColor: Colors.white,
                          ),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => PaymentScreen(
                                  totalAmount: total,
                                  onPaymentSuccess: () {
                                    final newOrder = Order(
                                      id: 'ORD${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}',
                                      items: List.from(cart),
                                      total: total,
                                      status: 'Preparing',
                                      date: DateTime.now(),
                                    );
                                    onOrderComplete(newOrder);
                                    Navigator.pop(context);
                                    Navigator.pop(context);

                                    showDialog(
                                      context: context,
                                      builder: (context) => AlertDialog(
                                        title: const Text('Order & Payment Successful!'),
                                        content: const Text('Push notification sent: Your order is now being prepared.'),
                                        actions: [
                                          TextButton(
                                            onPressed: () => Navigator.pop(context),
                                            child: const Text('OK'),
                                          ),
                                        ],
                                      ),
                                    );
                                  },
                                ),
                              ),
                            );
                          },
                          child: const Text('Proceed to Payment', style: TextStyle(fontSize: 16)),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}

class PaymentScreen extends StatefulWidget {
  final double totalAmount;
  final VoidCallback onPaymentSuccess;

  const PaymentScreen({super.key, required this.totalAmount, required this.onPaymentSuccess});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  String selectedMethod = 'Card';
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Secure Online Payment')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Amount to Pay: LKR ${widget.totalAmount.toStringAsFixed(2)}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 20),
              const Text('Select Payment Method', style: TextStyle(fontWeight: FontWeight.bold)),
              Row(
                children: [
                  Expanded(
                    child: RadioListTile<String>(
                      title: const Text('Credit/Debit Card'),
                      value: 'Card',
                      groupValue: selectedMethod,
                      onChanged: (val) => setState(() => selectedMethod = val!),
                    ),
                  ),
                  Expanded(
                    child: RadioListTile<String>(
                      title: const Text('Digital Wallet'),
                      value: 'Wallet',
                      groupValue: selectedMethod,
                      onChanged: (val) => setState(() => selectedMethod = val!),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              if (selectedMethod == 'Card') ...[
                TextFormField(
                  decoration: const InputDecoration(labelText: 'Card Number', border: OutlineInputBorder()),
                  keyboardType: TextInputType.number,
                  validator: (val) => val!.isEmpty ? 'Please enter card number' : null,
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        decoration: const InputDecoration(labelText: 'Expiry (MM/YY)', border: OutlineInputBorder()),
                        validator: (val) => val!.isEmpty ? 'Required' : null,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextFormField(
                        decoration: const InputDecoration(labelText: 'CVV', border: OutlineInputBorder()),
                        obscureText: true,
                        validator: (val) => val!.isEmpty ? 'Required' : null,
                      ),
                    ),
                  ],
                ),
              ] else ...[
                const Text('You will be redirected to your secure digital wallet provider upon confirmation.'),
              ],
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    backgroundColor: Theme.of(context).colorScheme.primary,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {
                    if (selectedMethod == 'Wallet' || _formKey.currentState!.validate()) {
                      widget.onPaymentSuccess();
                    }
                  },
                  child: const Text('Pay Now Securely', style: TextStyle(fontSize: 16)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class OrderManagementScreen extends StatelessWidget {
  final List<Order> activeOrders;
  final List<Order> orderHistory;
  final Function(Order) onCancelOrder;

  const OrderManagementScreen({
    super.key,
    required this.activeOrders,
    required this.orderHistory,
    required this.onCancelOrder,
  });

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Orders & Tracking'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Active Tracking'),
              Tab(text: 'Order History'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            activeOrders.isEmpty
                ? const Center(child: Text('No active orders right now.'))
                : ListView.builder(
                    itemCount: activeOrders.length,
                    itemBuilder: (context, index) {
                      final order = activeOrders[index];
                      return Card(
                        margin: const EdgeInsets.all(8),
                        child: ListTile(
                          title: Text('Order #${order.id}'),
                          subtitle: Text('Status: ${order.status}\nTotal: LKR ${order.total.toStringAsFixed(2)}'),
                          isThreeLine: true,
                          trailing: ElevatedButton(
                            style: ElevatedButton.styleFrom(backgroundColor: Colors.red, foregroundColor: Colors.white),
                            onPressed: () => onCancelOrder(order),
                            child: const Text('Cancel'),
                          ),
                        ),
                      );
                    },
                  ),
            orderHistory.isEmpty
                ? const Center(child: Text('No past order history.'))
                : ListView.builder(
                    itemCount: orderHistory.length,
                    itemBuilder: (context, index) {
                      final order = orderHistory[index];
                      return ListTile(
                        title: Text('Order #${order.id} (${order.status})'),
                        subtitle: Text('Date: ${order.date.toString().substring(0, 10)} - LKR ${order.total.toStringAsFixed(2)}'),
                      );
                    },
                  ),
          ],
        ),
      ),
    );
  }
}