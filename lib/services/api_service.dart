import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String _baseUrl = "143.198.118.203:8100";
  static const String _user = "test";
  static const String _pass = "test2023";

  static String get _basicAuth {
    return 'Basic ${base64Encode(utf8.encode('$_user:$_pass'))}';
  }

  static Map<String, String> get _headers {
    return {
      'Content-Type': 'application/json',
      'Authorization': _basicAuth,
    };
  }

  // ==================== PRODUCTOS ====================
  
  static Future<List<dynamic>> getProducts() async {
    try {
      final uri = Uri.http(_baseUrl, '/ejemplos/product_list_rest/');
      final response = await http.get(uri, headers: _headers);
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        
        if (data is Map) {
          var list = data['Listado'] ?? 
                     data['products'] ?? 
                     data['data'] ?? 
                     data['product'] ?? [];
          
          return list is List ? list : [];
        }
        return data is List ? data : [];
      } else {
        throw Exception('Error al cargar productos: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error de conexión: $e');
    }
  }

  static Future<bool> addProduct(Map<String, dynamic> product) async {
    try {
      final uri = Uri.http(_baseUrl, '/ejemplos/product_add_rest/');
      final response = await http.post(
        uri,
        headers: _headers,
        body: json.encode(product),
      );
      
      return response.statusCode == 200 || response.statusCode == 201;
    } catch (e) {
      throw Exception('Error al agregar producto: $e');
    }
  }

  static Future<bool> editProduct(Map<String, dynamic> product) async {
    try {
      final uri = Uri.http(_baseUrl, '/ejemplos/product_edit_rest/');
      final response = await http.post(
        uri,
        headers: _headers,
        body: json.encode(product),
      );
      
      return response.statusCode == 200;
    } catch (e) {
      throw Exception('Error al editar producto: $e');
    }
  }

  static Future<bool> deleteProduct(int productId) async {
    try {
      final uri = Uri.http(_baseUrl, '/ejemplos/product_del_rest/');
      final response = await http.post(
        uri,
        headers: _headers,
        body: json.encode({'product_id': productId}),
      );
      
      return response.statusCode == 200;
    } catch (e) {
      throw Exception('Error al eliminar producto: $e');
    }
  }

  // ==================== CATEGORÍAS ====================
  
  static Future<List<dynamic>> getCategories() async {
    try {
      final uri = Uri.http(_baseUrl, '/ejemplos/category_list_rest/');
      final response = await http.get(uri, headers: _headers);
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        
        if (data is Map) {
          var list = data['Listado Categorias'] ?? 
                     data['Listado'] ??
                     data['categories'] ?? 
                     data['data'] ?? [];
          
          return list is List ? list : [];
        }
        return data is List ? data : [];
      } else {
        throw Exception('Error al cargar categorías: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error de conexión: $e');
    }
  }

  static Future<bool> addCategory(Map<String, dynamic> category) async {
    try {
      final uri = Uri.http(_baseUrl, '/ejemplos/category_add_rest/');
      final response = await http.post(
        uri,
        headers: _headers,
        body: json.encode(category),
      );
      
      return response.statusCode == 200 || response.statusCode == 201;
    } catch (e) {
      throw Exception('Error al agregar categoría: $e');
    }
  }

  static Future<bool> editCategory(Map<String, dynamic> category) async {
    try {
      final uri = Uri.http(_baseUrl, '/ejemplos/category_edit_rest/');
      final response = await http.post(
        uri,
        headers: _headers,
        body: json.encode(category),
      );
      
      return response.statusCode == 200;
    } catch (e) {
      throw Exception('Error al editar categoría: $e');
    }
  }

  static Future<bool> deleteCategory(int categoryId) async {
    try {
      final uri = Uri.http(_baseUrl, '/ejemplos/category_del_rest/');
      final response = await http.post(
        uri,
        headers: _headers,
        body: json.encode({'category_id': categoryId}),
      );
      
      return response.statusCode == 200;
    } catch (e) {
      throw Exception('Error al eliminar categoría: $e');
    }
  }

  // ==================== PROVEEDORES ====================
  
  static Future<List<dynamic>> getProviders() async {
    try {
      final uri = Uri.http(_baseUrl, '/ejemplos/provider_list_rest/');
      final response = await http.get(uri, headers: _headers);
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        
        if (data is Map) {
          var list = data['Proveedores Listado'] ?? 
                     data['Listado'] ??
                     data['providers'] ?? 
                     data['data'] ?? [];
          
          if (list is List) {
            return list.map((provider) {
              if (provider is Map) {
                final normalized = Map<String, dynamic>.from(provider);
                if (normalized.containsKey('providerid') && !normalized.containsKey('provider_id')) {
                  normalized['provider_id'] = normalized['providerid'];
                }
                return normalized;
              }
              return provider;
            }).toList();
          }
          return [];
        }
        return data is List ? data : [];
      } else {
        throw Exception('Error al cargar proveedores: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error de conexión: $e');
    }
  }

  static Future<bool> addProvider(Map<String, dynamic> provider) async {
    try {
      final uri = Uri.http(_baseUrl, '/ejemplos/provider_add_rest/');
      final response = await http.post(
        uri,
        headers: _headers,
        body: json.encode(provider),
      );
      
      return response.statusCode == 200 || response.statusCode == 201;
    } catch (e) {
      throw Exception('Error al agregar proveedor: $e');
    }
  }

  static Future<bool> editProvider(Map<String, dynamic> provider) async {
    try {
      final uri = Uri.http(_baseUrl, '/ejemplos/provider_edit_rest/');
      
      final providerData = Map<String, dynamic>.from(provider);
      if (providerData.containsKey('provider_id')) {
        providerData['provider_id'] = providerData['provider_id'];
      }
      
      final response = await http.post(
        uri,
        headers: _headers,
        body: json.encode(providerData),
      );
      
      return response.statusCode == 200;
    } catch (e) {
      throw Exception('Error al editar proveedor: $e');
    }
  }

  static Future<bool> deleteProvider(int providerId) async {
    try {
      final uri = Uri.http(_baseUrl, '/ejemplos/provider_del_rest/');
      final response = await http.post(
        uri,
        headers: _headers,
        body: json.encode({'provider_id': providerId}),
      );
      
      return response.statusCode == 200;
    } catch (e) {
      throw Exception('Error al eliminar proveedor: $e');
    }
  }
}