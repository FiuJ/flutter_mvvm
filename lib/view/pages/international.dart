part of 'pages.dart';

class International extends StatefulWidget {
  const International({super.key});

  @override
  State<International> createState() => _InternationalState();
}

class _InternationalState extends State<International> {
  // Don't use late here - initialize in build method instead
  HomeViewModel? _homeViewModel;
  InternationalViewModel? _internationalViewModel;

  // Controller
  final weightController = TextEditingController();

  // Data Pilihan
  // Kurir RajaOngkir International hanya mendukung POS
  final List<String> courierOptions = ["pos"];
  String selectedCourier = "pos";

  // Origin (Domestic)
  int? selectedProvinceOriginId;
  int? selectedCityOriginId;

  // Destination (International)
  Country? selectedCountryDestination;
  String selectedCountryDestinationName = 'Pilih Negara Tujuan';

  @override
  void initState() {
    super.initState();
    // Don't initialize ViewModels here - do it in build method
  }

  @override
  void dispose() {
    weightController.dispose();
    super.dispose();
  }

  // Fungsi untuk menampilkan Dialog/Modal Pencarian Negara
  // void _showCountrySearchDialog(BuildContext context) {
  //   final searchController = TextEditingController();
  //   showDialog(
  //     context: context,
  //     builder: (BuildContext context) {
  //       // Kontroller untuk input pencarian di dalam dialog
  //       // final searchController = TextEditingController();

  //       return AlertDialog(
  //         title: const Text('Cari Negara Tujuan'),
  //         contentPadding:
  //             const EdgeInsets.only(top: 16, left: 24, right: 24, bottom: 8),
  //         content: Consumer<InternationalViewModel>(
  //           builder: (context, vm, _) {
  //             return Column(
  //               mainAxisSize: MainAxisSize.min,
  //               children: [
  //                 TextField(
  //                   controller: searchController,
  //                   decoration: InputDecoration(
  //                     hintText: 'Cari negara (min 3 karakter)',
  //                     suffixIcon: IconButton(
  //                       icon: const Icon(Icons.search),
  //                       onPressed: () {
  //                         vm.searchInternationalDestination(
  //                             searchController.text);
  //                       },
  //                     ),
  //                   ),
  //                   onChanged: (text) {
  //                     // Trigger pencarian saat teks berubah (dengan debounce jika di production)
  //                     if (text.length >= 3) {
  //                       vm.searchInternationalDestination(text);
  //                     } else {
  //                       // Reset tampilan jika kurang dari 3 karakter
  //                       vm.setCountryDestinationList(
  //                           ApiResponse.notStarted());
  //                     }
  //                   },
  //                 ),
  //                 const SizedBox(height: 16),

  //                 // Tampilkan hasil pencarian
  //                 SizedBox(
  //                   height: 200, // Ketinggian tetap untuk list hasil
  //                   child: Builder(
  //                     builder: (innerContext) {
  //                       switch (vm.countryDestinationList.status) {
  //                         case Status.loading:
  //                           return const Center(
  //                               child: CircularProgressIndicator());
  //                         case Status.error:
  //                           return Center(
  //                               child: Text(
  //                                   vm.countryDestinationList.message ??
  //                                       'Error',
  //                                   style:
  //                                       const TextStyle(color: Colors.red)));
  //                         case Status.completed:
  //                           final countries =
  //                               vm.countryDestinationList.data ?? [];
  //                           if (countries.isEmpty) {
  //                             return const Center(
  //                                 child: Text('Tidak ada negara ditemukan.'));
  //                           }
  //                           return ListView.builder(
  //                             shrinkWrap: true,
  //                             itemCount: countries.length,
  //                             itemBuilder: (context, index) {
  //                               final country = countries[index];
  //                               final isSelected = country.countryId ==
  //                                   selectedCountryDestination?.countryId;

