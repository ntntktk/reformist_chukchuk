import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lms_app/theme/theme_provider.dart';

class PaymentButton extends ConsumerWidget {
  final bool isAllChecked;
  final String price;
  final VoidCallback onProcessPayment;

  const PaymentButton({
    super.key,
    required this.isAllChecked,
    required this.price,
    required this.onProcessPayment,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeRef = ref.watch(themeProvider);
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: SizedBox(
        width: double.infinity,
        height: 50,
        child: ElevatedButton(
          onPressed: isAllChecked ? onProcessPayment : null,
          style: ElevatedButton.styleFrom(
            backgroundColor:
                isAllChecked ? themeRef.primaryColor : Colors.grey[400],
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: Text(
            "${price}원 결제",
            style: const TextStyle(fontSize: 18, color: Colors.white),
          ),
        ),
      ),
    );
  }
}
