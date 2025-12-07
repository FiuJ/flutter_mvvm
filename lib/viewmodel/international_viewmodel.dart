import 'package:flutter/foundation.dart';
import 'package:flutter_mvvm/data/response/api_response.dart';
import 'package:flutter_mvvm/data/response/status.dart';
import 'package:flutter_mvvm/model/model.dart';
import 'package:flutter_mvvm/repository/home_repository.dart';
import 'package:flutter_mvvm/repository/international_repository.dart';



class InternationalViewModel with ChangeNotifier {
  final _internationalRepo = InternationalRepository();
  final _homeRepo = HomeRepository(); 

  ApiResponse<List<City>> cityOriginList = ApiResponse.notStarted();
  ApiResponse<List<Country>> countryDestinationList = ApiResponse.notStarted();
  ApiResponse<List<CostInternational>> costList = ApiResponse.notStarted();

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  void setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void setCityOriginList(ApiResponse<List<City>> response) {
    cityOriginList = response;
    notifyListeners();
  }

  void setCountryDestinationList(ApiResponse<List<Country>> response) {
    countryDestinationList = response;
    notifyListeners();
  }

  void setCostList(ApiResponse<List<CostInternational>> response) {
    costList = response;
    notifyListeners();
  }

  Future<void> getCityOriginList(int provId) async {
    if (cityOriginList.status == Status.loading) return;
    setCityOriginList(ApiResponse.loading());

    try {
      final cityList = await _homeRepo.fetchCityList(provId);
      setCityOriginList(ApiResponse.completed(cityList));
    } catch (e) {
      setCityOriginList(ApiResponse.error(e.toString()));
    }
  }

  Future<void> searchInternationalDestination(String query) async {
    if (query.length < 3) {
      setCountryDestinationList(ApiResponse.notStarted());
      return;
    }

    setCountryDestinationList(ApiResponse.loading());

    try {
      final result = await _internationalRepo.searchInternationalDestination(query);
      setCountryDestinationList(ApiResponse.completed(result));
    } catch (e) {
      setCountryDestinationList(ApiResponse.error(e.toString()));
    }
  }

  Future<void> checkInternationalShipmentCost(
    String origin,
    String destination,
    int weight,
    String courier,
  ) async {
    setCostList(ApiResponse.loading());
    setLoading(true);

    try {
      final result = await _internationalRepo.checkInternationalShipmentCost(
        origin,
        destination,
        weight,
        courier,
      );

      setCostList(ApiResponse.completed(result));
    } catch (e) {
      setCostList(ApiResponse.error(e.toString()));
    } finally {
      setLoading(false);
    }
  }
}










// class InternationalViewModel with ChangeNotifier {
//   final _internationalRepo = InternationalRepository();
//   final NetworkApiServices _apiServices = NetworkApiServices();
//   final _homeRepo = HomeRepository(); 

//   // --- Status Data ---
  
//   // Status API untuk Daftar Kota Asal (Indonesia) - Origin
//   ApiResponse<List<City>> cityOriginList = ApiResponse.notStarted();

//   // Status API untuk Hasil Pencarian Negara Tujuan - Destination
//   ApiResponse<List<Country>> countryDestinationList = ApiResponse.notStarted();

//   // Status API untuk Biaya Pengiriman
//   ApiResponse<List<CostInternational>> costList = ApiResponse.notStarted();

//   // Status Loading Global untuk overlay
//   bool _isLoading = false;
//   bool get isLoading => _isLoading;

//   void setLoading(bool value) {
//     _isLoading = value;
//     notifyListeners();
//   }
  
//   // --- Method untuk City Origin (Domestic) ---
  
//   void setCityOriginList(ApiResponse<List<City>> response) {
//     cityOriginList = response;
//     notifyListeners();
//   }

//   // Ambil daftar kota asal di Indonesia
//   Future<void> getCityOriginList(int provId) async {
//     // Hindari request berulang jika sudah loading/completed
//     if (cityOriginList.status == Status.loading) return;

//     setCityOriginList(ApiResponse.loading());
//     try {
//       // Menggunakan HomeRepository untuk mendapatkan daftar kota domestik
//       final cityList = await _homeRepo.fetchCityList(provId);
//       setCityOriginList(ApiResponse.completed(cityList));
//     } catch (e) {
//       setCityOriginList(ApiResponse.error(e.toString()));
//       if (kDebugMode) print(e);
//     }
//   }


//   // --- Method untuk Country Destination (International) ---
  
//   void setCountryDestinationList(ApiResponse<List<Country>> response) {
//     countryDestinationList = response;
//     notifyListeners();
//   }

//   // Cari destinasi negara internasional
//   Future<void> searchInternationalDestination(String query) async {
//     // Minimal 3 karakter untuk memicu pencarian
//     if (query.length < 3) {
//         setCountryDestinationList(ApiResponse.notStarted());
//         return;
//     }
    
//     // Set status loading, tapi jangan gunakan loading global
//     setCountryDestinationList(ApiResponse.loading()); 
//     try {
//       final countryList = await _internationalRepo.searchInternationalDestination(query);
//       setCountryDestinationList(ApiResponse.completed(countryList));
//     } catch (e) {
//       setCountryDestinationList(ApiResponse.error(e.toString()));
//       if (kDebugMode) print(e);
//     }
//   }

//   Future<void> checkInternationalShipmentCost(
//   String originCityId,
//   String destinationCountryId,
//   int weight,
//   String courier,
//   ) async {
//     setCostList(ApiResponse.loading());
//     setLoading(true);

//     try {
//       final list = await _internationalRepo.checkInternationalShipmentCost(
//         originCityId,
//         destinationCountryId,
//         weight,
//         courier,
//       );

//       setCostList(ApiResponse.completed(list));
//     } catch (e) {
//       setCostList(ApiResponse.error(e.toString()));
//     } finally {
//       setLoading(false);
//     }
//   }

//   void setCostList(ApiResponse<List<CostInternational>> response) {
//     costList = response;
//     notifyListeners();
//   }


// }