import 'package:flutter/material.dart';

class CustomerHomeScreen extends StatefulWidget {
  const CustomerHomeScreen({super.key});

  @override
  State<CustomerHomeScreen> createState() => _CustomerHomeScreenState();
}

class _CustomerHomeScreenState extends State<CustomerHomeScreen> {
  String _selectedVehicle = 'بيك أب';
  final TextEditingController _pickupController = TextEditingController();
  final TextEditingController _dropoffController = TextEditingController();

  final List> _vehicles = [
    {'name': 'بيك أب', 'icon': Icons.local_shipping_outlined, 'desc': 'حمل خفيف ومتوسط'},
    {'name': 'كيا حمل', 'icon': Icons.fire_truck_outlined, 'desc': 'أثاث ومواد بناء'},
    {'name': 'دينا / تريلة', 'icon': Icons.rv_hookup, 'desc': 'حمولات كبيرة'},
  ];

  @override
  void dispose() {
    _pickupController.dispose();
    _dropoffController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('حملني', style: TextStyle(fontWeight: FontWeight.bold)),
          centerTitle: true,
          elevation: 0,
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: ListView(
            children: [
              // ترحيب
              const Text(
                'وين تريد تنقل حملك اليوم؟',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),

              // حقل موقع الانطلاق
              TextField(
                controller: _pickupController,
                decoration: InputDecoration(
                  labelText: 'موقع التحميل (من)',
                  prefixIcon: const Icon(Icons.my_location, color: Colors.green),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
              const SizedBox(height: 12),

              // حقل موقع الوصول
              TextField(
                controller: _dropoffController,
                decoration: InputDecoration(
                  labelText: 'موقع التفريغ (إلى)',
                  prefixIcon: const Icon(Icons.location_on, color: Colors.red),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
              const SizedBox(height: 24),

              // اختيار نوع المركبة
              const Text(
                'اختر نوع المركبة:',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              ..._vehicles.map((vehicle) {
                final bool isSelected = _selectedVehicle == vehicle['name'];
                return Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: BorderSide(
                      color: isSelected ? Colors.blue : Colors.grey.shade300,
                      width: isSelected ? 2 : 1,
                    ),
                  ),
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    leading: Icon(
                      vehicle['icon'],
                      size: 32,
                      color: isSelected ? Colors.blue : Colors.grey,
                    ),
                    title: Text(
                      vehicle['name'],
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(vehicle['desc']),
                    trailing: isSelected
                        ? const Icon(Icons.check_circle, color: Colors.blue)
                        : null,
                    onTap: () {
                      setState(() {
                        _selectedVehicle = vehicle['name'];
                      });
                    },
                  ),
                );
              }),
              const SizedBox(height: 24),

              // زر الطلب
              SizedBox(
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('تم إرسال طلب ($_selectedVehicle) بنجاح!'),
                      ),
                    );
                  },
                  child: const Text(
                    'اطلب الآن',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
