import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  final _supabase = Supabase.instance.client;

  Future<List<Map<String, dynamic>>> getMahasiswa() async {
    final response = await _supabase.from('CRUD').select();
    return response;
  }

  Future<void> addMahasiswa(
      String nama, String nim, String kelas, int nilai, List<String> bidang, bool gender) async {
    await _supabase.from('CRUD').insert({
      'NAMA': nama,
      'NIM': nim,
      'KELAS': kelas,
      'NILAI': nilai,
      'BIDANG': bidang.join(', '), // Mengubah List menjadi String
      'GENDER': gender,
    });
  }

  Future<void> updateMahasiswa(String id,
      String nama, String nim, String kelas, int nilai, List<String> bidang, bool gender) async {
    await _supabase.from('CRUD').update({
      'NAMA': nama,
      'NIM': nim,
      'KELAS': kelas,
      'NILAI': nilai,
      'BIDANG': bidang.join(', '),
      'GENDER': gender,
    }).eq('id', id);
  }

  Future<void> deleteMahasiswa(String id) async {
    await _supabase.from('CRUD').delete().eq('id', id);
  }
}