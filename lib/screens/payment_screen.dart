import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/cart_provider.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  String paymentMethod = "Cash on Delivery";

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Payment"),
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Select Payment Method",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            RadioListTile(
              value: "Cash on Delivery",
              groupValue: paymentMethod,
              activeColor: Colors.deepOrange,
              title: const Text("Cash on Delivery"),
              secondary: const Icon(Icons.money),
              onChanged: (value) {
                setState(() {
                  paymentMethod = value.toString();
                });
              },
            ),

            RadioListTile(
              value: "UPI",
              groupValue: paymentMethod,
              activeColor: Colors.deepOrange,
              title: const Text("UPI"),
              secondary: const Icon(Icons.account_balance_wallet),
              onChanged: (value) {
                setState(() {
                  paymentMethod = value.toString();
                });
              },
            ),

            RadioListTile(
              value: "Credit / Debit Card",
              groupValue: paymentMethod,
              activeColor: Colors.deepOrange,
              title: const Text("Credit / Debit Card"),
              secondary: const Icon(Icons.credit_card),
              onChanged: (value) {
                setState(() {
                  paymentMethod = value.toString();
                });
              },
            ),

            const Spacer(),

            Text(
              "Total: ₹${cart.totalAmount.toStringAsFixed(0)}",
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.deepOrange,
              ),
            ),

            const SizedBox(height: 15),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepOrange,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (_) => AlertDialog(
                      title: const Text("🎉 Order Placed"),
                      content: Text(
                        "Payment Method: $paymentMethod\n\nYour order has been placed successfully!",
                      ),
                      actions: [
                        TextButton(
                          onPressed: () {
                            cart.clear();
                            Navigator.pop(context);
                            Navigator.pop(context);
                            Navigator.pop(context);
                          },
                          child: const Text(
                            "OK",
                            style: TextStyle(color: Colors.deepOrange),
                          ),
                        ),
                      ],
                    ),
                  );
                },
                child: const Text(
                  "Confirm Order",
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}