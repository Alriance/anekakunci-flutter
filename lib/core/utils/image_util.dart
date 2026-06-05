import '../config/api_config.dart';

class ImageUtil {
  static String getImageUrl(String? fileName) {
    if (fileName == null || fileName.isEmpty) {
      return "";
    }

    return "${ApiConfig.baseUrl.replaceAll('/api', '')}/public/parts/$fileName";
  }
}
