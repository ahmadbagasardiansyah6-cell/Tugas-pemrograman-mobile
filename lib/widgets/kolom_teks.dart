import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Kolom isian yang dipakai ulang di semua form.
class KolomTeks extends StatelessWidget {
  const KolomTeks({
    super.key,
    required this.controller,
    required this.label,
    required this.ikon,
    required this.validator,
    this.hint,
    this.keyboard = TextInputType.text,
    this.kapital = TextCapitalization.none,
    this.hanyaAngka = false,
    this.maxLength,
    this.autofocus = false,
    this.terakhir = false,
    this.aktif = true,
    this.onSelesai,
  });

  final TextEditingController controller;
  final String label;
  final IconData ikon;
  final FormFieldValidator<String> validator;
  final String? hint;
  final TextInputType keyboard;
  final TextCapitalization kapital;
  final bool hanyaAngka;
  final int? maxLength;
  final bool autofocus;
  final bool terakhir;

  /// false = kolom hanya bisa dibaca (mis. NIM saat mengubah data).
  final bool aktif;
  final VoidCallback? onSelesai;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        enabled: aktif,
        autofocus: autofocus,
        keyboardType: keyboard,
        textCapitalization: kapital,
        textInputAction:
            terakhir ? TextInputAction.done : TextInputAction.next,
        inputFormatters:
            hanyaAngka ? [FilteringTextInputFormatter.digitsOnly] : null,
        maxLength: maxLength,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          prefixIcon: Icon(ikon),
          border: const OutlineInputBorder(),
        ),
        validator: validator,
        onFieldSubmitted: (_) => onSelesai?.call(),
      ),
    );
  }
}
