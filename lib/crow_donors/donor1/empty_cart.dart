// ملف جاهز موحّد بواسطة الغراب من مشروع مفتوح المصدر: https://github.com/SinaSys/flutter_ecommerce_app
// الرخصة: BSD-2-Clause (نسختها في licenses/sinasys-flutter_ecommerce_app-LICENSE.txt)
// الملف الأصلي: lib/src/view/widget/empty_cart.dart — عُدّل بترويسة المصدر والربط في سجلّ المانحين فقط.
import 'package:flutter/material.dart';

class EmptyCart extends StatelessWidget {
  const EmptyCart({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Center(
            child: Image.asset('assets/images/empty_cart.png'),
          ),
        ),
        const Text(
          "Empty cart",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        )
      ],
    );
  }
}
