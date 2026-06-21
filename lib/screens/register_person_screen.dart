import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';

import '../models/person.dart';

class RegisterPersonScreen extends StatefulWidget {
  const RegisterPersonScreen({super.key});

  @override
  State<RegisterPersonScreen> createState() => _RegisterPersonScreenState();
}

class _RegisterPersonScreenState extends State<RegisterPersonScreen> {
  final _nombreCtrl = TextEditingController();
  final _apellidoCtrl = TextEditingController();
  final _dniCtrl = TextEditingController();
  final _telefonoCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _direccionCtrl = TextEditingController();
  final _fechaNacCtrl = TextEditingController();

  DateTime _selectedDate = DateTime(1990);
  bool _isSaving = false;
  final Map<String, String> _errors = {};

  @override
  void dispose() {
    _nombreCtrl.dispose();
    _apellidoCtrl.dispose();
    _dniCtrl.dispose();
    _telefonoCtrl.dispose();
    _emailCtrl.dispose();
    _direccionCtrl.dispose();
    _fechaNacCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_validate()) return;

    setState(() => _isSaving = true);
    await Future<void>.delayed(const Duration(milliseconds: 500));

    AppData.addPersona(
      Person(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        nombre: _nombreCtrl.text.trim(),
        apellido: _apellidoCtrl.text.trim(),
        dni: _dniCtrl.text.trim(),
        telefono: _telefonoCtrl.text.trim(),
        email: _emailCtrl.text.trim(),
        direccion: _direccionCtrl.text.trim(),
        fechaNacimiento: _fechaNacCtrl.text.trim(),
      ),
    );

