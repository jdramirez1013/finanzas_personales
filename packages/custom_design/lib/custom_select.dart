import 'package:flutter/material.dart';

class CustomSelect extends StatelessWidget {
  const CustomSelect({
    required this.list,
    required this.value,
    required this.onChanged,
    super.key,
  });

  final List<String> list;
  final String value;
  final Function(String value) onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      child: DropdownButtonFormField(
        decoration: const InputDecoration(border: OutlineInputBorder()),
        isExpanded: true,
        value: value,
        items:
            list.map<DropdownMenuItem<String>>((String value) {
              return DropdownMenuItem<String>(
                child: Text(value, style: TextStyle(color: Colors.black)),
                value: value,
              );
            }).toList(),
        onChanged: (value) {
          onChanged(value!);
        },
        icon: const Icon(Icons.arrow_drop_down_sharp),
        elevation: 16,
        style: const TextStyle(color: Colors.deepPurple),
      ),
    );
  }
}
