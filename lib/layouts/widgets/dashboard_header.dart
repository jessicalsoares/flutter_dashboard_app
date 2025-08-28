import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Cabeçalho do Dashboard
/// exibe uma mensagem de boas-vindas, nome do usuário e um botão de logout.
class DashboardHeader extends StatelessWidget {
  final String userName;

  /// Callback chamado quando o usuário clicar no botão de logout
  final VoidCallback onLogoutPressed;

  const DashboardHeader({
    super.key,
    required this.userName,
    required this.onLogoutPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Welcome, $userName!",
                  style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
                ),
                const SizedBox(height: 4),
                Text(
                  "You are successfully logged in.",
                  style: GoogleFonts.poppins(fontSize: 16, color: Colors.white.withOpacity(0.8)),
                ),
              ],
            ),
          ),
          Container(
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: IconButton(
              onPressed: onLogoutPressed,
              icon: const Icon(Icons.logout, color: Colors.white),
              tooltip: 'Logout',
            ),
          ),
        ],
      ),
    );
  }
}
