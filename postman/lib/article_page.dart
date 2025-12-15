import 'package:flutter/material.dart';
import 'model/article.dart';
import 'new_api.dart';
import 'article_detail_screen.dart';

class ArticleScreen extends StatefulWidget {
  const ArticleScreen({super.key});

  @override
  State<ArticleScreen> createState() => _ArticleScreenState();
}

class _ArticleScreenState extends State<ArticleScreen> {
  List<Article> articles = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  void loadData() async {
    articles = await API().getAllArticles();
    setState(() => isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tin tức mới nhất")),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: articles.length,
              itemBuilder: (context, index) {
                final a = articles[index];
                return ListTile(
                  leading: a.urlToImage.isNotEmpty
                      ? Image.network(a.urlToImage, width: 70, fit: BoxFit.cover)
                      : const Icon(Icons.image),
                  title: Text(a.title),
                  subtitle: Text(a.sourceName),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ArticleDetailScreen(article: a),
                      ),
                    );
                  },
                );
              },
            ),
    );
  }
}
