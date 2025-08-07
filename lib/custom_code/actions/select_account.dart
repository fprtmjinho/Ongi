import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../backend/schema/enums/account_type.dart';
import '../../generated_by_flutter_flow/pages/account/login/login_widget.dart';

Future selectAccount(BuildContext context, AccountType? type) async {
  selectedAccountType = type;
  restartApp?.call();
  await Navigator.push(
    context,
    MaterialPageRoute(builder: (_) => const LoginWidget()),
  );
}