import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_modular/flutter_modular.dart';

import '../../data/entities/field_param_entity.dart';
import '../cubit/dynamic_field_cubit.dart';

class DynamicFieldScreen extends StatefulWidget {
  const DynamicFieldScreen({super.key});

  @override
  State<DynamicFieldScreen> createState() => _DynamicFieldScreenState();
}

class _DynamicFieldScreenState extends State<DynamicFieldScreen> {
  late final DynamicFieldCubit cubit;
  final _formKey = GlobalKey<FormState>();
  final Map<String, TextEditingController> _controllers = {};
  bool _isFormValid = false;


  @override
  void initState() {
    super.initState();
    cubit = Modular.get<DynamicFieldCubit>();
    cubit.fetchDynamicFields();
  }

  @override
  void dispose() {
    for (var controller in _controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  void _setupListeners(List<FieldParamEntity> fields) {
    for (var field in fields) {
      _controllers[field.paramName] ??= TextEditingController();
      _controllers[field.paramName]!.addListener(_validateForm);
    }
  }

  void _validateForm() {
    final isValid = _formKey.currentState?.validate() ?? false;

    if (isValid != _isFormValid) {
      setState(() {
        _isFormValid = isValid;
      });
    }
  }


  TextInputType getKeyboardType(String dataType) {
    switch (dataType.toUpperCase()) {
      case 'NUMERIC':
        return TextInputType.number;
      case 'ALPHANUMERIC':
      default:
        return TextInputType.text;
    }
  }

  List<TextInputFormatter> getInputFormatters(String dataType) {
    switch (dataType.toUpperCase()) {
      case 'NUMERIC':
        return [FilteringTextInputFormatter.digitsOnly];
      default:
        return [];
    }
  }

  String formatLabel(String paramName, String optional) {
    return optional.toLowerCase() == 'true'
        ? '$paramName (Optional)'
        : '$paramName *';
  }

  Widget _buildField(FieldParamEntity field) {
    _controllers[field.paramName] ??= TextEditingController();

    final inputDecoration = InputDecoration(
      hintText: field.paramName,
      border: const OutlineInputBorder(),
    );

    if (field.values.isNotEmpty) {
      return DropdownButtonFormField<String>(
        decoration: inputDecoration,
        items: field.values.map((val) {
          return DropdownMenuItem(value: val, child: Text(val));
        }).toList(),
        onChanged: (val) {
          _controllers[field.paramName]!.text = val ?? '';
        },
      );
    }

    final regex = RegExp(field.regex);

    return TextFormField(
      controller: _controllers[field.paramName],
      decoration: inputDecoration,
      keyboardType: getKeyboardType(field.dataType),
      inputFormatters: getInputFormatters(field.dataType),
      validator: (value) {
        final isOptional = field.optional;
        final minLength = int.tryParse(field.minLength) ?? 0;
        final maxLength = int.tryParse(field.maxLength) ?? 10000;
        final minValue = int.tryParse(field.minValue) ?? -9999999;
        final maxValue = int.tryParse(field.maxValue) ?? 9999999;

        if (!isOptional && (value == null || value.isEmpty)) {
          return 'This field is required';
        }

        if (value != null && value.isNotEmpty) {
          if (value.length < minLength) {
            return 'Minimum length is $minLength';
          }

          if (value.length > maxLength) {
            return 'Maximum length is $maxLength';
          }

          if (field.dataType.toUpperCase() == 'NUMERIC') {
            final numericVal = int.tryParse(value);
            if (numericVal != null) {
              if (numericVal < minValue) {
                return 'Minimum value is $minValue';
              }
              if (numericVal > maxValue) {
                return 'Maximum value is $maxValue';
              }
            } else {
              return 'Invalid number';
            }
          }

          if (!regex.hasMatch(value)) {
            return 'Invalid format';
          }
        }

        return null;
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dynamic Form')),
      body: BlocBuilder<DynamicFieldCubit, DynamicFieldState>(
        bloc: cubit,
        builder: (context, state) {
          if (state is DynamicFieldLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is DynamicFieldLoaded) {
            final fields = state.response.data;

            if (_controllers.isEmpty) {
              _setupListeners(fields);
            }

            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: Form(
                key: _formKey,
                child: ListView(
                  children: [
                    ...fields
                        .where((f) => f.visibility)
                        .map((field) => Padding(
                      padding: const EdgeInsets.only(bottom: 16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          RichText(
                            text: TextSpan(
                              text: field.paramName,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                                fontSize: 16,
                              ),
                              children: !field.optional
                                  ? const [TextSpan(text: ' *', style: TextStyle(color: Colors.red))]
                                  : const [TextSpan(text: ' (Optional)', style: TextStyle(fontSize: 14))],
                            ),
                          ),

                          const SizedBox(height: 6),
                          _buildField(field),
                        ],
                      ),
                    )),
                    ElevatedButton(
                      onPressed: _isFormValid
                          ? () {
                        if (_formKey.currentState?.validate() ?? false) {
                          _controllers.forEach((key, controller) {
                            print('$key: ${controller.text}');
                          });
                        }
                      }
                          : null,
                      child: const Text('Submit'),
                    ),
                  ],
                ),
              ),
            );
          } else if (state is DynamicFieldError) {
            return Center(child: Text('Error: ${state.message}'));
          } else {
            return const Center(child: Text('Loading...'));
          }
        },
      ),
    );
  }
}
