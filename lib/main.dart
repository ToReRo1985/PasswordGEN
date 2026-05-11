import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'password_core.dart';

void main() => runApp(PasswordGenApp());

class PasswordGenApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PasswordGEN',
      theme: ThemeData.dark(),
      home: GeneratorScreen(),
    );
  }
}

class GeneratorScreen extends StatefulWidget {
  @override
  _GeneratorScreenState createState() => _GeneratorScreenState();
}

class _GeneratorScreenState extends State<GeneratorScreen> {
  int _length = 10;
  bool _useUpper = true;
  bool _useLower = true;
  bool _useDigits = true;
  bool _useSpecials = false;
  String _generatedPassword = "";
  String _strength = "";

  void _generate() {
    setState(() {
      _generatedPassword = PasswordCore.generate(
        length: _length,
        useUpper: _useUpper,
        useLower: _useLower,
        useDigits: _useDigits,
        useSpecials: _useSpecials,
      );
      _strength = PasswordCore.evaluateStrength(_generatedPassword);
    });
  }

  void _copyToClipboard() {
    Clipboard.setData(ClipboardData(text: _generatedPassword));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Пароль скопирован!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('PasswordGEN')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            Row(children: [
              Text('Длина пароля:'),
              Spacer(),
              Text('4'),
              Expanded(
                child: Slider(
                  value: _length.toDouble(),
                  min: 4,
                  max: 32,
                  divisions: 28,
                  onChanged: (v) => setState(() => _length = v.round()),
                ),
              ),
              Text('32'),
              SizedBox(width: 8),
              Text('$_length'),
            ]),
            SizedBox(height: 24),
            Wrap(
              spacing: 20,
              runSpacing: 10,
              children: [
                Row(mainAxisSize: MainAxisSize.min, children: [
                  Checkbox(value: _useUpper, onChanged: (v) => setState(() => _useUpper = v!)),
                  Text('A-Z (заглавные)'),
                ]),
                Row(mainAxisSize: MainAxisSize.min, children: [
                  Checkbox(value: _useLower, onChanged: (v) => setState(() => _useLower = v!)),
                  Text('a-z (строчные)'),
                ]),
                Row(mainAxisSize: MainAxisSize.min, children: [
                  Checkbox(value: _useDigits, onChanged: (v) => setState(() => _useDigits = v!)),
                  Text('0-9 (цифры)'),
                ]),
                Row(mainAxisSize: MainAxisSize.min, children: [
                  Checkbox(value: _useSpecials, onChanged: (v) => setState(() => _useSpecials = v!)),
                  Text('!@# (спецсимволы)'),
                ]),
              ],
            ),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: _generate,
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 50),
              ),
              child: Text('Сгенерировать пароль', style: TextStyle(fontSize: 16)),
            ),
            SizedBox(height: 30),
            TextField(
              controller: TextEditingController(text: _generatedPassword),
              readOnly: true,
              style: TextStyle(fontSize: 20, fontFamily: 'monospace'),
              textAlign: TextAlign.center,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Сгенерированный пароль',
              ),
            ),
            SizedBox(height: 12),
            Text(
              _strength.isEmpty ? 'Оценка сложности: —' : 'Оценка сложности: $_strength',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: _strength == "Сильный" ? Colors.green :
                _strength == "Хороший" ? Colors.lightBlue :
                _strength == "Средний" ? Colors.orange : Colors.red,
              ),
            ),
            SizedBox(height: 16),
            if (_generatedPassword.isNotEmpty)
              ElevatedButton.icon(
                onPressed: _copyToClipboard,
                icon: Icon(Icons.copy),
                label: Text('Копировать в буфер обмена'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  minimumSize: Size(double.infinity, 50),
                ),
              ),
          ],
        ),
      ),
    );
  }
}