    if (!mounted) return;
    setState(() => _isSaving = false);
    _clearForm();
    _showMessage('Persona registrada correctamente');
  }

  bool _validate() {
    final errors = <String, String>{};
    if (_nombreCtrl.text.trim().isEmpty) errors['nombre'] = 'Campo requerido';
    if (_apellidoCtrl.text.trim().isEmpty) {
      errors['apellido'] = 'Campo requerido';
    }
    if (_dniCtrl.text.trim().length < 7) {
      errors['dni'] = 'DNI invalido';
    }
    if (_fechaNacCtrl.text.trim().isEmpty) {
      errors['fecha'] = 'Campo requerido';
    }
    if (_telefonoCtrl.text.trim().isEmpty) {
      errors['telefono'] = 'Campo requerido';
    }
    if (!_emailCtrl.text.contains('@')) {
      errors['email'] = 'Email invalido';
    }
    if (_direccionCtrl.text.trim().isEmpty) {
      errors['direccion'] = 'Campo requerido';
    }

    setState(() {
      _errors
        ..clear()
        ..addAll(errors);
    });
    return errors.isEmpty;
  }

  void _clearForm() {
    _nombreCtrl.clear();
    _apellidoCtrl.clear();
    _dniCtrl.clear();
    _telefonoCtrl.clear();
    _emailCtrl.clear();
    _direccionCtrl.clear();
    _fechaNacCtrl.clear();
    _errors.clear();
  }

  void _showMessage(String message) {
    showCupertinoDialog<void>(
      context: context,
      builder: (_) => CupertinoAlertDialog(
        title: const Text('Registro exitoso'),
        content: Text(message),
        actions: [
          CupertinoDialogAction(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Aceptar'),
          ),
        ],
      ),
    );
  }

  void _pickDate() {
    showCupertinoModalPopup<void>(
      context: context,
      builder: (_) => Container(
        height: 330,
        color: const Color(0xFF1C1C1E),
        child: Column(
          children: [
            SizedBox(
              height: 52,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CupertinoButton(
                    child: const Text('Cancelar'),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                  CupertinoButton(
                    child: const Text('Aceptar'),
                    onPressed: () {
                      _fechaNacCtrl.text = _formatDate(_selectedDate);
                      setState(() => _errors.remove('fecha'));
                      Navigator.of(context).pop();
                    },
                  ),
                ],
              ),
            ),
            Expanded(
              child: CupertinoDatePicker(
                mode: CupertinoDatePickerMode.date,
                initialDateTime: _selectedDate,
                minimumDate: DateTime(1920),
                maximumDate: DateTime.now(),
                onDateTimeChanged: (date) => _selectedDate = date,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    return '$day/$month/${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: const Color(0xFF101828),
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Registrar Persona'),
        backgroundColor: Color(0xCC101828),
      ),
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const _SectionTitle('Informacion personal'),
            const SizedBox(height: 10),
            _FieldCard(
              children: [
                _CupertinoFormField(
                  controller: _nombreCtrl,
                  placeholder: 'Nombre',
                  icon: CupertinoIcons.person,
                  error: _errors['nombre'],
                ),
                _CupertinoFormField(
                  controller: _apellidoCtrl,
                  placeholder: 'Apellido',
                  icon: CupertinoIcons.person,
                  error: _errors['apellido'],
                ),
                _CupertinoFormField(
                  controller: _dniCtrl,
                  placeholder: 'DNI',
                  icon: CupertinoIcons.doc_text,
                  error: _errors['dni'],
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                ),
                _CupertinoFormField(
                  controller: _fechaNacCtrl,
                  placeholder: 'Fecha de nacimiento',
                  icon: CupertinoIcons.calendar,
                  error: _errors['fecha'],
                  readOnly: true,
                  onTap: _pickDate,
                ),
              ],
            ),
            const SizedBox(height: 22),
            const _SectionTitle('Informacion de contacto'),
            const SizedBox(height: 10),
            _FieldCard(
              children: [
                _CupertinoFormField(
                  controller: _telefonoCtrl,
                  placeholder: 'Telefono',
                  icon: CupertinoIcons.phone,
                  error: _errors['telefono'],
                  keyboardType: TextInputType.phone,
                ),
                _CupertinoFormField(
                  controller: _emailCtrl,
                  placeholder: 'Correo electronico',
                  icon: CupertinoIcons.mail,
                  error: _errors['email'],
                  keyboardType: TextInputType.emailAddress,
                ),
                _CupertinoFormField(
                  controller: _direccionCtrl,
                  placeholder: 'Direccion',
                  icon: CupertinoIcons.location,
                  error: _errors['direccion'],
                ),
              ],
            ),
            const SizedBox(height: 28),
            CupertinoButton.filled(
              borderRadius: BorderRadius.circular(14),
              onPressed: _isSaving ? null : _save,
              child: _isSaving
                  ? const CupertinoActivityIndicator(
                      color: CupertinoColors.white,
                    )
                  : const Text('Guardar persona'),
            ),
          ],
        ),
      ),
    );
  }
}

class _CupertinoFormField extends StatelessWidget {
  const _CupertinoFormField({
    required this.controller,
    required this.placeholder,
    required this.icon,
    this.error,
    this.keyboardType,
    this.inputFormatters,
    this.readOnly = false,
    this.onTap,
  });

  final TextEditingController controller;
  final String placeholder;
  final IconData icon;
  final String? error;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final bool readOnly;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CupertinoTextField(
            controller: controller,
            placeholder: placeholder,
            keyboardType: keyboardType,
            inputFormatters: inputFormatters,
            readOnly: readOnly,
            onTap: onTap,
            prefix: Padding(
              padding: const EdgeInsets.only(left: 12),
              child: Icon(icon, size: 19, color: CupertinoColors.activeBlue),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
            decoration: BoxDecoration(
              color: CupertinoColors.black.withValues(alpha: 0.16),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: (error == null
                        ? CupertinoColors.white
                        : CupertinoColors.systemRed)
                    .withValues(alpha: error == null ? 0.12 : 0.75),
              ),
            ),
          ),
          if (error != null) ...[
            const SizedBox(height: 5),
            Text(
              error!,
              style: const TextStyle(
                color: CupertinoColors.systemRed,
                fontSize: 12,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _FieldCard extends StatelessWidget {
  const _FieldCard({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: CupertinoColors.white.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: CupertinoColors.white.withValues(alpha: 0.10),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 2),
        child: Column(children: children),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text.toUpperCase(),
      style: const TextStyle(
        color: CupertinoColors.systemGrey,
        fontSize: 12,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.8,
      ),
    );
  }
}
