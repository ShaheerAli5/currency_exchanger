import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../controllers/converter_controller.dart';

class ConverterPage extends StatefulWidget {
  const ConverterPage({super.key});

  @override
  State<ConverterPage> createState() => _ConverterPageState();
}

class _ConverterPageState extends State<ConverterPage> {
  final _amountCtrl = TextEditingController(text: '1');

  static const List<String> popular = [
    'USD', 'PKR', 'EUR', 'GBP', 'INR', 'AED', 'SAR', 'CNY', 'JPY', 'CAD', 'AUD'
  ];

  @override
  void dispose() {
    _amountCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ConverterController>();
    final allCurrencies = {...popular, ...vm.rates.keys}.toList()..sort();
    final number = NumberFormat.currency(decimalDigits: 2, symbol: '');

    return Scaffold(
      appBar: AppBar(
        title: const Text('Currency Exchanger'),
        actions: [
          IconButton(
            tooltip: 'Refresh rates',
            onPressed: () => vm.loadRates(base: vm.fromCurrency),
            icon: const Icon(Icons.refresh),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            TextField(
              controller: _amountCtrl,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Amount',
                hintText: 'Enter amount to convert',
                border: OutlineInputBorder(),
              ),
              onChanged: vm.setAmount,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: vm.fromCurrency,
                    items: allCurrencies
                        .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                        .toList(),
                    onChanged: (v) {
                      if (v != null) vm.setFrom(v);
                    },
                    decoration: const InputDecoration(
                      labelText: 'From',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                IconButton(
                  tooltip: 'Swap',
                  onPressed: vm.swap,
                  icon: const Icon(Icons.swap_horiz),
                ),
                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: vm.toCurrency,
                    items: allCurrencies
                        .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                        .toList(),
                    onChanged: (v) {
                      if (v != null) vm.setTo(v);
                    },
                    decoration: const InputDecoration(
                      labelText: 'To',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: vm.loading ? null : vm.convert,
              icon: const Icon(Icons.calculate),
              label: const Text('Convert'),
            ),
            const SizedBox(height: 16),
            if (vm.loading) const LinearProgressIndicator(),
            if (vm.error != null)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  vm.error!,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              ),
            if (vm.result != null)
              Card(
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${_amountCtrl.text} ${vm.fromCurrency} =',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '${number.format(vm.result)} ${vm.toCurrency}',
                        style: Theme.of(context)
                            .textTheme
                            .headlineSmall
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      if (vm.rates.isNotEmpty) ...[
                        const SizedBox(height: 8),
                        Text(
                          '1 ${vm.fromCurrency} = '
                              '${vm.rates[vm.toCurrency]?.toStringAsFixed(4) ?? '—'} '
                              '${vm.toCurrency}',
                        ),
                      ],
                      if (vm.lastUpdated != null) ...[
                        const SizedBox(height: 8),
                        Text('Last updated: ${vm.lastUpdated}'),
                      ],
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
