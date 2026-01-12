import 'package:flutter/material.dart';
import 'package:mahasiswa_app/services/supabase_service.dart';

class FormScreen extends StatefulWidget {
  final Map<String, dynamic>? mahasiswa;

  const FormScreen({super.key, this.mahasiswa});

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  final _supabaseService = SupabaseService();
  final _formKey = GlobalKey<FormState>();

  final _namaController = TextEditingController();
  final _nimController = TextEditingController();
  String _kelas = 'A';
  int _nilai = 0;
  bool _isLakiLaki = true;
  List<String> _bidangPilihan = [];

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  // Metode baru untuk memuat data
  void _loadData() {
    if (widget.mahasiswa != null) {
      _namaController.text = widget.mahasiswa!['NAMA'];
      _nimController.text = widget.mahasiswa!['NIM'];
      _kelas = widget.mahasiswa!['KELAS'];
      _nilai = widget.mahasiswa!['NILAI'];
      _isLakiLaki = widget.mahasiswa!['GENDER'];
      
      String bidangString = widget.mahasiswa!['BIDANG'].toString();
      _bidangPilihan = bidangString
          .split(',')
          .map((e) => e.trim())
          .toList();
    }
  }

  @override
  void dispose() {
    _namaController.dispose();
    _nimController.dispose();
    super.dispose();
  }

  void _submitForm() async {
    if (_formKey.currentState!.validate()) {
      if (widget.mahasiswa == null) {
        await _supabaseService.addMahasiswa(
          _namaController.text,
          _nimController.text,
          _kelas,
          _nilai,
          _bidangPilihan,
          _isLakiLaki,
        );
      } else {
        await _supabaseService.updateMahasiswa(
          widget.mahasiswa!['id'],
          _namaController.text,
          _nimController.text,
          _kelas,
          _nilai,
          _bidangPilihan,
          _isLakiLaki,
        );
      }
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.mahasiswa == null ? 'Tambah Mahasiswa' : 'Edit Mahasiswa'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _namaController,
                decoration: const InputDecoration(labelText: 'Nama'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Nama tidak boleh kosong';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _nimController,
                decoration: const InputDecoration(labelText: 'NIM'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'NIM tidak boleh kosong';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              const Text('Kelas:', style: TextStyle(fontSize: 16)),
              DropdownButton<String>(
                value: _kelas,
                onChanged: (String? newValue) {
                  setState(() {
                    _kelas = newValue!;
                  });
                },
                items: <String>['A', 'B', 'C']
                    .map<DropdownMenuItem<String>>((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value),
                  );
                }).toList(),
              ),
              const SizedBox(height: 16),
              const Text('Nilai:', style: TextStyle(fontSize: 16)),
              Slider(
                value: _nilai.toDouble(),
                min: 0,
                max: 100,
                divisions: 100,
                label: _nilai.round().toString(),
                onChanged: (double value) {
                  setState(() {
                    _nilai = value.round();
                  });
                },
              ),
              const SizedBox(height: 16),
              const Text('Bidang yang digemari:', style: TextStyle(fontSize: 16)),
              CheckboxListTile(
                title: const Text('Machine Learning'),
                value: _bidangPilihan.contains('Machine Learning'),
                onChanged: (bool? value) {
                  setState(() {
                    if (value == true) {
                      _bidangPilihan.add('Machine Learning');
                    } else {
                      _bidangPilihan.remove('Machine Learning');
                    }
                  });
                },
              ),
              CheckboxListTile(
                title: const Text('Data Sains'),
                value: _bidangPilihan.contains('Data Sains'),
                onChanged: (bool? value) {
                  setState(() {
                    if (value == true) {
                      _bidangPilihan.add('Data Sains');
                    } else {
                      _bidangPilihan.remove('Data Sains');
                    }
                  });
                },
              ),
              CheckboxListTile(
                title: const Text('Rekayasa Perangkat Lunak'),
                value: _bidangPilihan.contains('Rekayasa Perangkat Lunak'),
                onChanged: (bool? value) {
                  setState(() {
                    if (value == true) {
                      _bidangPilihan.add('Rekayasa Perangkat Lunak');
                    } else {
                      _bidangPilihan.remove('Rekayasa Perangkat Lunak');
                    }
                  });
                },
              ),
              const SizedBox(height: 16),
              const Text('Jenis Kelamin:', style: TextStyle(fontSize: 16)),
              RadioListTile<bool>(
                title: const Text('Laki-laki'),
                value: false,
                groupValue: _isLakiLaki,
                onChanged: (bool? value) {
                  setState(() {
                    _isLakiLaki = value!;
                  });
                },
              ),
              RadioListTile<bool>(
                title: const Text('Wanita'),
                value: true,
                groupValue: _isLakiLaki,
                onChanged: (bool? value) {
                  setState(() {
                    _isLakiLaki = value!;
                  });
                },
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: _submitForm,
                child: Text(widget.mahasiswa == null ? 'Simpan' : 'Update'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}