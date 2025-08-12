import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:xii_rpl_3/models/barang_model.dart';

class BarangService {
  final String baseUrl = "https://dummyjson.com";

  // Ambil semua produk
  Future<barang> getProducts() async {
    final response = await http.get(
      Uri.parse("$baseUrl/products"),
      headers: {
        "Content-Type": "application/json",
      },
    );

    if (response.statusCode == 200) {
      return barang.fromJson(jsonDecode(response.body));
    } else {
      throw Exception("Gagal mengambil data produk");
    }
  }

  // Ambil produk berdasarkan ID
  Future<Products> getProductById(int id) async {
    final response = await http.get(
      Uri.parse("$baseUrl/products/$id"),
      headers: {
        "Content-Type": "application/json",
      },
    );

    if (response.statusCode == 200) {
      return Products.fromJson(jsonDecode(response.body));
    } else {
      throw Exception("Gagal mengambil produk dengan ID $id");
    }
  }

  // Cari produk berdasarkan kata kunci
  Future<barang> searchProducts(String query) async {
    final response = await http.get(
      Uri.parse("$baseUrl/products/search?q=$query"),
      headers: {
        "Content-Type": "application/json",
      },
    );

    if (response.statusCode == 200) {
      return barang.fromJson(jsonDecode(response.body));
    } else {
      throw Exception("Gagal mencari produk");
    }
  }
}
