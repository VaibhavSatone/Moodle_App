import 'package:flutter/material.dart';

class MoreScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      body: ListView(
        children: [
          _buildListTile(Icons.show_chart_rounded, "Site subscription"),
          _buildListTile(Icons.search, "Global search"),
          _buildListTile(Icons.calendar_today_outlined, "Calendar"),
          _buildListTile(Icons.article_outlined, "Site blog"),
          _buildListTile(Icons.label_outline, "Tags"),
          _buildListTile(Icons.qr_code_scanner, "Scan QR code"),
          Divider(),
          _buildListTile(Icons.settings_outlined, "App settings"),
        ],
      ),
    );
  }

  Widget _buildListTile(IconData icon, String title) {
    return ListTile(
      leading: Icon(icon, color: Colors.black87),
      title: Text(title, style: TextStyle(fontSize: 16)),
      trailing: Icon(Icons.chevron_right),
      onTap: () {
        // TODO: Add navigation or actions
      },
    );
  }
}
