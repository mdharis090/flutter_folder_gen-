import 'package:flutter/material.dart';
import '../../controllers/home_controller.dart';
import 'widgets/home_card.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  late final HomeController _controller;

  @override
  void initState() {
    super.initState();
    _controller = HomeController();
    _controller.addListener(_onStateChange);
    _controller.fetchUsers();
  }

  void _onStateChange() => setState(() {});

  @override
  void dispose() {
    _controller.removeListener(_onStateChange);
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: _buildBody(),
      floatingActionButton: FloatingActionButton(
        onPressed: _controller.refresh,
        child: const Icon(Icons.refresh),
      ),
    );
  }

  Widget _buildBody() {
    if (_controller.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_controller.error != null) {
      return Center(child: Text(_controller.error!));
    }
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _controller.users.length,
      itemBuilder: (_, i) => HomeCard(user: _controller.users[i]),
    );
  }
}
