import 'package:flutter_riverpod/legacy.dart';
import 'package:snaptocode/core/utils/util_services.dart';

class UtilNotifier extends StateNotifier<bool> {
  UtilNotifier() : super(_isProModelInUse());

  static bool _isProModelInUse() {
    return UtilServices.isProModelInUse();
  }

  void setProModelInUse(bool isProModel) {
    UtilServices.setProModelInUse(isProModel);
    state = isProModel;
  }
}

final utilsProvider = StateNotifierProvider<UtilNotifier, bool>(
  (ref) => UtilNotifier(),
);
