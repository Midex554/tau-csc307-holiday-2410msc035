import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/course.dart';
import '../theme/app_theme.dart';
import '../utils/cgpa_calculator.dart';
import '../widgets/labeled_dropdown.dart';

class CgpaScreen extends StatefulWidget {
  const CgpaScreen({super.key});

  @override
  State<CgpaScreen> createState() => _CgpaScreenState();
}

class _CgpaScreenState extends State<CgpaScreen>
    with AutomaticKeepAliveClientMixin {
  final _formKey = GlobalKey<FormState>();
  final _codeCtrl = TextEditingController();
  final _unitsCtrl = TextEditingController();
  final List<Course> _courses = [];
  String _grade = 'A';

  @override
  bool get wantKeepAlive => true;

  @override
  void dispose() {
    _codeCtrl.dispose();
    _unitsCtrl.dispose();
    super.dispose();
  }

  void _addCourse() {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _courses.add(Course(
        code: _codeCtrl.text.trim().toUpperCase(),
        units: int.parse(_unitsCtrl.text.trim()),
        grade: _grade,
      ));
      _codeCtrl.clear();
      _unitsCtrl.clear();
      _grade = 'A';
    });
    FocusScope.of(context).unfocus();
  }

  void _removeCourse(int index) {
    setState(() => _courses.removeAt(index));
  }

  String? _validateCode(String? v) {
    if (v == null || v.trim().isEmpty) return 'Enter course code';
    return null;
  }

  String? _validateUnits(String? v) {
    if (v == null || v.trim().isEmpty) return 'Enter units';
    final n = int.tryParse(v.trim());
    if (n == null) return 'Whole number only';
    if (n < 1 || n > 6) return 'Units must be 1 to 6';
    return null;
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    final cgpa = CgpaCalculator.cgpa(_courses);
    final totalUnits = CgpaCalculator.totalUnits(_courses);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _summaryCard(cgpa, totalUnits),
              const SizedBox(height: 16),
              _formCard(),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Courses (${_courses.length})',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  if (_courses.isNotEmpty)
                    TextButton.icon(
                      onPressed: () => setState(_courses.clear),
                      icon: const Icon(Icons.delete_sweep),
                      label: const Text('Clear all'),
                    ),
                ],
              ),
              const SizedBox(height: 8),
              if (_courses.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 24),
                  child: Center(child: Text('No courses added yet')),
                )
              else
                ...List.generate(_courses.length, (i) {
                  final c = _courses[i];
                  return Card(
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: AppTheme.blue,
                        child: Text(
                          c.grade,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      title: Text(c.code),
                      subtitle: Text(
                        '${c.units} unit${c.units == 1 ? '' : 's'} • '
                            '${c.units * c.gradePoint} points',
                      ),
                      trailing: IconButton(
                        tooltip: 'Remove course',
                        icon: const Icon(Icons.delete_outline),
                        onPressed: () => _removeCourse(i),
                      ),
                    ),
                  );
                }),
            ],
          ),
        ),
      ),
    );
  }

  Widget _summaryCard(double cgpa, int totalUnits) {
    return Container(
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
        children: [
          const Text('Your CGPA', style: TextStyle(color: Colors.white70)),
          const SizedBox(height: 4),
          Text(
            _courses.isEmpty ? '0.00' : cgpa.toStringAsFixed(2),
            style: const TextStyle(
              fontSize: 48,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          Text(
            _courses.isEmpty
                ? 'Add a course to begin'
                : CgpaCalculator.classification(cgpa),
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Total units: $totalUnits',
            style: const TextStyle(color: Colors.white70),
          ),
        ],
      ),
    );
  }

  Widget _formCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 3,
                    child: TextFormField(
                      controller: _codeCtrl,
                      textCapitalization: TextCapitalization.characters,
                      validator: _validateCode,
                      decoration: InputDecoration(
                        labelText: 'Course code',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 2,
                    child: TextFormField(
                      controller: _unitsCtrl,
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      validator: _validateUnits,
                      decoration: InputDecoration(
                        labelText: 'Units',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: LabeledDropdown(
                      label: 'Grade',
                      value: _grade,
                      items: Course.gradePoints.keys.toList(),
                      onChanged: (v) => setState(() => _grade = v),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: SizedBox(
                      height: 52,
                      child: FilledButton.icon(
                        onPressed: _addCourse,
                        icon: const Icon(Icons.add),
                        label: const Text('Add'),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}