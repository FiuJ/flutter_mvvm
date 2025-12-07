part of 'widgets.dart';

class CardInternational extends StatefulWidget {
  final CostInternational cost;
  const CardInternational(this.cost, {super.key});

  @override
  State<CardInternational> createState() => _CardInternationalState();
}

class _CardInternationalState extends State<CardInternational> {
  // Memformat angka menjadi mata uang Rupiah
  String rupiahMoneyFormatter(int? value) {
    if (value == null) return "Rp0,00";
    final formatter = NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp',
      decimalDigits: 2,
    );
    return formatter.format(value);
  }

  // Memformat satuan "day" menjadi "hari" pada estimasi pengiriman
  String formatEtd(String? etd) {
    if (etd == null || etd.isEmpty) return '-';
    return etd.replaceAll('day', 'hari').replaceAll('days', 'hari');
  }
  @override
  Widget build(BuildContext context) {
    final cost = widget.cost;

    return Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: Colors.blue[800]!),
        ),
        margin: const EdgeInsetsDirectional.symmetric(
          vertical: 8,
          horizontal: 16,
        ),
        color: Colors.white,
        child: ListTile(
          title: Text(
            style: TextStyle(
              color: Colors.blue[800],
              fontWeight: FontWeight.w700,
            ),
            "${cost.name}: ${cost.service}",
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                style: const TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.w500,
                ),
                "Biaya: ${rupiahMoneyFormatter(cost.cost)}",
              ),
              const SizedBox(height: 4),
              Text(
                style: TextStyle(color: Colors.green[800]),
                "Estimasi sampai: ${formatEtd(cost.etd)}",
              ),
            ],
          ),
          leading: CircleAvatar(
            backgroundColor: Colors.blue[50],
            child: Icon(Icons.local_shipping, color: Colors.blue[800]),
          ),
        ),
      );
  }
}