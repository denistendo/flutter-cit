import 'package:flutter/material.dart';

class MobileMoneyReceipt extends StatelessWidget {
  const MobileMoneyReceipt({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Transaction Receipt')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 16),
            const Icon(Icons.check_circle, color: Colors.green, size: 72),
            const SizedBox(height: 16),
            Text(
              'Payment Successful',
              textAlign: TextAlign.center,
              style: Theme.of(
                context,
              ).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 32),
            const ReceiptRow(label: 'Amount', value: 'UGX 25,000'),
            const SizedBox(height: 16),
            const ReceiptRow(label: 'Recipient', value: 'Deniss Tendo'),
            const SizedBox(height: 16),
            const ReceiptRow(label: 'Date', value: '23 December 2026'),
            const SizedBox(height: 16),
            const ReceiptRow(
              label: 'Transaction ID',
              value: 'TXN-20261223-001',
            ),
          ],
        ),
      ),
    );
  }
}

class ReceiptRow extends StatelessWidget {
  const ReceiptRow({super.key, required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: Theme.of(context).textTheme.bodyMedium),
        Text(
          value,
          style: Theme.of(
            context,
          ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}
