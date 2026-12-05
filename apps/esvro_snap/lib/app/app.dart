import 'package:flutter/material.dart';

class EsvroSnapApp extends StatelessWidget {
  const EsvroSnapApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ESVRO Snap',
      theme: ThemeData(
        brightness: Brightness.dark,
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFF080E1B),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF078BFA),
          secondary: Color(0xFF00D7C9),
          surface: Color(0xFF111D30),
        ),
      ),
      home: const EsvroHomeShell(),
    );
  }
}

// Main application screen and navigation

class EsvroHomeShell extends StatefulWidget {
  const EsvroHomeShell({super.key});

  @override
  State<EsvroHomeShell> createState() => _EsvroHomeShellState();
}

class _EsvroHomeShellState extends State<EsvroHomeShell> {
  final PageController _pageController = PageController();

  int _selectedIndex = 0;

  final List<String> _pageTitles = [
    'Home',
    'Capture',
    'Records',
    'Reports',
    'Settings',
  ];

  void _changePage(int index) {
    setState(() {
      _selectedIndex = index;
    });

    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          _pageTitles[_selectedIndex],
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_none),
          ),
          const SizedBox(width: 8),
        ],
      ),

      body: PageView(
        controller: _pageController,
        onPageChanged: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        children: [
          EsvroDashboard(
            onCapturePressed: () => _changePage(1),
            onRecordsPressed: () => _changePage(2),
          ),
          const CapturePage(),
          const RecordsPage(),
          const ReportsPage(),
          const SettingsPage(),
        ],
      ),

      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: _changePage,
        backgroundColor: const Color(0xFF111D30),
        indicatorColor: const Color(0xFF078BFA).withValues(alpha: 0.2),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.document_scanner_outlined),
            selectedIcon: Icon(Icons.document_scanner),
            label: 'Capture',
          ),
          NavigationDestination(
            icon: Icon(Icons.receipt_long_outlined),
            selectedIcon: Icon(Icons.receipt_long),
            label: 'Records',
          ),
          NavigationDestination(
            icon: Icon(Icons.bar_chart_outlined),
            selectedIcon: Icon(Icons.bar_chart),
            label: 'Reports',
          ),
          NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            selectedIcon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}

// Home dashboard

class EsvroDashboard extends StatelessWidget {
  final VoidCallback onCapturePressed;
  final VoidCallback onRecordsPressed;

  const EsvroDashboard({
    super.key,
    required this.onCapturePressed,
    required this.onRecordsPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text(
          'Good day!',
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 6),
        const Text(
          'Here is your business overview.',
          style: TextStyle(color: Colors.white70),
        ),
        const SizedBox(height: 24),

        // Business overview card

        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [
                Color(0xFF0759A8),
                Color(0xFF078BFA),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "TODAY'S BUSINESS",
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 12,
                  letterSpacing: 1.2,
                ),
              ),
              SizedBox(height: 12),
              Text(
                '₹ 0.00',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              SizedBox(height: 8),
              Text(
                'Your daily business summary',
                style: TextStyle(color: Colors.white70),
              ),
            ],
          ),
        ),

        const SizedBox(height: 24),

        const Text(
          'Overview',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),

        const Row(
          children: [
            Expanded(
              child: OverviewCard(
                title: 'Sales',
                value: '₹ 0',
                icon: Icons.trending_up,
                color: Color(0xFF00D7C9),
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: OverviewCard(
                title: 'Expenses',
                value: '₹ 0',
                icon: Icons.trending_down,
                color: Color(0xFFFFA44A),
              ),
            ),
          ],
        ),

        const SizedBox(height: 12),

        const Row(
          children: [
            Expanded(
              child: OverviewCard(
                title: 'Records',
                value: '0',
                icon: Icons.receipt_long,
                color: Color(0xFF078BFA),
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: OverviewCard(
                title: 'Pending',
                value: '0',
                icon: Icons.pending_actions,
                color: Color(0xFFB58CFF),
              ),
            ),
          ],
        ),

        const SizedBox(height: 28),

        const Text(
          'Quick actions',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),

        Row(
          children: [
            Expanded(
              child: QuickActionCard(
                title: 'Capture',
                subtitle: 'Add a document',
                icon: Icons.document_scanner,
                onTap: onCapturePressed,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: QuickActionCard(
                title: 'Records',
                subtitle: 'View entries',
                icon: Icons.receipt_long,
                onTap: onRecordsPressed,
              ),
            ),
          ],
        ),

        const SizedBox(height: 28),

        const Text(
          'Recent activity',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),

        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: const Color(0xFF111D30),
            borderRadius: BorderRadius.circular(16),
          ),
          child: const Column(
            children: [
              Icon(
                Icons.history,
                size: 34,
                color: Colors.white38,
              ),
              SizedBox(height: 10),
              Text(
                'No activity yet',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 5),
              Text(
                'Your business activity will appear here.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white54),
              ),
            ],
          ),
        ),

        const SizedBox(height: 20),
      ],
    );
  }
}

