import 'package:flutter/material.dart';

void main() => runApp(const UnitApp());

class UnitApp extends StatelessWidget {
  const UnitApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.deepPurple,
        useMaterial3: true,
      ),
      home: const ConverterPage(),
    );
  }
}

class ConverterPage extends StatefulWidget {
  const ConverterPage({super.key});

  @override
  State<ConverterPage> createState() => _ConverterPageState();
}

class _ConverterPageState extends State<ConverterPage> {
  final input = TextEditingController(text: '1');
  int category = 0, from = 0, to = 1;

  final names = [
    'Length', 'Weight', 'Temperature',
    'Time', 'Area', 'Data'
  ];

  final units = [
    ['Meter', 'Kilometer', 'Centimeter', 'Mile', 'Foot', 'Inch'],
    ['Kilogram', 'Gram', 'Milligram', 'Pound', 'Ounce'],
    ['Celsius', 'Fahrenheit', 'Kelvin'],
    ['Second', 'Minute', 'Hour', 'Day'],
    ['Square Meter', 'Square Kilometer', 'Acre', 'Hectare'],
    ['Byte', 'KB', 'MB', 'GB', 'TB']
  ];

  final factors = [
    [1.0, 1000, 0.01, 1609.344, 0.3048, 0.0254],
    [1.0, 0.001, 0.000001, 0.453592, 0.0283495],
    [1.0, 1.0, 1.0],
    [1.0, 60, 3600, 86400],
    [1.0, 1000000, 4046.856, 10000],
    [1.0, 1024, 1048576, 1073741824, 1099511627776]
  ];

  double convert(double value) {
    if (category == 2) {
      double c = value;
      if (from == 1) c = (value - 32) * 5 / 9;
      if (from == 2) c = value - 273.15;

      if (to == 1) return c * 9 / 5 + 32;
      if (to == 2) return c + 273.15;
      return c;
    }

    return value * factors[category][from] /
        factors[category][to];
  }

  String formatResult(double value) {
    if (!value.isFinite) return 'Invalid';
    if (value == 0) return '0';

    return value.toStringAsPrecision(8)
        .replaceAll(RegExp(r'(\.\d*?)0+$'), r'$1')
        .replaceAll(RegExp(r'\.$'), '');
  }

  void swap() {
    setState(() {
      final temp = from;
      from = to;
      to = temp;
    });
  }

  void clear() {
    input.clear();
    setState(() {});
  }

  @override
  void dispose() {
    input.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final value = double.tryParse(input.text) ?? 0;
    final result = convert(value);

    return Scaffold(
      backgroundColor: const Color(0xfff5f3ff),
      appBar: AppBar(
        title: const Text('Unit Converter',
            style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Convert Anything',
                style: TextStyle(fontSize: 25,
                    fontWeight: FontWeight.bold)),
            const SizedBox(height: 5),
            const Text('Simple and fast unit conversion',
                style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 22),

            const Text('SELECT CATEGORY',
                style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),

            Wrap(
              spacing: 9,
              runSpacing: 9,
              children: List.generate(names.length, (i) {
                return ChoiceChip(
                  label: Text(names[i]),
                  selected: category == i,
                  onSelected: (_) {
                    setState(() {
                      category = i;
                      from = 0;
                      to = 1;
                    });
                  },
                );
              }),
            ),

            const SizedBox(height: 25),

            Card(
              elevation: 3,
              color: Colors.white,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20)),
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('FROM',
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.deepPurple)),
                    const SizedBox(height: 10),

                    DropdownButtonFormField<int>(
                      value: from,
                      decoration: const InputDecoration(
                          border: OutlineInputBorder()),
                      items: List.generate(
                        units[category].length, (i) =>
                        DropdownMenuItem(
                          value: i,
                          child: Text(units[category][i]),
                        ),
                      ),
                      onChanged: (v) =>
                          setState(() => from = v!),
                    ),

                    const SizedBox(height: 18),

                    TextField(
                      controller: input,
                      keyboardType:
                          const TextInputType.numberWithOptions(
                              decimal: true, signed: true),
                      decoration: InputDecoration(
                        labelText: 'Enter value',
                        prefixIcon: const Icon(Icons.edit),
                        border: const OutlineInputBorder(),
                        suffixIcon: IconButton(
                          icon: const Icon(Icons.clear),
                          onPressed: clear,
                        ),
                      ),
                      onChanged: (_) => setState(() {}),
                    ),

                    const SizedBox(height: 18),

                    Center(
                      child: IconButton.filled(
                        onPressed: swap,
                        icon: const Icon(Icons.swap_vert),
                        iconSize: 28,
                      ),
                    ),

                    const SizedBox(height: 12),

                    const Text('TO',
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.deepPurple)),
                    const SizedBox(height: 10),

                    DropdownButtonFormField<int>(
                      value: to,
                      decoration: const InputDecoration(
                          border: OutlineInputBorder()),
                      items: List.generate(
                        units[category].length, (i) =>
                        DropdownMenuItem(
                          value: i,
                          child: Text(units[category][i]),
                        ),
                      ),
                      onChanged: (v) =>
                          setState(() => to = v!),
                    ),

                    const SizedBox(height: 25),

                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.deepPurple,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        children: [
                          const Text('CONVERTED RESULT',
                              style: TextStyle(
                                  color: Colors.white70)),
                          const SizedBox(height: 12),
                          Text(
                            formatResult(result),
                            style: const TextStyle(
                              fontSize: 27,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 5),
                          Text(units[category][to],
                              style: const TextStyle(
                                  color: Colors.white70)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),
            Center(
              child: TextButton.icon(
                onPressed: clear,
                icon: const Icon(Icons.refresh),
                label: const Text('Reset Converter'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
