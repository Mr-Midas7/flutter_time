import 'package:flutter/material.dart';

class ReceiptScreen extends StatelessWidget {
  final int paraQty;
  final int plasterQty;
  final int antisepQty;
  final int vitQty;
  final double subtotal;
  final double discount;
  final double discountedAmount;
  final double vat;
  final double total;

  const ReceiptScreen({
    super.key,
    required this.paraQty,
    required this.plasterQty,
    required this.antisepQty,
    required this.vitQty,
    required this.subtotal,
    required this.discount,
    required this.discountedAmount,
    required this.vat,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Order Receipt'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Order prepared!', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const Divider(),
            
            if (paraQty > 0) Text('Paracetamol (x$paraQty) : ₱${(25 * paraQty).toStringAsFixed(2)}'),
            if (plasterQty > 0) Text('Plaster Set (x$plasterQty) : ₱${(50 * plasterQty).toStringAsFixed(2)}'),
            if (antisepQty > 0) Text('Antiseptic (x$antisepQty) : ₱${(80 * antisepQty).toStringAsFixed(2)}'),
            if (vitQty > 0) Text('Vitamin C (x$vitQty) : ₱${(120 * vitQty).toStringAsFixed(2)}'),
            
            const SizedBox(height: 20),
            
            // Updated the labels exactly as you requested
            Text('subtotal: ₱${subtotal.toStringAsFixed(2)}'),
            Text('discount(-20%): -₱${discount.toStringAsFixed(2)}'),
            Text('after disc: ₱${discountedAmount.toStringAsFixed(2)}'),
            Text('vat(12%): ₱${vat.toStringAsFixed(2)}'),
            
            const SizedBox(height: 20),
            Text('total: ₱${total.toStringAsFixed(2)}', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            
            const Spacer(),
            Center(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white, // White background
                  foregroundColor: Colors.black, // Black text
                ),
                onPressed: () {
                  Navigator.pop(context); 
                },
                child: const Padding(
                  padding: EdgeInsets.all(12.0),
                  child: Text('Go Back'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}