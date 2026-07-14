import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/note.dart';

class NoteService {
  NoteService._();

  static final SupabaseClient _supabase =
      Supabase.instance.client;


  /// Get all notes of current user
  static Future<List<Note>> getNotes() async {
    try {
      final user = _supabase.auth.currentUser;

      if (user == null) {
        throw Exception(
          'User is not logged in',
        );
      }


      final response = await _supabase
          .from('notes')
          .select()
          .eq(
            'user_id',
            user.id,
          )
          .order(
            'created_at',
            ascending: false,
          );


      return response
          .map(
            (note) => Note.fromJson(note),
          )
          .toList();

    } on PostgrestException catch (e) {
      throw Exception(e.message);
    } catch (_) {
      throw Exception(
        'Failed to load notes',
      );
    }
  }



  /// Create a new note
  static Future<void> addNote({
    required String title,
    required String content,
  }) async {
    try {
      final user = _supabase.auth.currentUser;

      if (user == null) {
        throw Exception(
          'User is not logged in',
        );
      }


      await _supabase
          .from('notes')
          .insert({
            'user_id': user.id,
            'title': title,
            'content': content,
          });


    } on PostgrestException catch (e) {
      throw Exception(e.message);
    } catch (_) {
      throw Exception(
        'Failed to create note',
      );
    }
  }



  /// Update an existing note
  static Future<void> updateNote({
    required String id,
    required String title,
    required String content,
  }) async {
    try {

      await _supabase
          .from('notes')
          .update({
            'title': title,
            'content': content,
            'updated_at':
                DateTime.now()
                    .toIso8601String(),
          })
          .eq(
            'id',
            id,
          );


    } on PostgrestException catch (e) {
      throw Exception(e.message);
    } catch (_) {
      throw Exception(
        'Failed to update note',
      );
    }
  }




  /// Delete a note
  static Future<void> deleteNote(
    String id,
  ) async {
    try {

      await _supabase
          .from('notes')
          .delete()
          .eq(
            'id',
            id,
          );


    } on PostgrestException catch (e) {
      throw Exception(e.message);
    } catch (_) {
      throw Exception(
        'Failed to delete note',
      );
    }
  }
}