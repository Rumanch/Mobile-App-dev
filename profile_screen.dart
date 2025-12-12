import 'package:flutter/material.dart';
import 'package:mad_project/screens/edit_profile_screen.dart';
import 'package:mad_project/services/auth_service.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = AuthService().currentUser;
    final String userEmail = user?.email ?? 'Guest';
    final String userName = user?.displayName ?? userEmail.split('@')[0];

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Profile'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const EditProfileScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 60,
              backgroundImage: NetworkImage(
                'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?auto=format&fit=crop&w=500&q=60',
              ),
            ),
            const SizedBox(height: 20),
            Text(
              userName,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            Text(
              userEmail,
              style: const TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 30),
            _buildProfileItem(Icons.shopping_bag_outlined, 'My Orders', () {
              Navigator.pushNamed(context, '/orders');
            }),
            _buildProfileItem(Icons.favorite_border, 'Favorites', () {
              Navigator.pushNamed(context, '/favorites');
            }),
            _buildProfileItem(
              Icons.location_on_outlined,
              'Delivery Addresses',
              () {},
            ),
            _buildProfileItem(Icons.payment, 'Payment Methods', () {}),
            _buildProfileItem(Icons.settings_outlined, 'Settings', () {
              Navigator.pushNamed(context, '/settings');
            }),
            const SizedBox(height: 20),
            _buildProfileItem(Icons.logout, 'Log Out', () {
              AuthService().signOut();
              Navigator.of(context).pushReplacementNamed('/login');
            }, isDestructive: true),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileItem(
    IconData icon,
    String title,
    VoidCallback onTap, {
    bool isDestructive = false,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 15),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: isDestructive
                ? Colors.red.withOpacity(0.1)
                : Colors.blue.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: isDestructive ? Colors.red : Colors.blue),
        ),
        title: Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: isDestructive ? Colors.red : Colors.black87,
          ),
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 16,
          color: Colors.grey,
        ),
        onTap: onTap,
      ),
    );
  }
}
