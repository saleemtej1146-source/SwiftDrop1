import 'package:flutter/material.dart';

void main() => runApp(const SwiftDropApp());

const navy = Color(0xFF172554);
const blue = Color(0xFF2563EB);
const pale = Color(0xFFEFF6FF);

class SwiftDropApp extends StatelessWidget {
  const SwiftDropApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SwiftDrop',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: blue),
        scaffoldBackgroundColor: const Color(0xFFF8FAFC),
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          backgroundColor: navy,
          foregroundColor: Colors.white,
          centerTitle: false,
        ),
      ),
      home: const WelcomePage(),
    );
  }
}

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        body: Container(
          width: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [navy, blue],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(26),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: .14),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: const Icon(Icons.delivery_dining,
                        color: Colors.white, size: 64),
                  ),
                  const SizedBox(height: 24),
                  const Text('SwiftDrop',
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 42,
                          fontWeight: FontWeight.w800)),
                  const SizedBox(height: 8),
                  const Text('Food & Parcel Delivery',
                      style: TextStyle(color: Colors.white, fontSize: 19)),
                  const SizedBox(height: 12),
                  const Text(
                    'Your food and parcels, delivered with care.',
                    style: TextStyle(color: Colors.white70, fontSize: 15),
                  ),
                  const Spacer(),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      style: FilledButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: navy,
                        padding: const EdgeInsets.symmetric(vertical: 17),
                      ),
                      onPressed: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const RolePage()),
                      ),
                      child: const Text('Get Started',
                          style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      );
}

class RolePage extends StatelessWidget {
  const RolePage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Choose your access')),
        body: ListView(
          padding: const EdgeInsets.all(18),
          children: [
            const Text('Welcome to SwiftDrop',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text('Select a demo area to explore the first version.'),
            const SizedBox(height: 20),
            _RoleTile(
              icon: Icons.person,
              title: 'Customer',
              subtitle: 'Order food or send a parcel',
              onTap: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const CustomerPage())),
            ),
            _RoleTile(
              icon: Icons.delivery_dining,
              title: 'Delivery Partner',
              subtitle: 'View assigned deliveries and update status',
              onTap: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const DeliveryPage())),
            ),
            _RoleTile(
              icon: Icons.admin_panel_settings,
              title: 'Admin',
              subtitle: 'View demo orders and management sections',
              onTap: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const AdminPage())),
            ),
            const SizedBox(height: 12),
            const _InfoNote(
                text:
                    'Demo build: role selection is open for testing. Real accounts and permissions must be added before public launch.'),
          ],
        ),
      );
}

class _RoleTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  const _RoleTile(
      {required this.icon,
      required this.title,
      required this.subtitle,
      required this.onTap});

  @override
  Widget build(BuildContext context) => Card(
        margin: const EdgeInsets.only(bottom: 12),
        child: ListTile(
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          leading: CircleAvatar(
              backgroundColor: pale,
              foregroundColor: blue,
              child: Icon(icon)),
          title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          subtitle: Text(subtitle),
          trailing: const Icon(Icons.arrow_forward_ios, size: 16),
          onTap: onTap,
        ),
      );
}

class CustomerPage extends StatefulWidget {
  const CustomerPage({super.key});
  @override
  State<CustomerPage> createState() => _CustomerPageState();
}

class _CustomerPageState extends State<CustomerPage> {
  int cartCount = 0;
  int tab = 0;
  final List<String> cartItems = [];

