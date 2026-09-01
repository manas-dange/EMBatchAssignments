import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

// UserNotifier managing agent state
class UserNotifier extends Notifier<String> {
  @override
  String build() => 'Agent 007';

  void set(String val) {
    state = val;
  }
}

final userProvider = NotifierProvider<UserNotifier, String>(UserNotifier.new);

// Router configuration with GoRouter
final GoRouter _router = GoRouter(
  initialLocation: '/shell/details/TargetAcquired',
  routes: [
    ShellRoute(
      builder: (context, state, child) {
        return Scaffold(
          appBar: AppBar(title: const Text('Secret Agent System')),
          body: child,
        );
      },
      routes: [
        GoRoute(
          path: '/shell/details/:target',
          builder: (context, state) {
            final target = state.pathParameters['target'] ?? '';
            return DetailScreen(target: target);
          },
        ),
      ],
    ),
  ],
);

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routerConfig: _router,
    );
  }
}

class DetailScreen extends ConsumerWidget {
  const DetailScreen({super.key, required this.target});

  final String target;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(userProvider);

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            '$user: $target',
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              ref.read(userProvider.notifier).set('Supreme Ninja');
            },
            child: const Text('Activate Alias'),
          ),
        ],
      ),
    );
  }
}
