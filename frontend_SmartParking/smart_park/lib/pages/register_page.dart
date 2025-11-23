import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:smart_park/pages/create_account_page.dart';
import 'package:smart_park/pages/login_page.dart';
import 'package:smart_park/pages/welcome.dart';

class PremiumSignUpPage extends StatefulWidget {
  const PremiumSignUpPage({super.key});

  @override
  State<PremiumSignUpPage> createState() => _PremiumSignUpPageState();
}

class _PremiumSignUpPageState extends State<PremiumSignUpPage>
    with SingleTickerProviderStateMixin {

  late AnimationController _controller;

  late Animation<double> _fadeImage;
  late Animation<Offset> _slideImage;

  late Animation<double> _fadeCard;
  late Animation<Offset> _slideCard;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(milliseconds: 1100),
      vsync: this,
    );

    /// IMAGE ANIMATION
    _fadeImage = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.40, curve: Curves.easeOut),
      ),
    );

    _slideImage = Tween<Offset>(
      begin: const Offset(0, -0.15),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.40, curve: Curves.easeOutCubic),
      ),
    );

    /// CARD ANIMATION
    _fadeCard = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.30, 1, curve: Curves.easeOut),
      ),
    );

    _slideCard = Tween<Offset>(
      begin: const Offset(0, 0.25),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.30, 1, curve: Curves.easeOutCubic),
      ),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [

          /// ========= TOP IMAGE WITH SLIDE + FADE =========
          FadeTransition(
            opacity: _fadeImage,
            child: SlideTransition(
              position: _slideImage,
              child: SizedBox(
                height: MediaQuery.of(context).size.height * 0.40,
                width: double.infinity,
                child: Stack(
                  children: [
                    ClipRRect(
                      borderRadius: const BorderRadius.only(
                        bottomLeft: Radius.circular(45),
                        bottomRight: Radius.circular(45),
                      ),
                      child: Image.asset(
                        "assets/parking_bg.jpg",
                        fit: BoxFit.cover,
                        width: double.infinity,
                      ),
                    ),

                    Container(
                      decoration: BoxDecoration(
                        borderRadius: const BorderRadius.only(
                          bottomLeft: Radius.circular(45),
                          bottomRight: Radius.circular(45),
                        ),
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.black.withOpacity(0.0),
                            Colors.black.withOpacity(0.45),
                          ],
                        ),
                      ),
                    ),

                    /// SMALL PREMIUM BACK BUTTON
                    SafeArea(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 15, vertical: 10),
                        child: GestureDetector(
                          onTap: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => const WelcomePage()),
                            );
                          },
                          child: Container(
                            height: 38,
                            width: 38,
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.88),
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  blurRadius: 10,
                                  spreadRadius: 1,
                                  color: Colors.black.withOpacity(0.15),
                                ),
                              ],
                            ),
                            child: const Icon(
                              Icons.arrow_back_rounded,
                              size: 20,
                              color: Colors.black87,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          /// ========= BOTTOM CARD WITH ANIMATION =========
          Align(
            alignment: Alignment.bottomCenter,
            child: FadeTransition(
              opacity: _fadeCard,
              child: SlideTransition(
                position: _slideCard,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 500),
                  curve: Curves.easeOutCubic,
                  height: MediaQuery.of(context).size.height * 0.67,
                  width: double.infinity,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 28, vertical: 32),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius:
                        BorderRadius.vertical(top: Radius.circular(45)),
                    boxShadow: [
                      BoxShadow(
                        blurRadius: 25,
                        color: Colors.black12,
                        offset: Offset(0, -5),
                      )
                    ],
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      /// TITLE
                      Text(
                        "Create Your Account",
                        style: GoogleFonts.poppins(
                          fontSize: 23,
                          fontWeight: FontWeight.w700,
                        ),
                      ),

                      const SizedBox(height: 6),

                      Text(
                        "Join Smart Parking and get your spot easily",
                        style: GoogleFonts.poppins(
                          fontSize: 13.5,
                          color: Colors.grey[600],
                        ),
                      ),

                      const SizedBox(height: 30),

                      /// SOCIAL BUTTONS
                      _socialButton(
                        icon: "assets/icons/google.png",
                        label: "Continue with Google",
                      ),

                      const SizedBox(height: 14),

                      _socialButton(
                        icon: "assets/icons/apple.png",
                        label: "Continue with Apple",
                      ),

                      const SizedBox(height: 25),

                      Row(
                        children: [
                          Expanded(child: Divider(color: Colors.grey[400])),
                          const SizedBox(width: 8),
                          const Text("or"),
                          const SizedBox(width: 8),
                          Expanded(child: Divider(color: Colors.grey[400])),
                        ],
                      ),

                      const SizedBox(height: 25),

                      /// CREATE ACCOUNT BUTTON
                      SizedBox(
                        width: double.infinity,
                        height: 55,
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => const CreateAccountPage()),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            padding: EdgeInsets.zero,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(40),
                            ),
                            backgroundColor: Colors.transparent,
                            shadowColor: Colors.transparent,
                          ),
                          child: Ink(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(40),
                              gradient: const LinearGradient(
                                colors: [
                                  Color(0xFF3242AA),
                                  Color(0xFF02074A),
                                ],
                              ),
                            ),
                            child: Center(
                              child: Text(
                                "Create Account",
                                style: GoogleFonts.poppins(
                                  fontSize: 16.5,
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),

                      const Spacer(),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Already a member? ",
                            style: GoogleFonts.poppins(fontSize: 13.5),
                          ),
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (_) => const LoginPage()),
                              );
                            },
                            child: Text(
                              "Log In",
                              style: GoogleFonts.poppins(
                                color: Color(0xFF043FA7),
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// SOCIAL BUTTON
  Widget _socialButton({required String icon, required String label}) {
    return Container(
      height: 55,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black12),
        borderRadius: BorderRadius.circular(40),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            blurRadius: 12,
            color: Colors.black.withOpacity(0.05),
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(icon, height: 22),
          const SizedBox(width: 12),
          Text(label,
              style: GoogleFonts.poppins(
                fontSize: 15,
              )),
        ],
      ),
    );
  }
}