  //                               return ListTile(
  //                                 title: Text(
  //                                     country.countryName ?? 'Unknown Country'),
  //                                 trailing: isSelected
  //                                     ? const Icon(Icons.check,
  //                                         color: Colors.blue)
  //                                     : null,
  //                                 onTap: () {
  //                                   setState(() {
  //                                     print('=== DEBUG: Country selected ===');
  // print('Country ID: ${country.countryId}');
  // print('Country Name: ${country.countryName}');
  //                                     selectedCountryDestination = country;
  //                                     selectedCountryDestinationName =
  //                                         country.countryName ??
  //                                             'Unknown Country';
  //                                   });
  //                                   print('=== DEBUG: After selection ===');
  // print('selectedCountryDestination: $selectedCountryDestination');
  // print('selectedCountryDestinationName: $selectedCountryDestinationName');
  //                                   Navigator.of(innerContext).pop();
  //                                 },
  //                               );
  //                             },
  //                           );
  //                         case Status.notStarted:
  //                         default:
  //                           return const Center(
  //                               child: Text('Ketik nama negara untuk mencari.'));
  //                       }
  //                     },
  //                   ),
  //                 ),
  //               ],
  //             );
  //           },
  //         ),
  //         actions: [
  //           TextButton(
  //             onPressed: () => Navigator.of(context).pop(),
  //             child: const Text('Tutup'),
  //           ),
  //         ],
  //       );
  //     },
  //   );
  // }
  void _showCountrySearchDialog(BuildContext context) {
    // 1. Initialize controller OUTSIDE the builder to prevent keyboard closing
    final searchController = TextEditingController();

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Cari Negara Tujuan'),
          contentPadding: const EdgeInsets.only(top: 16, left: 24, right: 24, bottom: 8),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // --- 1. SEARCH INPUT (Static) ---
              TextField(
                controller: searchController,
                autofocus: true,
                decoration: InputDecoration(
                  hintText: 'Cari negara (min 3 karakter)',
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.clear),
                    onPressed: () => searchController.clear(),
                  ),
                ),
                onChanged: (text) {
                  final vm = Provider.of<InternationalViewModel>(context, listen: false);
                  if (text.length >= 3) {
                    vm.searchInternationalDestination(text);
                  }
                },
              ),
              const SizedBox(height: 16),

              // --- 2. SEARCH RESULTS LIST (Dynamic) ---
              SizedBox(
                height: 300, // Give it a fixed height
                width: double.maxFinite,
                child: Consumer<InternationalViewModel>(
                  builder: (context, vm, _) {
                    switch (vm.countryDestinationList.status) {
                      case Status.loading:
                        return const Center(child: CircularProgressIndicator());
                      case Status.error:
                        return Center(child: Text(vm.countryDestinationList.message ?? 'Error'));
                      case Status.completed:
                        final countries = vm.countryDestinationList.data ?? [];
                        
                        if (countries.isEmpty) {
                          return const Center(child: Text('Negara tidak ditemukan.'));
                        }

                        return ListView.separated(
                          separatorBuilder: (context, index) => const Divider(),
                          itemCount: countries.length,
                          itemBuilder: (context, index) {
                            final country = countries[index];
                            
                            // Check if this row is the currently selected one
                            final isSelected = country.countryId == selectedCountryDestination?.countryId;

                            return ListTile(
                              title: Text(country.countryName ?? '-'),
                              trailing: isSelected ? const Icon(Icons.check_circle, color: Colors.blue) : null,
                              
                              // --- HERE IS THE CLICK LOGIC ---
                              onTap: () {
                                // 1. Update the Main UI State
                                setState(() {
                                  selectedCountryDestination = country;
                                  selectedCountryDestinationName = country.countryName ?? '-';
                                });

                                // 2. (Optional) Reset search for next time
                                // vm.setCountryDestinationList(ApiResponse.notStarted());

                                // 3. Close the Dialog
                                Navigator.of(context).pop();
                              },
                            );
                          },
                        );
                      default:
                        return const Center(child: Text('Ketik nama negara...'));
                    }
                  },
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Batal'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    // Initialize ViewModels in build method
    _homeViewModel ??= Provider.of<HomeViewModel>(context, listen: false);
    _internationalViewModel ??=
        Provider.of<InternationalViewModel>(context, listen: false);

    // Load provinces if needed
    if (_homeViewModel!.provinceList.status == Status.notStarted) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _homeViewModel!.getProvinceList();
      });
    }

    // Ambil list kota asal dari InternationalViewModel
    // final cityOriginListData =
    //     _internationalViewModel!.cityOriginList.data ?? [];
    // final cityOriginListStatus = _internationalViewModel!.cityOriginList.status;

    return Stack(
      children: [
        SingleChildScrollView(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Card(
                color: Colors.white,
                elevation: 2,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      // Kurir dan Berat
                      Row(
                        children: [
                          Expanded(
                            child: DropdownButton<String>(
                              isExpanded: true,
                              value: selectedCourier,
                              items: courierOptions
                                  .map((c) => DropdownMenuItem(
                                      value: c,
                                      child: Text(c.toUpperCase())))
                                  .toList(),
                              onChanged: (v) =>
                                  setState(() => selectedCourier = v ?? "pos"),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: TextField(
                              controller: weightController,
                              keyboardType: TextInputType.number,
                              decoration: const InputDecoration(
                                  labelText: 'Berat (gr)'),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),

                      // --- Section Origin (Asal pengiriman - DOMESTIK) ---
                      const Align(
                        alignment: Alignment.centerLeft,
                        child: Text("Origin (Indonesia)",
                            style: TextStyle(fontWeight: FontWeight.bold)),
                      ),
                      Row(
                        children: [
                          // Dropdown provinsi asal (dari HomeViewModel)
                          Expanded(
                            child: Consumer<HomeViewModel>(
                              builder: (context, vm, _) {
                                if (vm.provinceList.status == Status.loading) {
                                  return const SizedBox(
                                      height: 40,
                                      child: Center(
                                          child: CircularProgressIndicator()));
                                }
                                if (vm.provinceList.status == Status.error) {
                                  return Text(
                                      vm.provinceList.message ?? 'Error',
                                      style:
                                          const TextStyle(color: Colors.red));
                                }

                                final provinces = vm.provinceList.data ?? [];
                                return DropdownButton<int>(
                                  isExpanded: true,
                                  value: selectedProvinceOriginId,
                                  hint: const Text('Pilih provinsi'),
                                  items: provinces
                                      .map((p) => DropdownMenuItem<int>(
                                          value: p.id,
                                          child: Text(p.name ?? '')))
                                      .toList(),
                                  onChanged: (newId) {
                                    setState(() {
                                      selectedProvinceOriginId = newId;
                                      selectedCityOriginId = null;
                                    });
                                    if (newId != null) {
                                      _internationalViewModel!
                                          .getCityOriginList(newId);
                                    }
                                  },
                                );
                              },
                            ),
                          ),
                          const SizedBox(width: 16),
                          // Dropdown kota asal (dari InternationalViewModel)
                          Expanded(
  child: Consumer<InternationalViewModel>(
    builder: (context, vm, _) {
      // USE 'vm' HERE directly instead of the local variable
      
      if (selectedProvinceOriginId == null) {
        return const Text('Pilih provinsi dulu',
            style: TextStyle(fontSize: 12, color: Colors.grey));
      }

      // Check vm.cityOriginList.status directly
      if (vm.cityOriginList.status == Status.loading) {
        return const SizedBox(
            height: 40,
            child: Center(child: CircularProgressIndicator()));
      }
      
      if (vm.cityOriginList.status == Status.error) {
        return Text(
            vm.cityOriginList.message ?? 'Error',
            style: const TextStyle(color: Colors.red));
      }

      if (vm.cityOriginList.status == Status.completed) {
        // Get data from vm directly
        final cities = vm.cityOriginList.data ?? [];
        
        if (cities.isEmpty) {
          return const Text('Tidak ada kota');
        }

        final validIds = cities.map((c) => c.id).toSet();
        final validValue = validIds.contains(selectedCityOriginId)
            ? selectedCityOriginId
            : null;

        return DropdownButton<int>(
          isExpanded: true,
          value: validValue,
          hint: const Text('Pilih kota'),
          items: cities
              .map((c) => DropdownMenuItem<int>(
                  value: c.id,
                  child: Text(c.name ?? '')))
              .toList(),
          onChanged: (newId) {
            setState(() {
              selectedCityOriginId = newId;
            });
          },
        );
      }
      return const SizedBox.shrink();
    },
  ),
),
                        ],
                      ),

                      const SizedBox(height: 24),

                      // --- Section Destination (Tujuan pengiriman - INTERNASIONAL) ---
                      const Align(
                        alignment: Alignment.centerLeft,
                        child: Text("Destination (International)",
                            style: TextStyle(fontWeight: FontWeight.bold)),
                      ),
                      // Text Field/InkWell yang akan memicu dialog pencarian
                      InkWell(
                        onTap: () => _showCountrySearchDialog(context),
                        child: InputDecorator(
                          decoration: InputDecoration(
                            hintText: 'Cari negara (min 3 karakter)',
                            labelText: selectedCountryDestination == null
                                ? null
                                : 'Negara Tujuan',
                            border: const OutlineInputBorder(),
                            suffixIcon: const Icon(Icons.arrow_drop_down),
                          ),
                          child: Text(
                            selectedCountryDestinationName,
                            style: TextStyle(
                              color: selectedCountryDestination == null
                                  ? Colors.grey
                                  : Colors.black,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 24),

                      // Tombol Hitung Ongkir Internasional
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            
                            if (selectedCityOriginId != null &&
                                selectedCountryDestination != null &&
                                weightController.text.isNotEmpty &&
                                selectedCourier.isNotEmpty) {
                              final weight =
                                  int.tryParse(weightController.text) ?? 0;

                              if (weight <= 0) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                      content: Text('Berat harus lebih dari 0'),
                                      backgroundColor: Colors.redAccent),
                                );
                                return;
                              }

                              // Panggil API untuk cek ongkir Internasional
                              _internationalViewModel!
                                  .checkInternationalShipmentCost(
                                selectedCityOriginId!
                                    .toString(), // ID Kota Origin
                                selectedCountryDestination!
                                    .countryId!, // ID Negara Tujuan (String)
                                weight,
                                selectedCourier,
                              );
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                    content: Text('Lengkapi semua field!'),
                                    backgroundColor: Colors.redAccent),
                              );
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue,
                            padding: const EdgeInsets.all(16),
                          ),
                          child: const Text("Hitung Ongkir Internasional",
                              style: TextStyle(color: Colors.white)),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Card untuk menampilkan hasil ongkir
              Card(
                color: Colors.blue[50],
                elevation: 2,
                child: Consumer<InternationalViewModel>(
                  builder: (context, vm, _) {
                    switch (vm.costList.status) {
                      case Status.loading:
                        return const Padding(
                          padding: EdgeInsets.all(16.0),
                          child:
                              Center(child: CircularProgressIndicator(color: Colors.black)),
                        );
                      case Status.error:
                        return Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Center(
                            child: Text(vm.costList.message ?? 'Error',
                                style: const TextStyle(color: Colors.red)),
                          ),
                        );
                      case Status.completed:
                        if (vm.costList.data == null ||
                            vm.costList.data!.isEmpty) {
                          return const Padding(
                            padding: EdgeInsets.all(16.0),
                            child: Center(child: Text("Tidak ada data ongkir.")),
                          );
                        }

                        // Tampilkan list ongkir
                        return ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: vm.costList.data?.length ?? 0,
                          itemBuilder: (context, index) {
                            final costItem = vm.costList.data!.elementAt(index);
                            return CardInternational(costItem);
                          },
                        );
                      default:
                        return const Padding(
                          padding: EdgeInsets.all(16.0),
                          child: Center(
                            child: Text(
                              "Pilih origin & destination, lalu klik hitung.",
                              style: TextStyle(color: Colors.black),
                            ),
                          ),
                        );
                    }
                  },
                ),
              ),
            ],
          ),
        ),

        // Overlay loading global
        Consumer<InternationalViewModel>(
          builder: (context, vm, _) {
            if (vm.isLoading) {
              return Container(
                color: Colors.black.withOpacity(0.5),
                child: const Center(
                  child: CircularProgressIndicator(color: Colors.white),
                ),
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ],
    );
  }
}