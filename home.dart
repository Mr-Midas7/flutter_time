import 'package:flutter/material.dart';
import 'second.dart';

class MedicineScreen extends StatefulWidget {
  const MedicineScreen({super.key});

  @override
  State<MedicineScreen> createState() => _MedicineScreenState();
}

class _MedicineScreenState extends State<MedicineScreen> {
  TextEditingController paraController = TextEditingController();
  TextEditingController plasterController = TextEditingController();
  TextEditingController antisepController = TextEditingController();
  TextEditingController vitController = TextEditingController();

  double subtotal = 0.0;
  double discount = 0.0;
  double discountedAmount = 0.0;
  double vat = 0.0;
  double total = 0.0;

  void calculateTotal() {
    setState(() {
      int paraQty = int.tryParse(paraController.text) ?? 0;
      int plasterQty = int.tryParse(plasterController.text) ?? 0;
      int antisepQty = int.tryParse(antisepController.text) ?? 0;
      int vitQty = int.tryParse(vitController.text) ?? 0;

      subtotal = (25.0 * paraQty) + (50.0 * plasterQty) + (80.0 * antisepQty) + (120.0 * vitQty);
      discount = subtotal * 0.20;
      discountedAmount = subtotal - discount;
      vat = discountedAmount * 0.12;
      total = discountedAmount + vat;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('medicart'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Paracetamol (₱25)', style: TextStyle(fontSize: 16)),
                    SizedBox(
                      width: 60,
                      child: TextField(
                        controller: paraController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(labelText: 'Qty'),
                        onChanged: (value) {
                          calculateTotal();
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
            
            Card(
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Plaster Set (₱50)', style: TextStyle(fontSize: 16)),
                    SizedBox(
                      width: 60,
                      child: TextField(
                        controller: plasterController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(labelText: 'Qty'),
                        onChanged: (value) {
                          calculateTotal();
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Antiseptic (₱80)', style: TextStyle(fontSize: 16)),
                    SizedBox(
                      width: 60,
                      child: TextField(
                        controller: antisepController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(labelText: 'Qty'),
                        onChanged: (value) {
                          calculateTotal();
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Vitamin C (₱120)', style: TextStyle(fontSize: 16)),
                    SizedBox(
                      width: 60,
                      child: TextField(
                        controller: vitController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(labelText: 'Qty'),
                        onChanged: (value) {
                          calculateTotal();
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 20),
            
            // Added the labels back here to match the receipt screen
            Text('subtotal: ₱${subtotal.toStringAsFixed(2)}'),
            Text('discount(-20%): -₱${discount.toStringAsFixed(2)}'),
            Text('after disc: ₱${discountedAmount.toStringAsFixed(2)}'),
            Text('vat(12%): ₱${vat.toStringAsFixed(2)}'),
            const SizedBox(height: 10),
            Text('total: ₱${total.toStringAsFixed(2)}', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            
            const SizedBox(height: 30),
            Center(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white, // White background
                  foregroundColor: Colors.black, // Black text
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ReceiptScreen(
                        paraQty: int.tryParse(paraController.text) ?? 0,
                        plasterQty: int.tryParse(plasterController.text) ?? 0,
                        antisepQty: int.tryParse(antisepController.text) ?? 0,
                        vitQty: int.tryParse(vitController.text) ?? 0,
                        subtotal: subtotal,
                        discount: discount,
                        discountedAmount: discountedAmount,
                        vat: vat,
                        total: total,
                      ),
                    ),
                  );
                },
                child: const Padding(
                  padding: EdgeInsets.all(12.0),
                  child: Text('Place Order', style: TextStyle(fontSize: 18)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}