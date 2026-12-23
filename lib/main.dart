import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Story World',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        scaffoldBackgroundColor: const Color(0xFFF8F4FF),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedIndex = 0;

  final List<Map<String, String>> stories = [
    {
      'title': 'The Magic World',
      'description': 'A wonderful story about magic and adventure.',
      'author': 'Unknown Author',
    },
    {
      'title': 'The Lost Princess',
      'description': 'A princess searching for her true home.',
      'author': 'Unknown Author',
    },
    {
      'title': 'Dreams Come True',
      'description': 'A story about hope and friendship.',
      'author': 'Unknown Author',
    },
  ];

  void addStory() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => WriteStoryPage(
          onAddStory: (title, description, content) {
            setState(() {
              stories.add({
                'title': title,
                'description': description,
                'author': 'My Account',
                'content': content,
              });
            });
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: const Text(
          'Story World',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: selectedIndex == 0
          ? Column(
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  child: const Column(
                    children: [
                      Icon(
                        Icons.auto_stories,
                        size: 60,
                        color: Colors.deepPurple,
                      ),
                      SizedBox(height: 10),
                      Text(
                        'Welcome to Story World',
                        style: TextStyle(
                          fontSize: 23,
                          fontWeight: FontWeight.bold,
                          color: Colors.deepPurple,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Discover stories and share your imagination!',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: stories.length,
                    itemBuilder: (context, index) {
                      return storyCard(stories[index]);
                    },
                  ),
                ),
              ],
            )
          : selectedIndex == 1
          ? ListView(
              children: stories
                  .where((story) => story['author'] == 'My Account')
                  .map((story) => storyCard(story))
                  .toList(),
            )
          : const Center(
              child: Text(
                'My Profile',
                style: TextStyle(fontSize: 25, color: Colors.deepPurple),
              ),
            ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.deepPurple,
        onPressed: addStory,
        child: const Icon(Icons.add, color: Colors.white),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        selectedItemColor: Colors.deepPurple,
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.book), label: 'My Library'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }

  Widget storyCard(Map<String, String> story) {
    return Card(
      margin: const EdgeInsets.all(12),
      elevation: 3,
      child: ListTile(
        leading: const Icon(
          Icons.menu_book,
          color: Colors.deepPurple,
          size: 40,
        ),
        title: Text(
          story['title']!,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        subtitle: Text(story['description']!),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ReadStoryPage(story: story),
            ),
          );
        },
      ),
    );
  }
}

class WriteStoryPage extends StatefulWidget {
  final Function(String, String, String) onAddStory;

  const WriteStoryPage({super.key, required this.onAddStory});

  @override
  State<WriteStoryPage> createState() => _WriteStoryPageState();
}

class _WriteStoryPageState extends State<WriteStoryPage> {
  final TextEditingController titleController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController contentController = TextEditingController();

  void publishStory() {
    if (titleController.text.isNotEmpty && contentController.text.isNotEmpty) {
      widget.onAddStory(
        titleController.text,
        descriptionController.text,
        contentController.text,
      );

      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Write a Story'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(
                labelText: 'Story Title',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: descriptionController,
              decoration: const InputDecoration(
                labelText: 'Story Description',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),
            Expanded(
              child: TextField(
                controller: contentController,
                maxLines: null,
                expands: true,
                textAlignVertical: TextAlignVertical.top,
                decoration: const InputDecoration(
                  labelText: 'Write Your Story Here',
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            const SizedBox(height: 15),
            ElevatedButton(
              onPressed: publishStory,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 50),
              ),
              child: const Text('Publish Story'),
            ),
          ],
        ),
      ),
    );
  }
}

class ReadStoryPage extends StatelessWidget {
  final Map<String, String> story;

  const ReadStoryPage({super.key, required this.story});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Read Story'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              story['title']!,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              story['author']!,
              style: const TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const Divider(height: 30),
            Text(
              story['content'] ?? story['description']!,
              style: const TextStyle(fontSize: 18, height: 1.8),
            ),
          ],
        ),
      ),
    );
  }
}
