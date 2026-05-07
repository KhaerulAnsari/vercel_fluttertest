import 'dart:io';

import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:supabase_test/core/constants/failure.dart';

class FailureHelper {
  static Failure handleException(Object error) {
    if(error is PostgrestException) {
      final code = error.code ?? '';

      switch (code) {
        case '23505' : 
          return ValidationFailure('Data sudah ada.');
        case '23503' : 
          return ValidationFailure('Relasi data tidak valid.');
        case '42501' :
          return ServerFailure('Tidak punya izin.');
        default :
          return ServerFailure('Supabase error: ${error.message} | code: ${error.code} | details: ${error.details} | hint: ${error.hint}');
      }
    }

    if(error is SocketException) {
      return NetworkFailure('Pastikan anda terhubung dengan internet.');
    }

    return UnknownFailure('Terjadi kesalahan tidak terduga: ${error.toString()}');
  }
}
