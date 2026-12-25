import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:rafigni_navigation_app/data/models/message_model.dart';
import 'package:rxdart/rxdart.dart';

abstract class ChatRemoteDataSource {
  Future<List<MessageModel>> getMessages(String otherUserId);
  Future<void> sendMessage(String receiverId, String content);
  Stream<List<MessageModel>> watchMessages(String otherUserId);
  Future<List<MessageModel>> getConversations();
  Stream<List<MessageModel>> watchConversations();
}

class ChatRemoteDataSourceImpl implements ChatRemoteDataSource {
  final SupabaseClient client;

  ChatRemoteDataSourceImpl(this.client);

  @override
  Future<List<MessageModel>> getMessages(String otherUserId) async {
    final userId = client.auth.currentUser?.id;
    if (userId == null) throw Exception('User not authenticated');

    final response = await client
        .from('messages')
        .select('*')
        .or('and(sender_id.eq.$userId,receiver_id.eq.$otherUserId),and(sender_id.eq.$otherUserId,receiver_id.eq.$userId)')
        .order('created_at', ascending: true);

    return (response as List).map((json) => MessageModel.fromJson(json, currentUserId: userId)).toList();
  }

  @override
  Future<void> sendMessage(String receiverId, String content) async {
    final userId = client.auth.currentUser?.id;
    if (userId == null) throw Exception('User not authenticated');

    await client.from('messages').insert({
      'sender_id': userId,
      'receiver_id': receiverId,
      'content': content,
    });
  }

  @override
  Stream<List<MessageModel>> watchMessages(String otherUserId) {
    final userId = client.auth.currentUser?.id;
    if (userId == null) throw Exception('User not authenticated');

    // Combine two streams: one for messages I sent to otherUserId, 
    // and one for messages I received from otherUserId.
    // Note: Since .stream() only supports ONE filter call per stream.
    final sentStream = client
        .from('messages')
        .stream(primaryKey: ['id'])
        .eq('sender_id', userId);

    final receivedStream = client
        .from('messages')
        .stream(primaryKey: ['id'])
        .eq('receiver_id', userId);

    return CombineLatestStream.combine2(
      sentStream,
      receivedStream,
      (List<Map<String, dynamic>> sent, List<Map<String, dynamic>> received) {
        final allRelatedMessages = [...sent, ...received];
        // Filter for specific conversation on client side (still much faster than pulling all messages)
        final conversationMessages = allRelatedMessages
            .where((json) =>
                (json['sender_id'] == userId && json['receiver_id'] == otherUserId) ||
                (json['sender_id'] == otherUserId && json['receiver_id'] == userId))
            .toList();
            
        conversationMessages.sort((a, b) => (a['created_at'] as String).compareTo(b['created_at'] as String));
        // Deduplicate by ID just in case
        final uniqueMessages = {for (var m in conversationMessages) m['id']: m}.values.toList();
        uniqueMessages.sort((a, b) => (a['created_at'] as String).compareTo(b['created_at'] as String));

        return uniqueMessages.map((json) => MessageModel.fromJson(json, currentUserId: userId)).toList();
      },
    );
  }

  @override
  Future<List<MessageModel>> getConversations() async {
    final userId = client.auth.currentUser?.id;
    if (userId == null) throw Exception('User not authenticated');

    final response = await client
        .from('messages')
        .select('*, sender:sender_id(name, avatar_url), receiver:receiver_id(name, avatar_url)')
        .or('sender_id.eq.$userId,receiver_id.eq.$userId')
        .order('created_at', ascending: false);

    return (response as List).map((json) => MessageModel.fromJson(json, currentUserId: userId)).toList();
  }

  @override
  Stream<List<MessageModel>> watchConversations() {
    final userId = client.auth.currentUser?.id;
    if (userId == null) throw Exception('User not authenticated');

    final sentStream = client
        .from('messages')
        .stream(primaryKey: ['id'])
        .eq('sender_id', userId);

    final receivedStream = client
        .from('messages')
        .stream(primaryKey: ['id'])
        .eq('receiver_id', userId);

    return CombineLatestStream.combine2(
      sentStream,
      receivedStream,
      (List<Map<String, dynamic>> sent, List<Map<String, dynamic>> received) {
        final allMessages = [...sent, ...received];
        // Sort by date descending to get latest first
        allMessages.sort((a, b) => (b['created_at'] as String).compareTo(a['created_at'] as String));

        final Set<String> uniqueUsers = {};
        final List<MessageModel> conversations = [];
        
        for (final json in allMessages) {
          final senderId = json['sender_id'] as String;
          final receiverId = json['receiver_id'] as String;
          final otherUserId = senderId == userId ? receiverId : senderId;
          
          if (!uniqueUsers.contains(otherUserId)) {
            uniqueUsers.add(otherUserId);
            conversations.add(MessageModel.fromJson(json, currentUserId: userId));
          }
        }
        return conversations;
      },
    );
  }
}


