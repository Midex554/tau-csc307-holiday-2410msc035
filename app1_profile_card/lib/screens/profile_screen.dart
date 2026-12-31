import 'package:flutter/material.dart';
import '../models/student.dart';
import '../widgets/contact_tile.dart';

class ProfileScreen extends StatelessWidget {
  final bool isDark;
  final VoidCallback onToggleTheme;

  const ProfileScreen({
    super.key,
    required this.isDark,
    required this.onToggleTheme,
  });

  static const Student student = Student(
    name: 'Olorunshola Olamide Isaiah',
    matricNo: '24/10MSC035',
    department: 'Computer Science',
    level: '300 Level',
    bio: 'Computer Science student passionate about building mobile and '
        'web apps and solving real life problems to make the world easier '
        'for people to live in. Currently learning Flutter.',
    contacts: [
      Contact(
        icon: Icons.email,
        label: 'Email',
        value: 'olorunshola.olamide@st.tau.edu.ng',
      ),
      Contact(
        icon: Icons.phone,
        label: 'Phone',
        value: '+234 905 844 1119',
      ),
      Contact(
        icon: Icons.code,
        label: 'GitHub',
        value: 'github.com/Midex554',
      ),
    ],
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        foregroundColor: Colors.white,
        title: const Text(
          'Student Digital ID',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF0A3FBF), Color(0xFF1E6FFF)],
            ),
          ),
        ),
        actions: [
          Icon(
            isDark ? Icons.dark_mode : Icons.light_mode,
            color: Colors.white,
          ),
          Switch(
            value: isDark,
            activeColor: Colors.white,
            onChanged: (_) => onToggleTheme(),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final wide = constraints.maxWidth > 700;
            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 900),
                  child: wide
                      ? Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(width: 280, child: _header(context)),
                      const SizedBox(width: 24),
                      Expanded(child: _details(context)),
                    ],
                  )
                      : Column(
                    children: [
                      _header(context),
                      const SizedBox(height: 24),
                      _details(context),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _header(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF4DA3FF), Color(0xFF1E6FFF), Color(0xFF0A3FBF)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: const [
          BoxShadow(
            color: Color(0x661E6FFF),
            blurRadius: 24,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(4),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [Colors.white, Color(0xFFBFDFFF)],
              ),
              boxShadow: [
                BoxShadow(color: Color(0x99FFFFFF), blurRadius: 20),
              ],
            ),
            child: ClipOval(
              child: Image.asset(
                'assets/images/WhatsApp Image 2026-12-31 at 12.48.46 AM.jpeg',
                width: 104,
                height: 104,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => CircleAvatar(
                  radius: 52,
                  backgroundColor: const Color(0xFF0A3FBF),
                  child: Text(
                    student.initials,
                    style: const TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            student.name,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white24,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white54),
            ),
            child: Text(
              student.matricNo,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _details(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Column(
              children: [
                ContactTile(
                  contact: Contact(
                    icon: Icons.school,
                    label: 'Department',
                    value: student.department,
                  ),
                ),
                ContactTile(
                  contact: Contact(
                    icon: Icons.stairs,
                    label: 'Level',
                    value: student.level,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('About', style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 8),
                Text(student.bio),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(
                    'Contact',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                ...student.contacts.map((c) => ContactTile(contact: c)),
              ],
            ),
          ),
        ),
      ],
    );
  }
}