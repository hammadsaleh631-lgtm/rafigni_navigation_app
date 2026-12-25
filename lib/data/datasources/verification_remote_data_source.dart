import 'dart:io';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract class VerificationRemoteDataSource {
  Future<String> uploadDocument(String bucket, String path, File file);
  Future<void> updateVerificationStatus(String userId, String status);
}

class VerificationRemoteDataSourceImpl implements VerificationRemoteDataSource {
  final SupabaseClient client;

  VerificationRemoteDataSourceImpl(this.client);

  @override
  Future<String> uploadDocument(String bucket, String path, File file) async {
    final storageResponse = await client.storage.from(bucket).upload(
      path,
      file,
      fileOptions: const FileOptions(cacheControl: '3600', upsert: true),
    );
    
    // Return the public URL or the path
    return client.storage.from(bucket).getPublicUrl(path);
  }

  @override
  Future<void> updateVerificationStatus(String userId, String status) async {
    await client.from('profiles').update({
      'verification_status': status,
    }).eq('id', userId);
  }
}
