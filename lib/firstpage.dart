import 'package:flutter/material.dart';

class Firstpage extends StatefulWidget {
  const Firstpage({super.key});

  @override
  State<Firstpage> createState() => _FirstpageState();
}

class _FirstpageState extends State<Firstpage> {
  final _formKey = GlobalKey<FormState>();

  // 1. ประกาศตัวแปร Controller (ส่วนที่ขาดหายไป)
  final _nameController = TextEditingController();
  final _surnameController = TextEditingController();
  final _idController = TextEditingController();
  final _phoneController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("ameeru")),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
      
                const Text("ชื่อ"),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _nameController, // 2. ใส่ Controller ให้ช่องนี้
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.person),
                    labelText: "กรอกชื่อ",
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
                  ),
                  validator: (value) => (value == null || value.isEmpty) ? 'กรุณากรอกชื่อ' : null,
                ),
      
                const SizedBox(height: 16),
      
                const Text("นามสกุล"),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _surnameController, // 2. ใส่ Controller ให้ช่องนี้
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.person_outline),
                    labelText: "กรอกนามสกุล",
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
                  ),
                  validator: (value) => (value == null || value.isEmpty) ? 'กรุณากรอกนามสกุล' : null,
                ),
      
                const SizedBox(height: 16),
      
                const Text("รหัสนิสิต"),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _idController, // 2. ใส่ Controller ให้ช่องนี้
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.badge),
                    labelText: "กรอกรหัสนิสิต",
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
                  ),
                  validator: (value) => (value == null || value.isEmpty) ? 'กรุณากรอกรหัสนิสิต' : null,
                ),
      
                const SizedBox(height: 16),
      
                const Text("เบอร์โทร"),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _phoneController, // 2. ใส่ Controller ให้ช่องนี้
                  keyboardType: TextInputType.phone,
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.phone),
                    labelText: "กรอกเบอร์โทร",
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
                  ),
                  validator: (value) => (value == null || value.isEmpty) ? 'กรุณากรอกเบอร์โทร' : null,
                ),
      
                const SizedBox(height: 24),
      
                Center(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                    ),
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        
                        // 3. ตอนนี้คอมรู้จักตัวแปรพวกนี้แล้ว (ไม่แดงแล้ว)
                        print("ชื่อ: ${_nameController.text}");
                        print("นามสกุล: ${_surnameController.text}");
                        print("เบอร์โทร: ${_phoneController.text}");

                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("บันทึกข้อมูลเรียบร้อย")),
                        );
                      }
                    },
                    child: const Text("ยืนยัน", style: TextStyle(fontSize: 16)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}