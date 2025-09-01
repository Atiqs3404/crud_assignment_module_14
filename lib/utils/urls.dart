class Urls {
  static const String _baseURL = "http://35.73.30.144:2008/api/v1";

  static const String getProductURL = "$_baseURL/ReadProduct";
  static const String createProductURL = "$_baseURL/CreateProduct";
  static String updateProductURL(String id) => "$_baseURL/UpdateProduct/$id";
  static String deleteProductURL(String id) => "$_baseURL/DeleteProduct/$id";
}
