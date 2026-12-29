import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../utils/converter.dart';
import '../widgets/labeled_dropdown.dart';

class UnitConverterScreen extends StatefulWidget {
  const UnitConverterScreen({super.key});

  @override
  State<UnitConverterScreen> createState() => _UnitConverterScreenState();
}

class _UnitConverterScreenState extends State<UnitConverterScreen>
    with AutomaticKeepAliveClientMixin {
  static const Map<String, IconData> _icons = {
    'Length': Icons.straighten,
    'Weight': Icons.monitor_weight,
    'Temperature': Icons.thermostat,
  };

  final TextEditingController _controller = TextEditingController();
  String _category = Converter.categories.first;
  late String _from;
  late String _to;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    _resetUnits();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _resetUnits() {
    final units = Converter.unitsFor(_category);
    _from = units[0];
    _to = units[1];
  }

  void _swap() {
    setState(() {
      final temp = _from;
      _from = _to;
      _to = temp;
    });
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    final text = _controller.text.trim();
    final value = double.tryParse(text);
    final invalid = text.isNotEmpty && value == null;
    final units = Converter.unitsFor(_category);
    final result = value == null
        ? null
        : Converter.format(Converter.convert(
      category: _category,
      from: _from,
      to: _to,
      value: value,
    ));

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Category',
                  style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: Converter.categories.map((c) {
                  return ChoiceChip(
                    avatar: Icon(_icons[c], size: 18),
                    label: Text(c),
                    selected: c == _category,
                    onSelected: (_) {
                      setState(() {
                        _category = c;
                        _resetUnits();
                      });
                    },
                  );
                }).toList(),
              ),
              const SizedBox(height: 20),
              TextField(
                controller: _controller,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                  signed: true,
                ),
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  labelText: 'Enter value',
                  prefixIcon: const Icon(Icons.edit),
                  errorText: invalid ? 'Enter a valid number' : null,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: LabeledDropdown(
                      label: 'From',
                      value: _from,
                      items: units,
                      onChanged: (v) => setState(() => _from = v),
                    ),
                  ),
                  IconButton(
                    tooltip: 'Swap units',
                    onPressed: _swap,
                    icon: const Icon(Icons.swap_horiz),
                  ),
                  Expanded(
                    child: LabeledDropdown(
                      label: 'To',
                      value: _to,
                      items: units,
                      onChanged: (v) => setState(() => _to = v),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  gradient: AppTheme.headerGradient,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x661E6FFF),
                      blurRadius: 24,
                      offset: Offset(0, 10),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Result',
                        style: TextStyle(color: Colors.white70)),
                    const SizedBox(height: 8),
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        result == null ? '—' : '$result $_to',
                        style: const TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    if (value != null) ...[
                      const SizedBox(height: 8),
                      Text(
                        'from ${Converter.format(value)} $_from',
                        style: const TextStyle(color: Colors.white70),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}