// Reusable overview card

class OverviewCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const OverviewCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF111D30),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 23),
          const SizedBox(height: 14),
          Text(
            value,
            style: const TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: const TextStyle(
              color: Colors.white60,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}

// Reusable quick action card

class QuickActionCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;

  const QuickActionCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xFF111D30),
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                icon,
                color: const Color(0xFF00D7C9),
                size: 27,
              ),
              const SizedBox(height: 14),
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: const TextStyle(
                  color: Colors.white60,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Capture tab

class CapturePage extends StatelessWidget {
  const CapturePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text(
          'Add business records',
          style: TextStyle(
            fontSize: 23,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Choose how you want to add information.',
          style: TextStyle(color: Colors.white70),
        ),
        const SizedBox(height: 24),

        const CaptureOption(
          icon: Icons.camera_alt_outlined,
          title: 'Scan document',
          description: 'Capture bills, receipts and invoices.',
        ),
        const SizedBox(height: 12),
        const CaptureOption(
          icon: Icons.edit_note,
          title: 'Manual entry',
          description: 'Enter sales, expenses and other records.',
        ),
        const SizedBox(height: 12),
        const CaptureOption(
          icon: Icons.mic_none,
          title: 'Voice entry',
          description: 'Add business information using your voice.',
        ),
      ],
    );
  }
}

class CaptureOption extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const CaptureOption({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFF111D30),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            size: 30,
            color: const Color(0xFF00D7C9),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  description,
                  style: const TextStyle(
                    color: Colors.white60,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          const Icon(
            Icons.arrow_forward_ios,
            size: 16,
            color: Colors.white54,
          ),
        ],
      ),
    );
  }
}

// Records tab

class RecordsPage extends StatelessWidget {
  const RecordsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text(
          'Your records',
          style: TextStyle(
            fontSize: 23,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Business entries will be organised here.',
          style: TextStyle(color: Colors.white70),
        ),
        const SizedBox(height: 24),
        Container(
          padding: const EdgeInsets.all(30),
          decoration: BoxDecoration(
            color: const Color(0xFF111D30),
            borderRadius: BorderRadius.circular(16),
          ),
          child: const Column(
            children: [
              Icon(
                Icons.folder_open,
                size: 45,
                color: Color(0xFF00D7C9),
              ),
              SizedBox(height: 14),
              Text(
                'No records yet',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 17,
                ),
              ),
              SizedBox(height: 6),
              Text(
                'Your saved business records will appear here.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white60),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// Reports tab

class ReportsPage extends StatelessWidget {
  const ReportsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text(
          'Business reports',
          style: TextStyle(
            fontSize: 23,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Understand your business performance.',
          style: TextStyle(color: Colors.white70),
        ),
        const SizedBox(height: 24),
        const OverviewCard(
          title: 'Total sales',
          value: '₹ 0.00',
          icon: Icons.trending_up,
          color: Color(0xFF00D7C9),
        ),
        const SizedBox(height: 12),
        const OverviewCard(
          title: 'Total expenses',
          value: '₹ 0.00',
          icon: Icons.trending_down,
          color: Color(0xFFFFA44A),
        ),
        const SizedBox(height: 12),
        const OverviewCard(
          title: 'Net balance',
          value: '₹ 0.00',
          icon: Icons.account_balance_wallet_outlined,
          color: Color(0xFF078BFA),
        ),
        const SizedBox(height: 18),
        const Text(
          'Reports will become meaningful once you add business records.',
          style: TextStyle(color: Colors.white54),
        ),
      ],
    );
  }
}

// Settings tab

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text(
          'Settings',
          style: TextStyle(
            fontSize: 23,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Manage your ESVRO Snap application.',
          style: TextStyle(color: Colors.white70),
        ),
        const SizedBox(height: 24),

        const SettingsOption(
          icon: Icons.store_outlined,
          title: 'Business profile',
          description: 'Business name and details',
        ),
        const SettingsOption(
          icon: Icons.cloud_outlined,
          title: 'Sync and backup',
          description: 'Manage data synchronisation',
        ),
        const SettingsOption(
          icon: Icons.security_outlined,
          title: 'Security',
          description: 'Privacy and application security',
        ),
        const SettingsOption(
          icon: Icons.history,
          title: 'Audit history',
          description: 'Review changes to your records',
        ),
        const SettingsOption(
          icon: Icons.info_outline,
          title: 'About ESVRO Snap',
          description: 'Application information',
        ),
      ],
    );
  }
}

class SettingsOption extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const SettingsOption({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(vertical: 6),
      leading: Icon(
        icon,
        color: const Color(0xFF00D7C9),
        size: 26,
      ),
      title: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.w600),
      ),
      subtitle: Text(
        description,
        style: const TextStyle(color: Colors.white54),
      ),
      trailing: const Icon(
        Icons.chevron_right,
        color: Colors.white54,
      ),
    );
  }
}