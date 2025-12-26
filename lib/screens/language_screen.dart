import 'dart:async';
import 'package:flutter/material.dart';

class LanguageScreen extends StatefulWidget {
  const LanguageScreen({super.key});

  @override
  State<LanguageScreen> createState() => _LanguageScreenState();
}

class _LanguageScreenState extends State<LanguageScreen>
    with SingleTickerProviderStateMixin {
  String? selectedLanguage;

  // Frog animation
  late AnimationController _frogController;
  late Animation<Offset> _frogSlide;

  // Speech typing animation
  String fullText = "Choose a language to begin your journey!";
  String displayedText = "";
  int textIndex = 0;
  Timer? _typingTimer;

  final List<String> languages = [
    'हिन्दी',
    'English',
    'मराठी',
    'தமிழ்',
    'اردو',
    'తెలుగు',
    'ಕನ್ನಡ',
    'മലയാളം',
    'English(IN)',
  ];

  @override
  void initState() {
    super.initState();

    // 🐸 Slow frog slide animation
    _frogController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );

    _frogSlide = Tween<Offset>(
      begin: const Offset(-1.2, 0),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _frogController,
        curve: Curves.easeInOutCubic,
      ),
    );

    _frogController.forward().whenComplete(() {
      _startTypingAnimation();
    });
  }

  void _startTypingAnimation() {
    _typingTimer?.cancel();
    textIndex = 0;
    displayedText = "";

    _typingTimer =
        Timer.periodic(const Duration(milliseconds: 80), (timer) {
          if (textIndex < fullText.length) {
            setState(() {
              displayedText += fullText[textIndex];
              textIndex++;
            });
          } else {
            timer.cancel();
          }
        });
  }

  void _updateSpeechText(String language) {
    fullText = "Great choice! Let's learn $language 🚀";
    _startTypingAnimation();
  }

  @override
  void dispose() {
    _frogController.dispose();
    _typingTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF081C2E),
              Color(0xFF0B2A44),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Stack(
            children: [
              // 🔙 BACK BUTTON
              Positioned(
                top: 8,
                left: 8,
                child: IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ),

              // MAIN CONTENT
              Column(
                children: [
                  const SizedBox(height: 48),

                  // 🌐 Language Grid
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: languages.length,
                      gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        mainAxisSpacing: 12,
                        crossAxisSpacing: 12,
                        childAspectRatio: 2.4,
                      ),
                      itemBuilder: (context, index) {
                        final lang = languages[index];
                        final isSelected = lang == selectedLanguage;

                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedLanguage = lang;
                            });
                            _updateSpeechText(lang);
                          },
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? Colors.white.withOpacity(0.15)
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              lang,
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: isSelected
                                    ? FontWeight.bold
                                    : FontWeight.normal,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: 32),

                  // 🐸 Frog slide-in
                  SlideTransition(
                    position: _frogSlide,
                    child: Image.asset(
                      'assets/images/frog_1.png',
                      height: 140,
                    ),
                  ),

                  const SizedBox(height: 16),

                  // 💬 Speech bubble
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 12),
                    margin: const EdgeInsets.symmetric(horizontal: 40),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(
                      displayedText,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.black87,
                        fontSize: 14,
                      ),
                    ),
                  ),

                  const Spacer(),

                  // ▶ CONTINUE BUTTON
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 24, vertical: 20),
                    child: SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton(
                        onPressed: selectedLanguage == null ? null : () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF1EC6A7),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(24),
                          ),
                        ),
                        child: const Text(
                          'Continue',
                          style: TextStyle(fontSize: 16),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}