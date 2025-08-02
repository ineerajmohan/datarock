import 'package:provider/provider.dart';

import '../controller/auth_controller.dart';

class AuthProvider extends ChangeNotifierProvider<AuthController> {
  AuthProvider() : super(create: (_) => AuthController());
}
