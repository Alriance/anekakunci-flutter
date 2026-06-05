class ApiResponse<T> {
  final bool succes;
  final String message;
  final T? data;

  ApiResponse({
    required this.succes,
    required this.message,
    required this.data,
  });
}
