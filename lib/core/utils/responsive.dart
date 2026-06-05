class Responsive {
  static int getCrossAxisCount(double width) {
    if (width >= 1200) {
      return 4; // PC
    } else if (width >= 800) {
      return 3; // tablet besar
    } else if (width >= 600) {
      return 2; // tablet kecil
    } else {
      return 1; // HP
    }
  }

  static double getChildAspectRatio(double width) {
    if (width >= 1200) {
      return 0.8;
    } else if (width >= 800) {
      return 0.75;
    } else {
      return 0.7;
    }
  }
}
