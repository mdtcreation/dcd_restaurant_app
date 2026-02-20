class ApiResponse<T> {
  final String? message;
  final bool? error;
  final int? count;

  ApiResponse({this.count, this.message, this.error});
}
