import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import 'profile_screen.dart';
import 'dart:async';

class SidebarScreen extends StatefulWidget {
  final String userName;
  final VoidCallback onProfile;
  final VoidCallback onResetPassword;
  final VoidCallback onLogout;

  const SidebarScreen({
    Key? key,
    required this.userName,
    required this.onProfile,
    required this.onResetPassword,
    required this.onLogout,
  }) : super(key: key);

  @override
  State<SidebarScreen> createState() => _SidebarScreenState();
}

class _SidebarScreenState extends State<SidebarScreen> {
  String _greeting = '';

  @override
  void initState() {
    super.initState();
    _updateGreeting();
  }

  void _updateGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) {
      _greeting = 'Good Morning';
    } else if (hour < 17) {
      _greeting = 'Good Afternoon';
    } else {
      _greeting = 'Good Evening';
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    const darkBlue = Color(0xFF007AFF);
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        systemNavigationBarColor: Colors.transparent,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        extendBody: true,
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          automaticallyImplyLeading: false,
          title: const SizedBox.shrink(),
          actions: [
            IconButton(
              icon: const Icon(Icons.close, color: Colors.black, size: 28),
              onPressed: () => Navigator.of(context).pop(),
            ),
          ],
        ),
        body: SafeArea(
          bottom: true,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Top content
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            color: const Color(0xFFF3F3F3),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: const EdgeInsets.all(12),
                          child: const Icon(Icons.person, color: Color(0xFF007AFF), size: 32),
                        ),
                        const SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            widget.userName.isEmpty || widget.userName == 'Loading...'
                              ? Row(
                                  children: [
                                    SizedBox(
                                      width: 18,
                                      height: 18,
                                      child: CircularProgressIndicator(strokeWidth: 2),
                                    ),
                                    SizedBox(width: 8),
                                    Text('Loading...', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 18, color: Color(0xFF007AFF))),
                                  ],
                                )
                              : Text(
                                  'Hi, ${widget.userName.isNotEmpty ? widget.userName[0].toUpperCase() + widget.userName.substring(1) : widget.userName}',
                                  style: GoogleFonts.poppins(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18,
                                    color: Color(0xFF007AFF),
                                  ),
                                ),
                            const SizedBox(height: 2),
                            Text(
                              _greeting,
                              style: GoogleFonts.poppins(
                                color: Colors.black54,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    const Divider(),
                    ListTile(
                      leading: const Icon(Icons.person, color: Color(0xFF007AFF)),
                      title: Text
                      ('Profile', 
                      style: GoogleFonts.poppins(
                      color: Color(0xFF007AFF), fontSize: 16
                      )
                    ),
                      onTap: widget.onProfile,
                      contentPadding: EdgeInsets.zero,
                    ),
              
                    const SizedBox(height: 4),
                    ListTile(
                      leading: const Icon(Icons.logout, color:Color(0xFF007AFF)),
                      title: Text(
                            'Logout',
                             style: GoogleFonts.poppins(
                             color: Color(0xFF007AFF),
                            fontSize: 16,
                    ),
      ),
                      onTap: widget.onLogout,
                      contentPadding: EdgeInsets.zero,
                    ),
                  ],
                ),
                // Bottom app version text
                SafeArea(
                  top: false,
                  left: false,
                  right: false,
                  bottom: true,
                  child: Center(
                    child: Text(
                      'App Version - V2.00',
                      style: GoogleFonts.poppins(color: Colors.black54, fontSize: 13),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
} 