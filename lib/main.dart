import 'package:flutter/material.dart';

void main() {
  runApp(const LarpgramApp());
}

enum LarpTheme { materialYou, material3, expressive }

class LarpgramApp extends StatefulWidget {
  const LarpgramApp({super.key});

  @override
  State<LarpgramApp> createState() => _LarpgramAppState();
}

class _LarpgramAppState extends State<LarpgramApp> {
  LarpTheme _theme = LarpTheme.materialYou;

  ThemeData _buildTheme() {
    final seed = switch (_theme) {
      LarpTheme.materialYou => const Color(0xFF42649A),
      LarpTheme.material3 => const Color(0xFF006B5B),
      LarpTheme.expressive => const Color(0xFF8A4F9E),
    };
    final scheme = ColorScheme.fromSeed(seedColor: seed);
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: scheme.surface,
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LARPgram',
      debugShowCheckedModeBanner: false,
      theme: _buildTheme(),
      home: HomeShell(
        selectedTheme: _theme,
        onThemeChanged: (value) => setState(() => _theme = value),
      ),
    );
  }
}

class HomeShell extends StatefulWidget {
  const HomeShell({
    required this.selectedTheme,
    required this.onThemeChanged,
    super.key,
  });

  final LarpTheme selectedTheme;
  final ValueChanged<LarpTheme> onThemeChanged;

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _selectedIndex = 0;
  bool _petsEnabled = true;

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[
      ChatListScreen(petsEnabled: _petsEnabled),
      const ContactsScreen(),
      SettingsScreen(
        selectedTheme: widget.selectedTheme,
        onThemeChanged: widget.onThemeChanged,
        petsEnabled: _petsEnabled,
        onPetsChanged: (value) => setState(() => _petsEnabled = value),
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            const Icon(Icons.forum_rounded),
            const SizedBox(width: 10),
            Text(
              'LARPgram',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.secondaryContainer,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'DEMO',
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                ),
              ),
            ),
          ),
        ],
      ),
      body: IndexedStack(index: _selectedIndex, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() => _selectedIndex = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.chat_bubble_outline_rounded),
            selectedIcon: Icon(Icons.chat_bubble_rounded),
            label: 'Chats',
          ),
          NavigationDestination(
            icon: Icon(Icons.people_outline_rounded),
            selectedIcon: Icon(Icons.people_rounded),
            label: 'Contacts',
          ),
          NavigationDestination(
            icon: Icon(Icons.tune_rounded),
            selectedIcon: Icon(Icons.tune_rounded),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}

class ChatSummary {
  const ChatSummary({
    required this.name,
    required this.preview,
    required this.time,
    required this.initials,
    required this.color,
    this.unread = 0,
  });

  final String name;
  final String preview;
  final String time;
  final String initials;
  final Color color;
  final int unread;
}

const sampleChats = <ChatSummary>[
  ChatSummary(
    name: 'Mira',
    preview: 'The little cat is dancing again 🐈',
    time: '12:04',
    initials: 'M',
    color: Color(0xFFB36B91),
    unread: 2,
  ),
  ChatSummary(
    name: 'Theo',
    preview: 'Sent a photo',
    time: '11:48',
    initials: 'T',
    color: Color(0xFF557FA8),
  ),
  ChatSummary(
    name: 'LARPgram Lounge',
    preview: 'Welcome to the demo chat!',
    time: 'Yesterday',
    initials: 'L',
    color: Color(0xFF6D8B68),
    unread: 4,
  ),
];

class ChatListScreen extends StatelessWidget {
  const ChatListScreen({required this.petsEnabled, super.key});

  final bool petsEnabled;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return ListView(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 20),
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(8, 8, 8, 16),
          child: Text(
            'Your conversations',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
          ),
        ),
        for (final chat in sampleChats)
          Card(
            elevation: 0,
            color: colors.surfaceContainerLow,
            margin: const EdgeInsets.only(bottom: 8),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 6,
              ),
              leading: CircleAvatar(
                radius: 25,
                backgroundColor: chat.color,
                child: Text(
                  chat.initials,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              title: Text(
                chat.name,
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
              subtitle: Text(
                chat.preview,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              trailing: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    chat.time,
                    style: Theme.of(context).textTheme.labelSmall,
                  ),
                  const SizedBox(height: 5),
                  if (chat.unread > 0)
                    CircleAvatar(
                      radius: 10,
                      backgroundColor: colors.primary,
                      child: Text(
                        chat.unread.toString(),
                        style: TextStyle(
                          color: colors.onPrimary,
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                ],
              ),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => ChatPage(
                      chat: chat,
                      petsEnabled: petsEnabled,
                    ),
                  ),
                );
              },
            ),
          ),
        const SizedBox(height: 8),
        Text(
          'Demo conversations — Telegram connection is not configured.',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: colors.onSurfaceVariant,
              ),
        ),
      ],
    );
  }
}

