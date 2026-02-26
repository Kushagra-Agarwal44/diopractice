import 'package:diopractice/core/route/go_router_provider.dart';
import 'package:diopractice/core/route/route_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Login')),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Text('Login Now!'),
            IconButton.filled(
              onPressed: () {
                context.push(signupRoute);
              },
              icon: Icon(Icons.navigate_next),
            ),
          ],
        ),
      ),
    );
  }
}