  final foods = const [
    ('Chicken Biryani', 'Andhra style • 30–40 min', '₹180', '🍛'),
    ('Veg Pizza', 'Cheese burst • 25–35 min', '₹220', '🍕'),
    ('Classic Burger', 'Freshly grilled • 20–30 min', '₹130', '🍔'),
    ('Masala Dosa', 'South Indian • 20–30 min', '₹90', '🥞'),
  ];

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          title: const Text('SwiftDrop'),
          actions: [
            IconButton(
              tooltip: 'Cart',
              onPressed: () => _showCart(),
              icon: Badge(
                  label: Text('$cartCount'),
                  child: const Icon(Icons.shopping_cart_outlined)),
            )
          ],
        ),
        body: IndexedStack(
          index: tab,
          children: [
            _foodHome(),
            const ParcelPage(),
            _trackingPage(),
          ],
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: tab,
          onDestinationSelected: (v) => setState(() => tab = v),
          destinations: const [
            NavigationDestination(
                icon: Icon(Icons.restaurant), label: 'Food'),
            NavigationDestination(
                icon: Icon(Icons.local_shipping), label: 'Parcel'),
            NavigationDestination(
                icon: Icon(Icons.location_searching), label: 'Track'),
          ],
        ),
      );

  Widget _foodHome() => ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Good food, delivered fast',
              style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          const Text('Choose from popular dishes near you.'),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
                color: pale, borderRadius: BorderRadius.circular(16)),
            child: const Row(
              children: [
                Icon(Icons.location_on, color: blue),
                SizedBox(width: 8),
                Expanded(child: Text('Delivering to: Add your address')),
                Icon(Icons.edit, size: 18),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Text('Popular restaurants',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          const Row(
            children: [
              Expanded(child: _RestaurantCard(name: 'Spice Kitchen', rating: '4.5', time: '30 min', emoji: '🍲')),
              SizedBox(width: 10),
              Expanded(child: _RestaurantCard(name: 'Pizza Corner', rating: '4.3', time: '25 min', emoji: '🍕')),
            ],
          ),
          const SizedBox(height: 20),
          const Text('Popular food items',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          ...foods.map((f) => Card(
                child: ListTile(
                  leading: Text(f.$4, style: const TextStyle(fontSize: 30)),
                  title: Text(f.$1,
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text('${f.$2}\n${f.$3}'),
                  isThreeLine: true,
                  trailing: FilledButton.tonal(
                    onPressed: () => setState(() {
                      cartCount++;
                      cartItems.add(f.$1);
                    }),
                    child: const Text('ADD'),
                  ),
                ),
              )),
        ],
      );

  Widget _trackingPage() => ListView(
        padding: const EdgeInsets.all(18),
        children: const [
          Text('Order Tracking',
              style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold)),
          SizedBox(height: 12),
          _InfoNote(
              text:
                  'No live order yet. After backend integration, order status and delivery-partner location will appear here.'),
          SizedBox(height: 18),
          _StatusStep(title: 'Order placed', done: true),
          _StatusStep(title: 'Restaurant preparing', done: false),
          _StatusStep(title: 'Picked up by delivery partner', done: false),
          _StatusStep(title: 'Delivered', done: false),
        ],
      );

  void _showCart() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Wrap(
            children: [
              const Text('Your Cart',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              if (cartItems.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 20),
                  child: Text('Your cart is empty. Add a food item first.'),
                )
              else ...[
                ...cartItems.map((e) => ListTile(
                      dense: true,
                      title: Text(e),
                      leading: const Icon(Icons.restaurant),
                    )),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: () {
                      Navigator.pop(ctx);
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => CheckoutPage(
                                  items: List<String>.from(cartItems))));
                    },
                    child: const Text('Proceed to Checkout'),
                  ),
                ),
              ]
            ],
          ),
        ),
      ),
    );
  }
}

class _RestaurantCard extends StatelessWidget {
  final String name, rating, time, emoji;
  const _RestaurantCard(
      {required this.name,
      required this.rating,
      required this.time,
      required this.emoji});
  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: const Color(0xFFE2E8F0))),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(emoji, style: const TextStyle(fontSize: 30)),
            Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
            Text('★ $rating • $time',
                style: const TextStyle(color: Colors.black54, fontSize: 12)),
          ],
        ),
      );
}

class CheckoutPage extends StatelessWidget {
  final List<String> items;
  const CheckoutPage({super.key, required this.items});
  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Checkout')),
        body: ListView(
          padding: const EdgeInsets.all(18),
          children: [
            const Text('Order summary',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            ...items.map((e) => ListTile(
                  leading: const Icon(Icons.fastfood),
                  title: Text(e),
                )),
            const SizedBox(height: 12),
            const _InfoNote(
                text:
                    'Demo checkout only. No money is collected in this version.'),
            const SizedBox(height: 20),
            FilledButton(
              onPressed: () => showDialog(
                context: context,
                builder: (_) => AlertDialog(
                  title: const Text('Demo order placed'),
                  content: const Text(
                      'This is a local test order. Real order submission needs a connected backend.'),
                  actions: [
                    TextButton(
                        onPressed: () => Navigator.popUntil(
                            context, (r) => r.isFirst),
                        child: const Text('Done'))
                  ],
                ),
              ),
              child: const Text('Place Demo Order'),
            )
          ],
        ),
      );
}

class ParcelPage extends StatefulWidget {
  const ParcelPage({super.key});
  @override
  State<ParcelPage> createState() => _ParcelPageState();
}

