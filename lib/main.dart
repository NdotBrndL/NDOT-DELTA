import 'package:flutter/material.dart';

void main() {
  runApp(const NdotDeltaApp());
}

const Color brandRed = Color(0xFFFF3B45);
const Color pageBg = Color(0xFF101116);
const Color panelBg = Color(0xFF1B1D25);

class NdotDeltaApp extends StatelessWidget {
  const NdotDeltaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NDOT DELTA',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: pageBg,
        colorScheme: ColorScheme.fromSeed(
          seedColor: brandRed,
          brightness: Brightness.dark,
          surface: panelBg,
        ),
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          backgroundColor: pageBg,
          foregroundColor: Colors.white,
          elevation: 0,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: panelBg,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
        ),
      ),
      home: const HomeShell(),
    );
  }
}

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int selectedIndex = 0;

  final List<Widget> pages = const [
    DashboardPage(),
    ScriptLibraryPage(),
    CodeEditorPage(),
    SettingsPage(),
  ];

  final List<String> titles = const [
    'NDOT DELTA',
    'Script Library',
    'Code Editor',
    'Settings',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 20,
        title: Row(
          children: [
            const Icon(Icons.bolt, color: brandRed),
            const SizedBox(width: 8),
            Text(titles[selectedIndex],
                style: const TextStyle(fontWeight: FontWeight.w800)),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 18),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.green.withValues(alpha: .13),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.green.withValues(alpha: .4)),
              ),
              child: const Text('NO KEY',
                  style: TextStyle(
                      color: Colors.greenAccent,
                      fontSize: 11,
                      fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
      body: SafeArea(child: pages[selectedIndex]),
      bottomNavigationBar: NavigationBar(
        backgroundColor: const Color(0xFF171920),
        indicatorColor: brandRed.withValues(alpha: .18),
        selectedIndex: selectedIndex,
        onDestinationSelected: (value) =>
            setState(() => selectedIndex = value),
        destinations: const [
          NavigationDestination(
              icon: Icon(Icons.dashboard_outlined),
              selectedIcon: Icon(Icons.dashboard, color: brandRed),
              label: 'Home'),
          NavigationDestination(
              icon: Icon(Icons.library_books_outlined),
              selectedIcon: Icon(Icons.library_books, color: brandRed),
              label: 'Library'),
          NavigationDestination(
              icon: Icon(Icons.code),
              selectedIcon: Icon(Icons.code, color: brandRed),
              label: 'Editor'),
          NavigationDestination(
              icon: Icon(Icons.settings_outlined),
              selectedIcon: Icon(Icons.settings, color: brandRed),
              label: 'Settings'),
        ],
      ),
    );
  }
}

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            gradient: const LinearGradient(
              colors: [Color(0xFF352027), Color(0xFF1C1E27)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            border: Border.all(color: brandRed.withValues(alpha: .28)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('WELCOME TO',
                  style: TextStyle(
                      color: Colors.white60,
                      letterSpacing: 2,
                      fontSize: 11,
                      fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              const Text('NDOT DELTA',
                  style: TextStyle(
                      fontSize: 29,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1)),
              const SizedBox(height: 8),
              const Text(
                'Your independent gaming utility workspace.',
                style: TextStyle(color: Colors.white70),
              ),
              const SizedBox(height: 18),
              Row(
                children: [
                  const Icon(Icons.verified, color: Colors.greenAccent, size: 18),
                  const SizedBox(width: 7),
                  const Text('Ready to use • No key required',
                      style: TextStyle(fontSize: 12)),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 22),
        const SectionHeading('QUICK ACCESS'),
        const SizedBox(height: 12),
        const Row(
          children: [
            Expanded(
              child: FeatureTile(
                icon: Icons.library_books,
                title: 'Script Library',
                subtitle: 'Organize scripts',
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: FeatureTile(
                icon: Icons.edit_note,
                title: 'Code Editor',
                subtitle: 'Write Lua notes',
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        const Row(
          children: [
            Expanded(
              child: FeatureTile(
                icon: Icons.security,
                title: 'Safe Tools',
                subtitle: 'Studio utilities',
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: FeatureTile(
                icon: Icons.info_outline,
                title: 'About',
                subtitle: 'Version 1.0',
              ),
            ),
          ],
        ),
        const SizedBox(height: 22),
        const SectionHeading('IMPORTANT'),
        const SizedBox(height: 10),
        const InfoPanel(
          icon: Icons.shield_outlined,
          text:
              'NDOT DELTA is a standalone organizer and editor. It does not inject code into Roblox, execute scripts inside the Roblox client, or bypass Roblox security.',
        ),
      ],
    );
  }
}

class SectionHeading extends StatelessWidget {
  final String text;
  const SectionHeading(this.text, {super.key});

  @override
  Widget build(BuildContext context) => Text(
        text,
        style: const TextStyle(
            color: Colors.white60,
            fontSize: 11,
            letterSpacing: 1.5,
            fontWeight: FontWeight.bold),
      );
}

class FeatureTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  const FeatureTile(
      {required this.icon,
      required this.title,
      required this.subtitle,
      super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: panelBg,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white.withValues(alpha: .05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: brandRed, size: 25),
          const SizedBox(height: 15),
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text(subtitle,
              style: const TextStyle(color: Colors.white54, fontSize: 11)),
        ],
      ),
    );
  }
}

class InfoPanel extends StatelessWidget {
  final IconData icon;
  final String text;
  const InfoPanel({required this.icon, required this.text, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: panelBg,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: brandRed),
          const SizedBox(width: 12),
          Expanded(
              child: Text(text,
                  style: const TextStyle(
                      color: Colors.white70, height: 1.45, fontSize: 12))),
        ],
      ),
    );
  }
}

class ScriptLibraryPage extends StatefulWidget {
  const ScriptLibraryPage({super.key});

  @override
  State<ScriptLibraryPage> createState() => _ScriptLibraryPageState();
}

class _ScriptLibraryPageState extends State<ScriptLibraryPage> {
  final List<ScriptNote> scripts = [
    ScriptNote(
      'Contoh Hello Lua',
      'Contoh dasar untuk belajar sintaks Lua.',
      'print("Hello from NDOT DELTA!")',
    ),
    ScriptNote(
      'Contoh Function',
      'Contoh fungsi Lua sederhana.',
      'local function greet(name)\\n  print("Halo, " .. name)\\nend\\n\\ngreet("Developer")',
    ),
  ];

  void addScript() {
    final titleController = TextEditingController();
    final descriptionController = TextEditingController();
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Tambah catatan script'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(labelText: 'Judul'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: descriptionController,
              decoration: const InputDecoration(labelText: 'Deskripsi'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () {
              if (titleController.text.trim().isEmpty) return;
              setState(() {
                scripts.add(ScriptNote(
                  titleController.text.trim(),
                  descriptionController.text.trim(),
                  '-- Tulis kode atau catatan Lua di sini',
                ));
              });
              Navigator.pop(dialogContext);
            },
            child: const Text('Tambah'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: FloatingActionButton(
        backgroundColor: brandRed,
        foregroundColor: Colors.white,
        onPressed: addScript,
        child: const Icon(Icons.add),
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          const Text('Kumpulan catatan kode milikmu.',
              style: TextStyle(color: Colors.white60)),
          const SizedBox(height: 16),
          for (final script in scripts)
            Card(
              color: panelBg,
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                leading: const CircleAvatar(
                  backgroundColor: Color(0xFF382027),
                  child: Icon(Icons.code, color: brandRed),
                ),
                title: Text(script.title,
                    style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text(script.description,
                    maxLines: 2, overflow: TextOverflow.ellipsis),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ScriptDetailPage(script: script),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class ScriptNote {
  final String title;
  final String description;
  final String code;
  ScriptNote(this.title, this.description, this.code);
}

class ScriptDetailPage extends StatelessWidget {
  final ScriptNote script;
  const ScriptDetailPage({required this.script, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(script.title)),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(script.description,
                style: const TextStyle(color: Colors.white60)),
            const SizedBox(height: 16),
            Expanded(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: panelBg,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: SingleChildScrollView(
                  child: SelectableText(
                    script.code,
                    style: const TextStyle(
                        fontFamily: 'monospace', height: 1.5),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CodeEditorPage extends StatefulWidget {
  const CodeEditorPage({super.key});

  @override
  State<CodeEditorPage> createState() => _CodeEditorPageState();
}

class _CodeEditorPageState extends State<CodeEditorPage> {
  final TextEditingController controller = TextEditingController(
    text: '-- NDOT DELTA Lua scratchpad\\n-- Tulis dan simpan catatan kode di sini.\\n\\nprint("Hello, world!")',
  );

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Lua Scratchpad',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
          const SizedBox(height: 6),
          const Text(
            'Editor teks sederhana. Kode tidak dieksekusi di Roblox.',
            style: TextStyle(color: Colors.white54, fontSize: 12),
          ),
          const SizedBox(height: 14),
          Expanded(
            child: TextField(
              controller: controller,
              expands: true,
              maxLines: null,
              minLines: null,
              keyboardType: TextInputType.multiline,
              textAlignVertical: TextAlignVertical.top,
              style: const TextStyle(
                  fontFamily: 'monospace', fontSize: 13, height: 1.5),
              decoration: const InputDecoration(
                hintText: '-- Tulis kode Lua...',
                contentPadding: EdgeInsets.all(16),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {
                    controller.clear();
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Editor dibersihkan')),
                    );
                  },
                  icon: const Icon(Icons.delete_outline),
                  label: const Text('Clear'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: FilledButton.icon(
                  style: FilledButton.styleFrom(backgroundColor: brandRed),
                  onPressed: () {
                    FocusScope.of(context).unfocus();
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Catatan tersedia di editor (belum disimpan permanen).'),
                      ),
                    );
                  },
                  icon: const Icon(Icons.save_outlined),
                  label: const Text('Simpan'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: panelBg,
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Column(
            children: [
              CircleAvatar(
                radius: 32,
                backgroundColor: Color(0xFF382027),
                child: Icon(Icons.bolt, color: brandRed, size: 34),
              ),
              SizedBox(height: 12),
              Text('NDOT DELTA',
                  style: TextStyle(fontWeight: FontWeight.w900, fontSize: 20)),
              SizedBox(height: 4),
              Text('Version 1.0.0',
                  style: TextStyle(color: Colors.white54)),
            ],
          ),
        ),
        const SizedBox(height: 16),
        const ListTile(
          leading: Icon(Icons.vpn_key_off, color: brandRed),
          title: Text('No-Key Access'),
          subtitle: Text('Tidak memerlukan key atau aktivasi eksternal.'),
        ),
        const Divider(color: Colors.white12),
        const ListTile(
          leading: Icon(Icons.phone_android, color: brandRed),
          title: Text('Platform'),
          subtitle: Text('Android • Flutter'),
        ),
        const Divider(color: Colors.white12),
        const ListTile(
          leading: Icon(Icons.shield_outlined, color: brandRed),
          title: Text('Keamanan'),
          subtitle: Text(
              'Tidak ada injeksi, exploit, atau bypass keamanan Roblox.'),
        ),
        const Divider(color: Colors.white12),
        const ListTile(
          leading: Icon(Icons.info_outline, color: brandRed),
          title: Text('Tentang aplikasi'),
          subtitle: Text('Aplikasi independen untuk belajar dan mengelola catatan kode.'),
        ),
      ],
    );
  }
}
