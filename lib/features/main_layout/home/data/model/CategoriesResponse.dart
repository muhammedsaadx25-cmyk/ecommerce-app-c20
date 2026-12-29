import 'pagination_info.dart';
import 'category.dart';

class CategoriesResponse {
  CategoriesResponse({
      this.results, 
      this.metadata, 
      this.categories,});

  CategoriesResponse.fromJson(dynamic json) {
    results = json['results'];
    metadata = json['metadata'] != null ? PaginationInfo.fromJson(json['metadata']) : null;
    if (json['data'] != null) {
      categories = [];
      json['data'].forEach((v) {
        categories?.add(Category.fromJson(v));
      });
    }
  }
  int? results;
  PaginationInfo? metadata;
  List<Category>? categories;



}