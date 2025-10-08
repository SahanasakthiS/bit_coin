import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'dart:convert';

class Network {

  String? selectedCurrency;
  Future getData(String selectedCurrency) async {
  Uri uri = Uri.parse('https://api.coingecko.com/api/v3/simple/price?ids=bitcoin,ethereum,litecoin&vs_currencies=$selectedCurrency');
  Response response = await get(uri);
  Map<String, dynamic> data = jsonDecode(response.body);

  if (response.statusCode == 200) {
    return data;
  } else {
    print('error');
  }
}
}
