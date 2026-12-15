import 'package:flutter/material.dart';

void main() => runApp(const SeaMarketApp());

const ocean = Color(0xFF087E9B);
const navy = Color(0xFF12364A);
const aqua = Color(0xFFBFECEF);
const orange = Color(0xFFFF8A4C);

class SeaMarketApp extends StatelessWidget {
  const SeaMarketApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SEA MARKET',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: ocean),
        scaffoldBackgroundColor: const Color(0xFFF5F9FA),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFF5F9FA),
          foregroundColor: navy,
          elevation: 0,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
        ),
      ),
      home: const MarketplaceShell(),
    );
  }
}

class Product {
  Product({
    required this.id,
    required this.title,
    required this.category,
    required this.price,
    required this.city,
    required this.condition,
    required this.seller,
    required this.description,
    this.sold = false,
  });

  final String id;
  final String title;
  final String category;
  final int price;
  final String city;
  final String condition;
  final String seller;
  final String description;
  bool sold;
}

class MarketplaceShell extends StatefulWidget {
  const MarketplaceShell({super.key});

  @override
  State<MarketplaceShell> createState() => _MarketplaceShellState();
}

class _MarketplaceShellState extends State<MarketplaceShell> {
  int tab = 0;
  String query = '';
  String category = 'الكل';
  final Set<String> favorites = {};
  final List<Product> products = [
    Product(id: 'p1', title: 'لوح Bodyboard', category: 'Bodyboard', price: 450,
      city: 'الجديدة', condition: 'مستعمل بحالة جيدة', seller: 'Youssef Surf',
      description: 'لوح مستعمل، مناسب للمبتدئين. المعاينة والتسليم بالاتفاق مع البائع.'),
    Product(id: 'p2', title: 'زعانف غوص', category: 'Diving', price: 300,
      city: 'الدار البيضاء', condition: 'مستعمل', seller: 'Marine Shop',
      description: 'زعانف للغوص والسباحة، المقاس يحدد عند التواصل.'),
    Product(id: 'p3', title: 'صنارة صيد', category: 'Fishing', price: 220,
      city: 'أكادير', condition: 'جديد', seller: 'Hamza',
      description: 'صنارة صيد بحري جديدة.'),
    Product(id: 'p4', title: 'قناع Snorkeling', category: 'Snorkeling', price: 150,
      city: 'الجديدة', condition: 'جديد', seller: 'Ocean Store',
      description: 'قناع سباحة مع أنبوب تنفس.')
  ];

  List<Product> get visibleProducts {
    return products.where((p) {
      final matchesQuery = '${p.title} ${p.category} ${p.city}'
          .toLowerCase().contains(query.toLowerCase());
      final matchesCategory = category == 'الكل' || p.category == category;
      final matchesTab = tab != 3 || favorites.contains(p.id);
      return !p.sold && matchesQuery && matchesCategory && matchesTab;
    }).toList();
  }

  void addProduct(Product p) => setState(() => products.insert(0, p));

