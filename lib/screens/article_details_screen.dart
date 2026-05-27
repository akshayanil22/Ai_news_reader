import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import '../models/articles.dart';
import '../services/gemini_service.dart';
import 'package:cached_network_image/cached_network_image.dart';

class ArticleDetailScreen extends StatefulWidget {
  final Article article;
  const ArticleDetailScreen({required this.article, super.key});

  @override
  State<ArticleDetailScreen> createState() => _ArticleDetailScreenState();
}

class _ArticleDetailScreenState extends State<ArticleDetailScreen> {
  String? summary;
  bool isLoading = false;
  final FlutterTts flutterTts = FlutterTts();
  bool isSpeaking = false;

  @override
  void dispose() {
    flutterTts.stop();
    super.dispose();
  }

  Future<void> _summarizeArticle() async {
    setState(() => isLoading = true);
    try {
      final generatedSummary =
          await GeminiService.summarizeText(widget.article.content);
      setState(() {
        summary = generatedSummary;
      });
    } catch (e) {
      setState(() {
        summary = 'Error summarizing article.';
      });
    } finally {
      setState(() => isLoading = false);
    }
  }

  Future<void> _speakSummary() async {
    if (summary == null || summary!.isEmpty) return;
    await flutterTts.setLanguage("en-US");
    await flutterTts.setPitch(1.0);
    await flutterTts.setSpeechRate(1.0);
    await flutterTts.speak(summary!);
    setState(() {
      isSpeaking = true;
    });

    flutterTts.setCompletionHandler(() {
      setState(() {
        isSpeaking = false;
      });
    });
  }

  Future<void> _stopSpeaking() async {
    await flutterTts.stop();
    setState(() {
      isSpeaking = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.article.title, maxLines: 1)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (widget.article.urlToImage.isNotEmpty)
              CachedNetworkImage(
                imageUrl: widget.article.urlToImage,
                width: 100,
                fit: BoxFit.cover,
                placeholder: (context, url) =>
                    const CircularProgressIndicator(),
              ),
            const SizedBox(height: 12),
            Text(widget.article.content),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _summarizeArticle,
              child: const Text('Summarize with Gemini AI'),
            ),
            const SizedBox(height: 16),
            if (isLoading) const CircularProgressIndicator(),
            if (summary != null) ...[
              const Text('Summary:',
                  style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text(summary!),
              const SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: isSpeaking ? _stopSpeaking : _speakSummary,
                icon: Icon(isSpeaking ? Icons.stop : Icons.play_arrow),
                label: Text(isSpeaking ? 'Stop' : 'Listen to Summary'),
              ),
            ]
          ],
        ),
      ),
    );
  }
}
