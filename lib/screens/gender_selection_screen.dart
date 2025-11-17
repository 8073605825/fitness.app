import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';

/// Gender Selection screen
/// 
/// Features:
/// - Header with back button
/// - "What's Your Gender" title
/// - Purple band with description text
/// - Two gender selection options (Male/Female)
/// - Continue button at bottom
/// - Dark mode support
/// - Responsive design
class GenderSelectionScreen extends StatefulWidget {
  const GenderSelectionScreen({super.key});

  @override
  State<GenderSelectionScreen> createState() => _GenderSelectionScreenState();
}

class _GenderSelectionScreenState extends State<GenderSelectionScreen> {
  String? _selectedGender; // 'male' or 'female'

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: AppColors.backgroundDarkFitness,
      body: SafeArea(
        child: Column(
          children: [
            // Header with back button
            _HeaderSection(),

            // Main content - single page without scrolling
            Expanded(
              child: Column(
                children: [
                  // Title and purple band
                  Flexible(
                    child: _TitleSection(),
                  ),

                  // Gender selection options
                  Flexible(
                    flex: 2,
                    child: _GenderSelectionSection(
                      selectedGender: _selectedGender,
                      onGenderSelected: (gender) {
                        setState(() {
                          _selectedGender = gender;
                        });
                      },
                    ),
                  ),
                ],
              ),
            ),

            // Continue button at bottom
            _ContinueButton(
              isDarkMode: isDarkMode,
              isEnabled: _selectedGender != null,
              onContinue: () {
                if (_selectedGender != null) {
                  // Navigate to age selection screen
                  Navigator.pushNamed(context, '/age-selection');
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}

/// Header section with back button
class _HeaderSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Align(
        alignment: Alignment.topLeft,
        child: InkWell(
          onTap: () {
            Navigator.pop(context);
          },
          borderRadius: BorderRadius.circular(8.0),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '<',
                  style: GoogleFonts.poppins(
                    fontSize: 24.0,
                    fontWeight: FontWeight.w700,
                    color: AppColors.accent, // Yellow arrow
                  ),
                ),
                const SizedBox(width: 4.0),
                Text(
                  'Back',
                  style: GoogleFonts.poppins(
                    fontSize: 16.0,
                    fontWeight: FontWeight.w500,
                    color: AppColors.backButtonBlue, // Blue text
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

/// Title section with title and purple band
class _TitleSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Title
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          child: Text(
            'What\'s Your Gender',
            style: GoogleFonts.inter(
              fontSize: 28.0, // Slightly reduced for single page
              fontWeight: FontWeight.w700, // Bold
              color: Colors.white,
              height: 1.2,
            ),
            textAlign: TextAlign.center,
          ),
        ),

        // Purple band with description
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          decoration: const BoxDecoration(
            color: AppColors.primaryFitness, // Purple (#6A3DE8)
          ),
          child: Text(
            'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
            style: GoogleFonts.inter(
              fontSize: 13.0, // Slightly reduced
              fontWeight: FontWeight.w400,
              color: Colors.white,
              height: 1.4,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }
}

/// Gender selection section with Male and Female options
class _GenderSelectionSection extends StatelessWidget {
  final String? selectedGender;
  final void Function(String) onGenderSelected;

  const _GenderSelectionSection({
    required this.selectedGender,
    required this.onGenderSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32.0, vertical: 20.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Male option
          _GenderOption(
            label: 'Male',
            isSelected: selectedGender == 'male',
            isMale: true,
            onTap: () => onGenderSelected('male'),
          ),

          const SizedBox(height: 24.0), // Reduced spacing

          // Female option
          _GenderOption(
            label: 'Female',
            isSelected: selectedGender == 'female',
            isMale: false,
            onTap: () => onGenderSelected('female'),
          ),
        ],
      ),
    );
  }
}

/// Individual gender option widget
class _GenderOption extends StatelessWidget {
  final String label;
  final bool isSelected;
  final bool isMale;
  final VoidCallback onTap;

  const _GenderOption({
    required this.label,
    required this.isSelected,
    required this.isMale,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(100.0),
      child: Column(
        children: [
          // Circular button
          Container(
            width: 130.0, // Slightly reduced for single page
            height: 130.0,
            decoration: BoxDecoration(
              color: isMale
                  ? AppColors.genderSelectedMale // Always dark gray for male
                  : (isSelected
                      ? AppColors.genderSelectedFemale // Lime green when female selected
                      : AppColors.genderSelectedMale), // Dark gray when female not selected
              shape: BoxShape.circle,
              border: Border.all(
                color: (isMale || !isSelected)
                    ? AppColors.genderBorderMale // White border for male or unselected female
                    : Colors.transparent, // No border when female selected
                width: 2.0,
              ),
            ),
            child: Center(
              child: _GenderIcon(isMale: isMale, isSelected: isSelected),
            ),
          ),

          const SizedBox(height: 10.0), // Reduced spacing

          // Label text
          Text(
            label,
            style: GoogleFonts.inter(
              fontSize: 16.0, // Slightly reduced
              fontWeight: FontWeight.w500,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}

/// Gender icon widget (male or female symbol)
class _GenderIcon extends StatelessWidget {
  final bool isMale;
  final bool isSelected;

  const _GenderIcon({
    required this.isMale,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 55.0, // Slightly reduced
      height: 55.0,
      child: CustomPaint(
        painter: isMale 
            ? _MaleIconPainter(isSelected: isSelected)
            : _FemaleIconPainter(isSelected: isSelected),
      ),
    );
  }
}

/// Custom painter for male gender symbol (simplified circle with arrow)
class _MaleIconPainter extends CustomPainter {
  final bool isSelected;

  const _MaleIconPainter({required this.isSelected});

  @override
  void paint(Canvas canvas, Size size) {
    // Use blue when selected, white when not selected
    final iconColor = isSelected 
        ? const Color(0xFF007BFF) // Blue when selected
        : Colors.white; // White when not selected

    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..color = iconColor
      ..strokeWidth = 3.5
      ..strokeCap = StrokeCap.round;

    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width * 0.2; // Larger circle

    // Draw circle
    canvas.drawCircle(center, radius, paint);

    // Draw arrow pointing diagonally up and right (more prominent)
    final arrowLength = size.width * 0.3;
    final arrowStart = Offset(
      center.dx + radius * 0.6,
      center.dy - radius * 0.6,
    );
    final arrowEnd = Offset(
      arrowStart.dx + arrowLength * 0.7,
      arrowStart.dy - arrowLength * 0.7,
    );

    // Draw arrow line
    canvas.drawLine(arrowStart, arrowEnd, paint);

    // Draw arrow head (triangular)
    final arrowHeadSize = size.width * 0.1;
    final path = Path()
      ..moveTo(arrowEnd.dx, arrowEnd.dy)
      ..lineTo(arrowEnd.dx - arrowHeadSize * 0.8, arrowEnd.dy + arrowHeadSize * 0.4)
      ..lineTo(arrowEnd.dx - arrowHeadSize * 0.4, arrowEnd.dy + arrowHeadSize * 0.8)
      ..close();
    canvas.drawPath(path, paint..style = PaintingStyle.fill..color = iconColor);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Custom painter for female gender symbol (simplified circle with cross)
class _FemaleIconPainter extends CustomPainter {
  final bool isSelected;

  const _FemaleIconPainter({required this.isSelected});

  @override
  void paint(Canvas canvas, Size size) {
    // Use pink when selected, white when not selected
    final iconColor = isSelected 
        ? const Color(0xFFFF69B4) // Pink when selected
        : Colors.white; // White when not selected

    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..color = iconColor
      ..strokeWidth = 3.5
      ..strokeCap = StrokeCap.round;

    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width * 0.2; // Larger circle

    // Draw circle
    canvas.drawCircle(center, radius, paint);

    // Draw cross below circle (more prominent)
    final lineLength = size.width * 0.18;
    final crossY = center.dy + radius + lineLength * 0.3;
    
    // Vertical line (downward from circle)
    canvas.drawLine(
      Offset(center.dx, center.dy + radius),
      Offset(center.dx, crossY + lineLength * 0.6),
      paint,
    );

    // Horizontal line (crossbar)
    canvas.drawLine(
      Offset(center.dx - lineLength, crossY),
      Offset(center.dx + lineLength, crossY),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Continue button at bottom
class _ContinueButton extends StatelessWidget {
  final bool isDarkMode;
  final bool isEnabled;
  final VoidCallback onContinue;

  const _ContinueButton({
    required this.isDarkMode,
    required this.isEnabled,
    required this.onContinue,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(24.0, 16.0, 24.0, 24.0), // Reduced top padding
      decoration: BoxDecoration(
        color: AppColors.backgroundDarkFitness,
      ),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: isEnabled ? onContinue : null,
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 16.0),
            backgroundColor: isEnabled
                ? AppColors.buttonDarkFitness // Dark gray
                : AppColors.buttonDarkFitness.withOpacity(0.5),
            side: BorderSide(
              color: AppColors.genderBorderMale, // White border
              width: 1.0,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30.0),
            ),
            elevation: 0,
          ),
          child: Text(
            'Continue',
            style: GoogleFonts.inter(
              fontSize: 16.0,
              fontWeight: FontWeight.w600,
              color: isEnabled ? Colors.white : Colors.white.withOpacity(0.5),
            ),
          ),
        ),
      ),
    );
  }
}

