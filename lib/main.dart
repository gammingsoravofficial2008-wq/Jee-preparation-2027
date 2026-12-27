void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'JEE Prep',
      theme: ThemeData.dark(),
      home: const AuthScreen(),
    );
  }
}

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  void _login() {
    print("Email: ${_emailController.text}");
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const SubjectDashboardScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Center(
            child: SingleChildScrollView(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text('JEE PREP 2027',
                        style: TextStyle(
                            fontSize: 28, fontWeight: FontWeight.bold, color: Colors.amber)),
                    const SizedBox(height: 40),
                    TextField(
                      controller: _emailController,
                      decoration: const InputDecoration(
                          labelText: 'Email', border: OutlineInputBorder()),
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: _passwordController,
                      decoration: const InputDecoration(
                          labelText: 'Password', border: OutlineInputBorder()),
                      obscureText: true,
                    ),
                    const SizedBox(height: 24),
                    ElevatedButton(
                      onPressed: _login,
                      child: const Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: 32, vertical: 12),
                        child: Text('Login'),
                      ),
                    ),
                  ],
                ))));
  }
}

class SubjectDashboardScreen extends StatelessWidget {
  const SubjectDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final subjects = [
      {'name': 'Physics', 'progress': 0.6},
      {'name': 'Chemistry', 'progress': 0.75},
      {'name': 'Mathematics', 'progress': 0.5},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Subjects')),
      body: ListView.builder(
        itemCount: subjects.length,
        itemBuilder: (context, index) {
          final subject = subjects[index];
          return Card(
            margin: const EdgeInsets.all(12),
            child: ListTile(
              title: Text(subject['name'] as String),
              subtitle: LinearProgressIndicator(
                  value: subject['progress'] as double),
              trailing: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const MockTestScreen()),
                  );
                },
                child: const Text('Take Test'),
              ),
            ),
          );
        },
      ),
    );
  }
}

class MockTestScreen extends StatefulWidget {
  const MockTestScreen({super.key});

  @override
  State<MockTestScreen> createState() => _MockTestScreenState();
}

class _MockTestScreenState extends State<MockTestScreen> {
  int _score = 0;
  int _attempted = 0;

  void _submitAnswer(int marks) {
    setState(() {
      _score += marks;
      _attempted++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mock Test')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Score: $_score', style: const TextStyle(fontSize: 24)),
            const SizedBox(height: 20),
            ElevatedButton(
                onPressed: () => _submitAnswer(4),
                child: const Text('Question 1: Option A (+4)')),
            const SizedBox(height: 10),
            ElevatedButton(
                onPressed: () => _submitAnswer(-1),
                child: const Text('Question 1: Option B (-1)')),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                      builder: (context) =>
                          ResultsScreen(score: _score, attempted: _attempted)),
                );
              },
              child: const Text('Submit Test'),
            )
          ],
        ),
      ),
    );
  }
}

class ResultsScreen extends StatelessWidget {
  final int score;
  final int attempted;

  const ResultsScreen({super.key, required this.score, required this.attempted});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Results')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Final Score: $score', style: const TextStyle(fontSize: 32)),
            Text('Attempted: $attempted', style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Back to Dashboard'),
            )
          ],
        ),
      ),
    );
  }
}
