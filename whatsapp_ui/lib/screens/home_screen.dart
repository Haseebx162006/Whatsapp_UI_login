import 'package:flutter/material.dart';
import '../tabs/chats_tab.dart';
import '../tabs/status_tab.dart';
import '../tabs/calls_tab.dart';
import '../tabs/camera_tab.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this, initialIndex: 1);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'WhatsApp',
          style: TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: 20,
          ),
        ),
        elevation: 1,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.white,
          indicatorWeight: 3,
          labelStyle: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
          unselectedLabelStyle: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.normal,
          ),
          tabs: const [
            Tab(
              icon: Icon(
                Icons.camera_alt,
                size: 22,
              ),
            ),
            Tab(text: 'CHATS'),
            Tab(text: 'STATUS'),
            Tab(text: 'CALLS'),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              // TODO: Implement search functionality
            },
          ),
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert),
            onSelected: (String value) {
              // TODO: Handle menu selection
            },
            itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
              const PopupMenuItem<String>(
                value: 'new_group',
                child: Text('New group'),
              ),
              const PopupMenuItem<String>(
                value: 'new_broadcast',
                child: Text('New broadcast'),
              ),
              const PopupMenuItem<String>(
                value: 'whatsapp_web',
                child: Text('WhatsApp Web'),
              ),
              const PopupMenuItem<String>(
                value: 'starred_messages',
                child: Text('Starred messages'),
              ),
              const PopupMenuItem<String>(
                value: 'settings',
                child: Text('Settings'),
              ),
            ],
          ),
        ],
      ),
      body: TabBarView(
        controller: _tabController,
        children: const [
          CameraTab(),
          ChatsTab(),
          StatusTab(),
          CallsTab(),
        ],
      ),
      floatingActionButton: _buildFloatingActionButton(),
    );
  }

  Widget _buildFloatingActionButton() {
    return AnimatedBuilder(
      animation: _tabController,
      builder: (context, child) {
        switch (_tabController.index) {
          case 1: // Chats tab
            return FloatingActionButton(
              onPressed: () {
                // TODO: Navigate to new chat screen
              },
              child: const Icon(Icons.chat),
            );
          case 2: // Status tab
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                FloatingActionButton(
                  mini: true,
                  onPressed: () {
                    // TODO: Navigate to text status
                  },
                  backgroundColor: Colors.blueGrey[100],
                  child: const Icon(
                    Icons.edit,
                    color: Colors.blueGrey,
                  ),
                ),
                const SizedBox(height: 8),
                FloatingActionButton(
                  onPressed: () {
                    // TODO: Navigate to camera for status
                  },
                  child: const Icon(Icons.camera_alt),
                ),
              ],
            );
          case 3: // Calls tab
            return FloatingActionButton(
              onPressed: () {
                // TODO: Navigate to new call screen
              },
              child: const Icon(Icons.add_call),
            );
          default:
            return const SizedBox.shrink();
        }
      },
    );
  }
}