class ContactsScreen extends StatelessWidget {
  const ContactsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: const [
        ListTile(
          leading: CircleAvatar(child: Text('M')),
          title: Text('Mira'),
          subtitle: Text('Demo contact'),
        ),
        ListTile(
          leading: CircleAvatar(child: Text('T')),
          title: Text('Theo'),
          subtitle: Text('Demo contact'),
        ),
        ListTile(
          leading: CircleAvatar(child: Text('L')),
          title: Text('LARPgram Lounge'),
          subtitle: Text('Demo group'),
        ),
      ],
    );
  }
}

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({
    required this.selectedTheme,
    required this.onThemeChanged,
    required this.petsEnabled,
    required this.onPetsChanged,
    super.key,
  });

  final LarpTheme selectedTheme;
  final ValueChanged<LarpTheme> onThemeChanged;
  final bool petsEnabled;
  final ValueChanged<bool> onPetsChanged;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          'Personalize LARPgram',
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
        ),
        const SizedBox(height: 8),
        Text(
          'These appearance choices belong to this device.',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: colors.onSurfaceVariant,
              ),
        ),
        const SizedBox(height: 18),
        Card(
          elevation: 0,
          color: colors.surfaceContainerLow,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const ListTile(
                  leading: Icon(Icons.palette_outlined),
                  title: Text(
                    'Appearance',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  subtitle: Text('Choose your interface style'),
                ),
                RadioListTile<LarpTheme>(
                  value: LarpTheme.materialYou,
                  groupValue: selectedTheme,
                  onChanged: (value) {
                    if (value != null) onThemeChanged(value);
                  },
                  title: const Text('Material You'),
                  subtitle: const Text('Soft blue tonal palette'),
                ),
                RadioListTile<LarpTheme>(
                  value: LarpTheme.material3,
                  groupValue: selectedTheme,
                  onChanged: (value) {
                    if (value != null) onThemeChanged(value);
                  },
                  title: const Text('Material 3'),
                  subtitle: const Text('Classic teal palette'),
                ),
                RadioListTile<LarpTheme>(
                  value: LarpTheme.expressive,
                  groupValue: selectedTheme,
                  onChanged: (value) {
                    if (value != null) onThemeChanged(value);
                  },
                  title: const Text('Material 3 Expressive'),
                  subtitle: const Text('Playful purple palette'),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          elevation: 0,
          color: colors.surfaceContainerLow,
          child: SwitchListTile(
            secondary: const Icon(Icons.pets_outlined),
            title: const Text('Chat companions'),
            subtitle: const Text('Show animated pets in conversations'),
            value: petsEnabled,
            onChanged: onPetsChanged,
          ),
        ),
        const SizedBox(height: 12),
        Card(
          elevation: 0,
          color: colors.surfaceContainerLow,
          child: const ListTile(
            leading: Icon(Icons.lock_outline_rounded),
            title: Text('Privacy by design'),
            subtitle: Text(
              'Chat wallpapers and companions are local UI decorations.',
            ),
          ),
        ),
        const SizedBox(height: 18),
        Text(
          'LARPgram is currently a UI demo. No Telegram account is connected.',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}

class ChatMessage {
  const ChatMessage({
    required this.text,
    required this.isMine,
    required this.time,
  });

  final String text;
  final bool isMine;
  final String time;
}

class ChatPage extends StatefulWidget {
  const ChatPage({
    required this.chat,
    required this.petsEnabled,
    super.key,
  });

  final ChatSummary chat;
  final bool petsEnabled;

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage>
    with SingleTickerProviderStateMixin {
  final TextEditingController _messageController = TextEditingController();
  late final AnimationController _danceController;
  late bool _petVisible;
  bool _wallpaperEnabled = true;

  final List<ChatMessage> _messages = [
    const ChatMessage(
      text: 'Hey! Welcome to the LARPgram demo.',
      isMine: false,
      time: '11:58',
    ),
    const ChatMessage(
      text: 'The chat has its own wallpaper and a tiny companion.',
      isMine: true,
      time: '12:00',
    ),
    const ChatMessage(
      text: 'And the decorations stay on your side only ✨',
      isMine: false,
      time: '12:02',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _petVisible = widget.petsEnabled;
    _danceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 650),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _messageController.dispose();
    _danceController.dispose();
    super.dispose();
  }

  void _sendMessage() {
    final value = _messageController.text.trim();
    if (value.isEmpty) return;
    setState(() {
      _messages.add(
        ChatMessage(text: value, isMine: true, time: 'now'),
      );
    });
    _messageController.clear();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final wallpaper = _wallpaperEnabled
        ? const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFFE5EFFF),
                Color(0xFFF9EAF4),
                Color(0xFFE8F5ED),
              ],
            ),
          )
        : BoxDecoration(color: colors.surface);

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            CircleAvatar(
              radius: 18,
              backgroundColor: widget.chat.color,
              child: Text(
                widget.chat.initials,
                style: const TextStyle(color: Colors.white),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.chat.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  Text(
                    'demo chat',
                    style: Theme.of(context).textTheme.labelSmall,
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Toggle local chat wallpaper',
            onPressed: () {
              setState(() => _wallpaperEnabled = !_wallpaperEnabled);
            },
            icon: Icon(
              _wallpaperEnabled
                  ? Icons.wallpaper_rounded
                  : Icons.wallpaper_outlined,
            ),
          ),
          IconButton(
            tooltip: 'Toggle companion',
            onPressed: () {
              setState(() => _petVisible = !_petVisible);
            },
            icon: Icon(
              _petVisible ? Icons.pets_rounded : Icons.pets_outlined,
            ),
          ),
        ],
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 350),
              decoration: wallpaper,
            ),
          ),
          Column(
            children: [
              Container(
                width: double.infinity,
                margin: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: colors.surface.withOpacity(0.88),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(
                  'Local preview: wallpaper and pet settings are visible only in this client.',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.labelSmall,
                ),
              ),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.fromLTRB(14, 8, 14, 18),
                  itemCount: _messages.length,
                  itemBuilder: (context, index) {
                    final message = _messages[index];
                    return _MessageBubble(message: message);
                  },
                ),
              ),
              SafeArea(
                top: false,
                child: Container(
                  padding: const EdgeInsets.fromLTRB(12, 8, 12, 10),
                  color: colors.surface.withOpacity(0.94),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _messageController,
                          textInputAction: TextInputAction.send,
                          onSubmitted: (_) => _sendMessage(),
                          decoration: InputDecoration(
                            hintText: 'Message (demo only)',
                            filled: true,
                            fillColor: colors.surfaceContainerHighest,
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 18,
                              vertical: 12,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(24),
                              borderSide: BorderSide.none,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      IconButton.filled(
                        tooltip: 'Add demo message',
                        onPressed: _sendMessage,
                        icon: const Icon(Icons.send_rounded),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          if (_petVisible)
            Positioned(
              top: 72,
              right: 18,
              child: IgnorePointer(
                child: AnimatedBuilder(
                  animation: _danceController,
                  builder: (context, child) {
                    return Transform.translate(
                      offset: Offset(0, -8 * _danceController.value),
                      child: child,
                    );
                  },
                  child: Container(
                    width: 52,
                    height: 52,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: colors.surface.withOpacity(0.92),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.08),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: const Text('🐈', style: TextStyle(fontSize: 29)),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _MessageBubble extends StatelessWidget {
  const _MessageBubble({required this.message});

  final ChatMessage message;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final alignment =
        message.isMine ? Alignment.centerRight : Alignment.centerLeft;
    final background =
        message.isMine ? colors.primaryContainer : colors.surface;
    final foreground = message.isMine
        ? colors.onPrimaryContainer
        : colors.onSurface;

    return Align(
      alignment: alignment,
      child: Container(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.78,
        ),
        margin: const EdgeInsets.symmetric(vertical: 5),
        padding: const EdgeInsets.fromLTRB(14, 10, 14, 7),
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(18),
            topRight: const Radius.circular(18),
            bottomLeft: Radius.circular(message.isMine ? 18 : 5),
            bottomRight: Radius.circular(message.isMine ? 5 : 18),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              message.text,
              style: TextStyle(color: foreground, fontSize: 15),
            ),
            const SizedBox(height: 4),
            Text(
              message.time,
              style: TextStyle(
                color: foreground.withOpacity(0.68),
                fontSize: 10,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
