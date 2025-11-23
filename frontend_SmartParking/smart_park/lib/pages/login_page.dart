import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:smart_park/api/api_service.dart';
import 'package:smart_park/models/user.dart';
import 'package:smart_park/pages/dashboard.dart';
import 'package:smart_park/pages/register_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _fadeHeader;
  late final Animation<Offset> _slideHeader;
  late final Animation<double> _fadeInputs;
  late final Animation<Offset> _slideInputs;
  late final Animation<double> _fadeButton;
  late final Animation<double> _fadeSocial;

  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _loading = false;
  bool _obscurePassword = true;

  final ApiService apiService = ApiService();

  @override
  void initState() {
    super.initState();

    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1300),
    );

    _fadeHeader = CurvedAnimation(
      parent: _ctrl,
      curve: const Interval(0.0, 0.25, curve: Curves.easeOut),
    );

    _slideHeader = Tween<Offset>(begin: const Offset(0, 0.12), end: Offset.zero)
        .animate(CurvedAnimation(
      parent: _ctrl,
      curve: const Interval(0.0, 0.25, curve: Curves.easeOut),
    ));

    _fadeInputs = CurvedAnimation(
      parent: _ctrl,
      curve: const Interval(0.25, 0.60, curve: Curves.easeOut),
    );

    _slideInputs = Tween<Offset>(begin: const Offset(0, 0.10), end: Offset.zero)
        .animate(CurvedAnimation(
      parent: _ctrl,
      curve: const Interval(0.25, 0.60, curve: Curves.easeOut),
    ));

    _fadeButton = CurvedAnimation(
      parent: _ctrl,
      curve: const Interval(0.60, 0.85, curve: Curves.easeOut),
    );

    _fadeSocial = CurvedAnimation(
      parent: _ctrl,
      curve: const Interval(0.80, 1.0, curve: Curves.easeOut),
    );

    _ctrl.forward();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _login() async {
  if (!_formKey.currentState!.validate()) return;

  setState(() => _loading = true);
  try {
    final user = await apiService.login(
      _emailController.text.trim(),
      _passwordController.text.trim(),
    );

    setState(() => _loading = false);

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => DashboardPage(
          apiService: apiService,
          userName: user.name,
          userEmail: user.email,
        ),
      ),
    );
  } catch (e) {
    setState(() => _loading = false);
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(e.toString())));
  }
}


  Widget _premiumInput({
    required IconData icon,
    required String hint,
    bool obscure = false,
    TextEditingController? controller,
    IconData? suffixIcon,
    VoidCallback? onSuffixTap,
    String? Function(String?)? validator,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 14,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.grey[700]),
          const SizedBox(width: 12),
          Expanded(
            child: TextFormField(
              controller: controller,
              obscureText: obscure,
              validator: validator,
              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: hint,
                hintStyle: GoogleFonts.poppins(color: Colors.grey),
              ),
            ),
          ),
          if (suffixIcon != null)
            GestureDetector(onTap: onSuffixTap, child: Icon(suffixIcon, color: Colors.grey[600])),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const gradientStart = Color(0xFF3242AA);
    const gradientEnd = Color(0xFF02074A);

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              children: [
                // ---------------- HEADER ----------------
                SizedBox(
                  height: 240,
                  child: Stack(
                    children: [
                      Container(
                        height: 240,
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            colors: [gradientStart, gradientEnd],
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                          ),
                        ),
                      ),
                      Container(
                        height: 240,
                        decoration: const BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage("assets/parking_bg.jpg"),
                            fit: BoxFit.cover,
                            opacity: 0.20,
                          ),
                        ),
                      ),
                      SafeArea(
                        child: Padding(
                          padding: const EdgeInsets.only(left: 14, top: 10),
                          child: GestureDetector(
                            onTap: () => Navigator.pop(context),
                            child: Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.95),
                                shape: BoxShape.circle,
                                boxShadow: const [
                                  BoxShadow(
                                    color: Colors.black26,
                                    blurRadius: 12,
                                    offset: Offset(0, 4),
                                  )
                                ],
                              ),
                              child: const Icon(Icons.arrow_back, size: 18, color: Colors.black),
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 28,
                        left: 20,
                        child: SlideTransition(
                          position: _slideHeader,
                          child: FadeTransition(
                            opacity: _fadeHeader,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Welcome Back",
                                  style: GoogleFonts.poppins(
                                    color: Colors.white,
                                    fontSize: 29,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  "Login to continue your journey",
                                  style: GoogleFonts.poppins(color: Colors.white70, fontSize: 14),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 28),
                // ---------------- INPUT FIELDS ----------------
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: SlideTransition(
                    position: _slideInputs,
                    child: FadeTransition(
                      opacity: _fadeInputs,
                      child: Form(
                        key: _formKey,
                        child: Column(
                          children: [
                            _premiumInput(
                              icon: Icons.email_outlined,
                              hint: "Email Address",
                              controller: _emailController,
                              validator: (v) {
                                if (v == null || v.isEmpty) return "Enter your email";
                                final regex = RegExp(r"^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$");
                                if (!regex.hasMatch(v)) return "Enter a valid email";
                                return null;
                              },
                            ),
                            const SizedBox(height: 18),
                            _premiumInput(
                              icon: Icons.lock_outline,
                              hint: "Password",
                              obscure: _obscurePassword,
                              controller: _passwordController,
                              validator: (v) {
                                if (v == null || v.length < 6) return "Password must be 6+ chars";
                                return null;
                              },
                              suffixIcon: _obscurePassword
                                  ? Icons.visibility_outlined
                                  : Icons.visibility_off_outlined,
                              onSuffixTap: () => setState(() => _obscurePassword = !_obscurePassword),
                            ),
                            const SizedBox(height: 12),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Checkbox(value: true, onChanged: (v) {}),
                                    Text("Remember me", style: GoogleFonts.poppins(fontSize: 13)),
                                  ],
                                ),
                                Text("Forgot password?",
                                    style: GoogleFonts.poppins(
                                        fontSize: 13, color: gradientEnd, fontWeight: FontWeight.w600)),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                // ---------------- LOGIN BUTTON ----------------
                FadeTransition(
                  opacity: _fadeButton,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: SizedBox(
                      height: 56,
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _loading ? null : _login,
                        style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.zero,
                          backgroundColor: Colors.transparent,
                          shadowColor: Colors.transparent,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(36),
                          ),
                        ),
                        child: Ink(
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(colors: [gradientStart, gradientEnd]),
                            borderRadius: BorderRadius.circular(36),
                            boxShadow: const [
                              BoxShadow(
                                color: Colors.black26,
                                blurRadius: 14,
                                offset: Offset(0, 6),
                              )
                            ],
                          ),
                          child: Center(
                            child: _loading
                                ? const CircularProgressIndicator(color: Colors.white)
                                : Text(
                                    "Log In",
                                    style: GoogleFonts.poppins(
                                        color: Colors.white, fontSize: 17, fontWeight: FontWeight.w700),
                                  ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 22),
                // ---------------- CREATE ACCOUNT ----------------
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Not registered yet? ", style: GoogleFonts.poppins(fontSize: 14)),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const PremiumSignUpPage()),
                        );
                      },
                      child: Text(
                        "Create Account",
                        style: GoogleFonts.poppins(
                            fontSize: 14, color: gradientEnd, fontWeight: FontWeight.w700),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 36),
              ],
            ),
          ),
          if (_loading)
            Container(
              color: Colors.black26,
              child: const Center(child: CircularProgressIndicator(color: Colors.white)),
            ),
        ],
      ),
    );
  }
}
