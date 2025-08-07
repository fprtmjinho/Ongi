import 'package:universal_io/io.dart' as io;
import 'package:flutter/foundation.dart' show kIsWeb;

final class Platform {
  static bool isMobile() {
    return (isAndroid() || isIOS());
  }

  static bool isAndroid() {
    return (io.Platform.isAndroid);
  }

  static bool isIOS() {
    return (io.Platform.isIOS);
  }

  static bool isWeb() {
    return kIsWeb;
  }
}