class _ParcelPageState extends State<ParcelPage> {
  final pickup = TextEditingController();
  final drop = TextEditingController();
  final item = TextEditingController();
  final weight = TextEditingController();
  @override
  void dispose() {
    pickup.dispose();
    drop.dispose();
    item.dispose();
    weight.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ListView(
        padding: const EdgeInsets.all(18),
        children: [
          const Text('Send a Parcel',
              style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const Text('Enter pickup and delivery details.'),
          const SizedBox(height: 18),
          _field(pickup, 'Pickup address', Icons.my_location),
          _field(drop, 'Delivery address', Icons.location_on),
          _field(item, 'Item description', Icons.inventory_2),
          _field(weight, 'Approx. weight (kg)', Icons.scale),
          const SizedBox(height: 12),
          FilledButton(
            onPressed: () {
              if ([pickup, drop, item].any((c) => c.text.trim().isEmpty)) {
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                    content: Text('Please fill pickup, delivery and item details.')));
                return;
              }
              showDialog(
                context: context,
                builder: (_) => AlertDialog(
                  title: const Text('Parcel details saved'),
                  content: const Text(
                      'Demo only. Booking and driver assignment require a backend.'),
                  actions: [
                    TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('OK'))
                  ],
                ),
              );
            },
            child: const Text('Continue'),
          ),
        ],
      );

  Widget _field(TextEditingController c, String label, IconData icon) =>
      Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: TextField(
          controller: c,
          decoration: InputDecoration(
            labelText: label,
            prefixIcon: Icon(icon),
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
        ),
      );
}

class DeliveryPage extends StatelessWidget {
  const DeliveryPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Delivery Partner')),
        body: ListView(
          padding: const EdgeInsets.all(18),
          children: [
            const Text('My Deliveries',
                style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            const _InfoNote(
                text:
                    'Demo delivery dashboard. Assigned jobs will appear here after server integration.'),
            const SizedBox(height: 14),
            const Card(
              child: ListTile(
                leading: Icon(Icons.receipt_long, color: blue),
                title: Text('Sample order SD-1001'),
                subtitle: Text('Pickup: Spice Kitchen\nDrop: Customer address'),
                isThreeLine: true,
                trailing: Icon(Icons.chevron_right),
              ),
            ),
            const SizedBox(height: 10),
            FilledButton.tonal(
                onPressed: () => _statusDialog(context),
                child: const Text('Update sample status')),
          ],
        ),
      );

  void _statusDialog(BuildContext context) {
    String status = 'Picked up';
    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          title: const Text('Update delivery status'),
          content: DropdownButtonFormField<String>(
            value: status,
            items: const [
              DropdownMenuItem(value: 'Picked up', child: Text('Picked up')),
              DropdownMenuItem(value: 'On the way', child: Text('On the way')),
              DropdownMenuItem(value: 'Delivered', child: Text('Delivered')),
            ],
            onChanged: (v) => setLocal(() => status = v ?? status),
          ),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: const Text('Cancel')),
            FilledButton(
                onPressed: () {
                  Navigator.pop(ctx);
                  ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Demo status: $status')));
                },
                child: const Text('Save')),
          ],
        ),
      ),
    );
  }
}

class AdminPage extends StatelessWidget {
  const AdminPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('SwiftDrop Admin')),
        body: ListView(
          padding: const EdgeInsets.all(18),
          children: [
            const Text('Admin Dashboard',
                style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold)),
            const SizedBox(height: 14),
            const _InfoNote(
                text:
                    'Demo dashboard only. Secure admin login and live records must be added before launch.'),
            const SizedBox(height: 12),
            const _AdminMetric(label: 'New Orders', value: '3', icon: Icons.receipt_long),
            const _AdminMetric(label: 'Restaurants', value: '8', icon: Icons.restaurant),
            const _AdminMetric(label: 'Delivery Partners', value: '5', icon: Icons.delivery_dining),
            const _AdminMetric(label: 'Open Complaints', value: '1', icon: Icons.support_agent),
            const _AdminMetric(label: 'Payments', value: 'Demo', icon: Icons.payments),
          ],
        ),
      );
}

class _AdminMetric extends StatelessWidget {
  final String label, value;
  final IconData icon;
  const _AdminMetric(
      {required this.label, required this.value, required this.icon});
  @override
  Widget build(BuildContext context) => Card(
        child: ListTile(
          leading: CircleAvatar(
              backgroundColor: pale, child: Icon(icon, color: blue)),
          title: Text(label),
          trailing: Text(value,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        ),
      );
}

class _StatusStep extends StatelessWidget {
  final String title;
  final bool done;
  const _StatusStep({required this.title, required this.done});
  @override
  Widget build(BuildContext context) => ListTile(
        leading: Icon(done ? Icons.check_circle : Icons.radio_button_unchecked,
            color: done ? Colors.green : Colors.grey),
        title: Text(title),
      );
}

class _InfoNote extends StatelessWidget {
  final String text;
  const _InfoNote({required this.text});
  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
            color: const Color(0xFFFFF7ED),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFFED7AA))),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.info_outline, color: Color(0xFF9A3412)),
            const SizedBox(width: 10),
            Expanded(
                child: Text(text,
                    style: const TextStyle(color: Color(0xFF7C2D12)))),
          ],
        ),
      );
}
