import 'package:cloud_firestore/cloud_firestore.dart';

class VideoModel {
  final String id;
  final String board;
  final String grade;
  final String subject;
  final String chapter;
  final String topic;
  final String title;
  final String description;
  final String videoUrl;
  final String thumbnailUrl;
  final int duration;
  final String difficulty;
  final double rating;
  final int views;
  final String language;
  final DateTime uploadedDate;
  final List<String> tags;

  VideoModel({
    required this.id,
    required this.board,
    required this.grade,
    required this.subject,
    required this.chapter,
    required this.topic,
    required this.title,
    required this.description,
    required this.videoUrl,
    required this.thumbnailUrl,
    required this.duration,
    required this.difficulty,
    required this.rating,
    required this.views,
    required this.language,
    required this.uploadedDate,
    required this.tags,
  });

  factory VideoModel.fromFirestore(DocumentSnapshot doc) {
    Map data = doc.data() as Map;
    return VideoModel(
      id: doc.id,
      board: data['board'] ?? '',
      grade: data['grade'] ?? '',
      subject: data['subject'] ?? '',
      chapter: data['chapter'] ?? '',
      topic: data['topic'] ?? '',
      title: data['title'] ?? '',
      description: data['description'] ?? '',
      videoUrl: data['videoUrl'] ?? '',
      thumbnailUrl: data['thumbnailUrl'] ?? '',
      duration: data['duration'] ?? 0,
      difficulty: data['difficulty'] ?? 'medium',
      rating: (data['rating'] ?? 0).toDouble(),
      views: data['views'] ?? 0,
      language: data['language'] ?? 'en',
      uploadedDate: (data['uploadedDate'] as Timestamp?)?.toDate() ?? DateTime.now(),
      tags: List<String>.from(data['tags'] ?? []),
    );
  }

  String get durationMinutes {
    final minutes = duration ~/ 60;
    final seconds = duration % 60;
    return '$minutes:${seconds.toString().padLeft(2, '0')}';
  }
}