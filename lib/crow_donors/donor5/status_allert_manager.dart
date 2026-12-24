// ملف جاهز موحّد بواسطة الغراب من مشروع مفتوح المصدر: https://github.com/woosignal/flutter-woocommerce-app
// الرخصة: BSD-2-Clause (نسختها في licenses/woosignal-flutter-woocommerce-app-LICENSE.txt)
// الملف الأصلي: LabelStoreMax/lib/bootstrap/status_alert/utils/status_allert_manager.dart — عُدّل بترويسة المصدر والربط في سجلّ المانحين فقط.
//  Label StoreMax
//
//  Created by Anthony Gordon.
//  2026, WooSignal Ltd. All rights reserved.
//

//  Unless required by applicable law or agreed to in writing, software
//  distributed under the License is distributed on an "AS IS" BASIS,
//  WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.

import 'package:flutter/material.dart';

class StatusAlertManager {
  static OverlayState? state;
  static OverlayEntry? alert;
  static bool isVisible = false;

  static void createView({
    required BuildContext context,
    required Widget child,
    bool dismissOnBackgroundTap = false,
  }) async {
    if (dismissOnBackgroundTap) {
      showDialog(
        context: context,
        builder: (_) => child,
        barrierColor: Colors.transparent,
      );
    } else if (!isVisible) {
      dismiss();
      state = Overlay.of(context);
      alert = OverlayEntry(builder: (_) => child);
      isVisible = true;
      state!.insert(alert!);
    }
  }

  static void dismiss() async {
    if (!isVisible) {
      return;
    }
    isVisible = false;
    alert?.remove();
  }
}
