import 'package:flutter_mvvm/data/network/network_api_service.dart';
import 'package:flutter_mvvm/model/model.dart';

// Repository untuk menangani logika bisnis terkait data ongkir
class InternationalRepository {
  final NetworkApiServices _apiServices = NetworkApiServices();

  Future<List<Country>> searchInternationalDestination(String query) async {
    final response = await _apiServices.getApiResponseWithQuery(
      'destination/international-destination',
      {'search': query},
    );

    final meta = response['meta'];
    if (meta == null || meta['status'] != 'success') {
      throw Exception("API Error: ${meta?['message'] ?? 'Unknown error'}");
    }

    final data = response['data'];
    if (data is! List) return [];

    return data.map((e) => Country.fromJson(e)).toList();
  }


  Future<List<CostInternational>> checkInternationalShipmentCost(
    String originCityId,
    String destinationCountryId,
    int weight,
    String courier,
  ) async {
    final response = await _apiServices.postApiResponse(
      'calculate/international-cost',
      {
        "origin": originCityId,
        "destination": destinationCountryId,
        "weight": weight.toString(),
        "courier": courier,
      },
    );

    final meta = response['meta'];
    if (meta == null || meta['status'] != 'success') {
      throw Exception("API Error: ${meta?['message'] ?? 'Unknown error'}");
    }

    final data = response['data'];
    if (data is! List) return [];

    return data.map((e) => CostInternational.fromJson(e)).toList();
  }



}
