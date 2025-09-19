import 'package:contact_manager/repositories/contact_repository.dart';
import 'package:flutter/material.dart';

import '../models/contact.dart';

class ContactFormWidget extends StatefulWidget {
  final Contact? contact;
  const ContactFormWidget({super.key, this.contact});

  @override
  State<ContactFormWidget> createState() => _ContactFormWidgetState();
}

class _ContactFormWidgetState extends State<ContactFormWidget> {
  final _formKey = GlobalKey<FormState>();
  String name = "", email = "", phone = "", address = "";


  @override
  void initState() {
    super.initState();
    name = widget.contact?.name ?? '';
    email = widget.contact?.email ?? '';
    phone = widget.contact?.phone ?? '';
    address = widget.contact?.address ?? '';
  }

  void _save() async {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      final contact = Contact(
        id: widget.contact?.id,
        name: name,
        email: email,
        phone: phone,
        address: address,
      );

      if (widget.contact == null) {
        await ContactRepository.addContact(contact);
      }else {
        await ContactRepository.updateContact(contact);
      };

      Navigator.of(context).pop(true); // Close dialog on successful save
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min, // Shrink to content
          children: [
            const SizedBox(height: 30),
            TextFormField(
              initialValue: name,
              decoration: const InputDecoration(
                labelText: 'Name',
                border: UnderlineInputBorder(),
                enabledBorder: UnderlineInputBorder(),
                focusedBorder: UnderlineInputBorder(),
              ),
              validator: (v) => v == null || v.isEmpty ? 'Required' : null,
              onSaved: (v) => name = v ?? '',
            ),
            TextFormField(
              initialValue: email,
              decoration: const InputDecoration(
                labelText: 'Email',
                border: UnderlineInputBorder(),
                enabledBorder: UnderlineInputBorder(),
                focusedBorder: UnderlineInputBorder(),
              ),
              validator: (v) => v == null || v.isEmpty ? 'Required' : null,
              onSaved: (v) => email = v ?? '',
            ),
            TextFormField(
              initialValue: phone,
              decoration: const InputDecoration(
                labelText: 'Phone',
                border: UnderlineInputBorder(),
                enabledBorder: UnderlineInputBorder(),
                focusedBorder: UnderlineInputBorder(),
              ),
              validator: (v) => v == null || v.isEmpty ? 'Required' : null,
              onSaved: (v) => phone = v ?? '',
            ),
            TextFormField(
              initialValue: address,
              decoration: const InputDecoration(
                labelText: 'Address',
                border: UnderlineInputBorder(),
                enabledBorder: UnderlineInputBorder(),
                focusedBorder: UnderlineInputBorder(),
              ),
              validator: (v) => v == null || v.isEmpty ? 'Required' : null,
              onSaved: (v) => address = v ?? '',
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop(); // Close dialog on cancel
                  },
                  child: const Text('Cancel'),
                ),
                ElevatedButton(
                  onPressed: _save,
                  child: const Text('Save'),
                ),
              ],
            ),
            const SizedBox(height: 10), // Small padding at bottom
          ],
        ),
      ),
    );
  }
}