  @override
  Widget build(BuildContext context) {
    final pages = [
      _homePage(),
      _searchPage(),
      _favoritesPage(),
      _profilePage(),
    ];
    return Scaffold(
      appBar: AppBar(
        title: const Text('SEA MARKET 🌊',
          style: TextStyle(fontWeight: FontWeight.w900, color: ocean, letterSpacing: .4)),
        actions: [
          IconButton(onPressed: () => _showLanguageDialog(),
            icon: const Icon(Icons.language, color: navy)),
        ],
      ),
      body: pages[tab],
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openAddProduct,
        backgroundColor: orange,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('أضف إعلاناً', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected: (i) => setState(() => tab = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'الرئيسية'),
          NavigationDestination(icon: Icon(Icons.search), label: 'البحث'),
          NavigationDestination(icon: Icon(Icons.favorite_border), selectedIcon: Icon(Icons.favorite), label: 'المفضلة'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'حسابي'),
        ],
      ),
    );
  }

  Widget _homePage() {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(colors: [navy, ocean]),
            borderRadius: BorderRadius.circular(22),
          ),
          child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('عالم البحر بين يديك', style: TextStyle(color: Colors.white, fontSize: 23, fontWeight: FontWeight.bold)),
            SizedBox(height: 6),
            Text('اشترِ وبِع معداتك البحرية بسهولة', style: TextStyle(color: aqua)),
          ]),
        ),
        const SizedBox(height: 20),
        _searchField(),
        const SizedBox(height: 20),
        const Text('اكتشف الأقسام', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: navy)),
        const SizedBox(height: 10),
        Wrap(spacing: 8, runSpacing: 8, children: [
          for (final c in ['الكل', 'Bodyboard', 'Diving', 'Fishing', 'Snorkeling', 'Kayak'])
            ChoiceChip(
              label: Text(c),
              selected: category == c,
              onSelected: (_) => setState(() { category = c; tab = 0; }),
              selectedColor: aqua,
            ),
        ]),
        const SizedBox(height: 20),
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          const Text('أحدث الإعلانات', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: navy)),
          Text('${visibleProducts.length} إعلان', style: const TextStyle(color: ocean)),
        ]),
        const SizedBox(height: 10),
        _productGrid(visibleProducts),
      ],
    );
  }

  Widget _searchPage() => ListView(
    padding: const EdgeInsets.all(16),
    children: [
      const Text('ابحث عن معداتك', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: navy)),
      const SizedBox(height: 14),
      _searchField(),
      const SizedBox(height: 12),
      Wrap(spacing: 8, children: [
        for (final c in ['الكل', 'Bodyboard', 'Diving', 'Fishing', 'Snorkeling', 'Kayak'])
          ChoiceChip(label: Text(c), selected: category == c,
            onSelected: (_) => setState(() => category = c)),
      ]),
      const SizedBox(height: 18),
      _productGrid(visibleProducts),
    ],
  );

  Widget _favoritesPage() => ListView(
    padding: const EdgeInsets.all(16),
    children: [
      const Text('منتجاتك المفضلة', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: navy)),
      const SizedBox(height: 16),
      _productGrid(visibleProducts),
      if (visibleProducts.isEmpty)
        const Center(child: Padding(
          padding: EdgeInsets.all(30),
          child: Text('لم تحفظ أي منتج بعد. اضغط على رمز القلب في الإعلان.'),
        )),
    ],
  );

  Widget _profilePage() => ListView(
    padding: const EdgeInsets.all(16),
    children: [
      Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(color: aqua, borderRadius: BorderRadius.circular(20)),
        child: const Column(children: [
          CircleAvatar(radius: 34, backgroundColor: Colors.white, child: Icon(Icons.person, size: 38, color: ocean)),
          SizedBox(height: 10),
          Text('مرحباً بك في SEA MARKET', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: navy)),
          Text('النموذج التجريبي — تسجيل الدخول غير مفعل بعد', textAlign: TextAlign.center),
        ]),
      ),
      const SizedBox(height: 16),
      _profileTile(Icons.inventory_2_outlined, 'إعلاناتي', 'إدارة المنتجات التي نشرتها'),
      _profileTile(Icons.storefront_outlined, 'نوع الحساب', 'فرد أو محل تجاري'),
      _profileTile(Icons.language, 'اللغة', 'العربية · Français · English', onTap: _showLanguageDialog),
      _profileTile(Icons.help_outline, 'المساعدة والأمان', 'التبليغ عن إعلان أو حساب'),
    ],
  );

  Widget _profileTile(IconData icon, String title, String subtitle, {VoidCallback? onTap}) =>
    Card(color: Colors.white, elevation: 0, child: ListTile(
      leading: Icon(icon, color: ocean), title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(subtitle), trailing: const Icon(Icons.chevron_right), onTap: onTap,
    ));

  Widget _searchField() => TextField(
    onChanged: (v) => setState(() => query = v),
    decoration: const InputDecoration(
      hintText: 'ابحث عن لوح، زعانف، صنارة...',
      prefixIcon: Icon(Icons.search, color: ocean),
    ),
  );

  Widget _productGrid(List<Product> items) {
    if (items.isEmpty) return const Padding(
      padding: EdgeInsets.all(24), child: Center(child: Text('لا توجد منتجات مطابقة حالياً.')));
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: items.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, mainAxisSpacing: 12, crossAxisSpacing: 12, childAspectRatio: .78),
      itemBuilder: (context, i) {
        final p = items[i];
        return InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () => _showProduct(p),
          child: Card(
            color: Colors.white, elevation: 0, clipBehavior: Clip.antiAlias,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Expanded(child: Container(
                width: double.infinity, color: aqua,
                child: Icon(_categoryIcon(p.category), size: 58, color: ocean),
              )),
              Padding(padding: const EdgeInsets.fromLTRB(10, 8, 10, 10), child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(p.title, maxLines: 1, overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.bold, color: navy)),
                  Text('${p.price} DH', style: const TextStyle(color: ocean, fontWeight: FontWeight.w900, fontSize: 16)),
                  Row(children: [const Icon(Icons.location_on_outlined, size: 14), Expanded(child: Text(p.city, style: const TextStyle(fontSize: 12)))]),
                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                    Text(p.condition, style: const TextStyle(fontSize: 10, color: Colors.black54)),
                    IconButton(
                      visualDensity: VisualDensity.compact,
                      onPressed: () => setState(() {
                        favorites.contains(p.id) ? favorites.remove(p.id) : favorites.add(p.id);
                      }),
                      icon: Icon(favorites.contains(p.id) ? Icons.favorite : Icons.favorite_border,
                        color: favorites.contains(p.id) ? Colors.red : navy, size: 20),
                    ),
                  ]),
                ],
              )),
            ]),
          ),
        );
      },
    );
  }

  IconData _categoryIcon(String c) {
    switch (c) {
      case 'Bodyboard': return Icons.surfing;
      case 'Diving': return Icons.scuba_diving;
      case 'Fishing': return Icons.phishing;
      case 'Kayak': return Icons.kayaking;
      default: return Icons.waves;
    }
  }

  void _showProduct(Product p) {
    showModalBottomSheet(
      context: context, isScrollControlled: true, backgroundColor: Colors.transparent,
      builder: (_) => Container(
        padding: const EdgeInsets.all(22),
        decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
        child: SafeArea(child: Wrap(children: [
          Center(child: Container(width: 42, height: 4, decoration: BoxDecoration(color: Colors.black12, borderRadius: BorderRadius.circular(8)))),
          const SizedBox(height: 20),
          Container(height: 150, width: double.infinity, decoration: BoxDecoration(color: aqua, borderRadius: BorderRadius.circular(18)),
            child: Icon(_categoryIcon(p.category), color: ocean, size: 75)),
          const SizedBox(height: 16),
          Text(p.title, style: const TextStyle(fontSize: 23, fontWeight: FontWeight.bold, color: navy)),
          Text('${p.price} DH', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: ocean)),
          Text('${p.city} · ${p.condition}'),
          const SizedBox(height: 10),
          Text(p.description),
          const SizedBox(height: 12),
          ListTile(leading: const Icon(Icons.store, color: ocean), title: Text(p.seller), subtitle: const Text('البائع')),
          const SizedBox(height: 8),
          const Text('التواصل مع البائع سيكون عبر الهاتف أو WhatsApp بعد ربط بياناته في النسخة المتصلة.'),
          const SizedBox(height: 12),
          SizedBox(width: double.infinity, child: FilledButton.icon(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.phone), label: const Text('التواصل مع البائع — غير مفعل في النموذج'),
          )),
        ])),
      ),
    );
  }

  void _openAddProduct() {
    final title = TextEditingController();
    final price = TextEditingController();
    final city = TextEditingController(text: 'الجديدة');
    final description = TextEditingController();
    String cat = 'Bodyboard';
    String condition = 'مستعمل';
    showModalBottomSheet(
      context: context, isScrollControlled: true, backgroundColor: Colors.transparent,
      builder: (sheetContext) => StatefulBuilder(builder: (context, setSheet) => Container(
        padding: EdgeInsets.fromLTRB(20, 20, 20, MediaQuery.of(context).viewInsets.bottom + 20),
        decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
        child: SingleChildScrollView(child: Column(
          crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min,
          children: [
            const Text('إضافة إعلان جديد', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: navy)),
            const SizedBox(height: 14),
            TextField(controller: title, decoration: const InputDecoration(labelText: 'اسم المنتوج')),
            const SizedBox(height: 10),
            DropdownButtonFormField<String>(value: cat, decoration: const InputDecoration(labelText: 'التصنيف'),
              items: ['Bodyboard','Diving','Fishing','Snorkeling','Kayak'].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
              onChanged: (v) => setSheet(() => cat = v ?? cat)),
            const SizedBox(height: 10),
            TextField(controller: price, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'السعر بالدرهم')),
            const SizedBox(height: 10),
            TextField(controller: city, decoration: const InputDecoration(labelText: 'المدينة')),
            const SizedBox(height: 10),
            DropdownButtonFormField<String>(value: condition, decoration: const InputDecoration(labelText: 'حالة المنتوج'),
              items: ['جديد','مستعمل','مستعمل بحالة جيدة'].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
              onChanged: (v) => setSheet(() => condition = v ?? condition)),
            const SizedBox(height: 10),
            TextField(controller: description, maxLines: 3, decoration: const InputDecoration(labelText: 'وصف المنتوج')),
            const SizedBox(height: 16),
            SizedBox(width: double.infinity, child: FilledButton(
              style: FilledButton.styleFrom(backgroundColor: ocean),
              onPressed: () {
                final amount = int.tryParse(price.text.trim());
                if (title.text.trim().isEmpty || amount == null || amount <= 0 || city.text.trim().isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('أدخل اسم المنتوج والسعر والمدينة بشكل صحيح.')));
                  return;
                }
                addProduct(Product(
                  id: DateTime.now().microsecondsSinceEpoch.toString(),
                  title: title.text.trim(), category: cat, price: amount,
                  city: city.text.trim(), condition: condition, seller: 'مستخدم تجريبي',
                  description: description.text.trim(),
                ));
                Navigator.pop(sheetContext);
                setState(() { tab = 0; category = 'الكل'; query = ''; });
                ScaffoldMessenger.of(this.context).showSnackBar(const SnackBar(content: Text('تمت إضافة الإعلان إلى النموذج التجريبي.')));
              },
              child: const Text('نشر الإعلان'),
            )),
          ],
        )),
      )),
    );
  }

  void _showLanguageDialog() {
    showDialog(context: context, builder: (_) => AlertDialog(
      title: const Text('لغة التطبيق'),
      content: const Column(mainAxisSize: MainAxisSize.min, children: [
        ListTile(leading: Text('🇲🇦'), title: Text('العربية'), subtitle: Text('قيد الإعداد')),
        ListTile(leading: Text('🇫🇷'), title: Text('Français'), subtitle: Text('À venir')),
        ListTile(leading: Text('🇬🇧'), title: Text('English'), subtitle: Text('Coming soon')),
      ]),
      actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('إغلاق'))],
    ));
  }
}
