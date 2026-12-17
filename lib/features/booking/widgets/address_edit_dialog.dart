import 'package:flutter/material.dart';

class AddressEditDialog extends StatefulWidget {
  final String initial;
  const AddressEditDialog({super.key, required this.initial});

  /// بيرجع العنوان الجديد، أو null لو المستخدم لغى
  static Future<String?> show(BuildContext context, String initial) {
    return showDialog<String>(
      context: context,
      builder: (_) => AddressEditDialog(initial: initial),
    );
  }

  @override
  State<AddressEditDialog> createState() => _AddressEditDialogState();
}

class _AddressEditDialogState extends State<AddressEditDialog> {
  late final TextEditingController _controller =
      TextEditingController(text: widget.initial);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('تعديل عنوان السحب',
          style: TextStyle(fontFamily: 'Cairo', fontSize: 18)),
      content: TextField(
        controller: _controller,
        autofocus: true,
        maxLines: 2,
        style: const TextStyle(fontSize: 15),
        decoration: const InputDecoration(hintText: 'اكتب العنوان بالتفصيل'),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('إلغاء', style: TextStyle(fontSize: 15)),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context, _controller.text.trim()),
          child: const Text('حفظ', style: TextStyle(fontSize: 15)),
        ),
      ],
    );
  }
}