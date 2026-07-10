import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/video_model.dart';

class VideoService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<List<VideoModel>> getTrendingVideos({
    required String board,
    required String grade,
  }) async {
    try {
      final snapshot = await _firestore
          .collection('videos')
          .where('board', isEqualTo: board)
          .where('grade', isEqualTo: grade)
          .orderBy('views', descending: true)
          .limit(20)
          .get();

      return snapshot.docs.map((doc) => VideoModel.fromFirestore(doc)).toList();
    } catch (e) {
      print('Error fetching videos: $e');
      return [];
    }
  }

  Future<void> incrementViewCount(String videoId) async {
    try {
      await _firestore.collection('videos').doc(videoId).update({
        'views': FieldValue.increment(1),
      });
    } catch (e) {
      print('Error incrementing views: $e');
    }
  }
}