import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../widget/check_widget.dart';
import 'detail_screen.dart';

class FormularioScreen extends StatefulWidget {
  const FormularioScreen({super.key});

  @override
  State<FormularioScreen> createState() => _FormularioScreenState();
}

class _FormularioScreenState extends State<FormularioScreen> {
  final _formKey = GlobalKey<FormState>();
  final _jobTitleController = TextEditingController();
  RangeValues _rangeValues = const RangeValues(20, 30);
  bool _isRemote = false;
  final Set<String> _tecnologiasSeleccionadas = {};

  void _onTechChanged(String tech, bool isSelected) {
    setState(() {
      if (isSelected) {
        _tecnologiasSeleccionadas.add(tech);
      } else {
        _tecnologiasSeleccionadas.remove(tech);
      }
    });
  }

  void _verDetalles() {
    if (_formKey.currentState!.validate()) {
      final opportunity = JobOpportunity(
        jobTitle: _jobTitleController.text.trim(),
        isRemote: _isRemote,
        technologies: _tecnologiasSeleccionadas.toList(),
        minSalary: _rangeValues.start,
        maxSalary: _rangeValues.end,
      );

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => DetailScreen(opportunity: opportunity),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Sharing opportunities',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.teal.shade600,
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back, color: Colors.white),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _jobTitleController,
                decoration: const InputDecoration(
                  labelText: 'Job Title',
                  hintText: 'Job Title',
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Por favor ingrese el título del trabajo';
                  }
                  return null;
                },
              ),
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: SwitchListTile(
                  title: const Text('Remote', style: TextStyle(fontSize: 16)),
                  value: _isRemote,
                  activeThumbColor: Colors.blue.shade500,
                  onChanged: (bool newValue) {
                    setState(() {
                      _isRemote = newValue;
                    });
                  },
                ),
              ),
              const Divider(),
              const Padding(
                padding: EdgeInsets.all(15.0),
                child: Text(
                  "Coding experience in",
                  style: TextStyle(fontSize: 16),
                ),
              ),
              Column(
                children: [
                  CheckWidget(
                    texto: "Flutter",
                    onChanged: (isSelected) => _onTechChanged("Flutter", isSelected),
                  ),
                  CheckWidget(
                    texto: "Android",
                    onChanged: (isSelected) => _onTechChanged("Android", isSelected),
                  ),
                  CheckWidget(
                    texto: "iOS",
                    onChanged: (isSelected) => _onTechChanged("iOS", isSelected),
                  ),
                ],
              ),
              const Padding(
                padding: EdgeInsets.all(15.0),
                child: Text("Salary", style: TextStyle(fontSize: 16)),
              ),
              Column(
                children: [
                  RangeSlider(
                    values: _rangeValues,
                    min: 0,
                    max: 100,
                    divisions: 10,
                    labels: RangeLabels(
                      '${_rangeValues.start.round()}k',
                      '${_rangeValues.end.round()}k',
                    ),
                    activeColor: Colors.blue,
                    onChanged: (RangeValues newValues) {
                      setState(() {
                        _rangeValues = newValues;
                      });
                    },
                  ),
                ],
              ),
              const SizedBox(height: 15),
              ElevatedButton(
                onPressed: _verDetalles,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal.shade600,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                child: const Text('Ver Detalles'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
