import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';

/// Age Selection screen
/// 
/// Features:
/// - Header with back button
/// - "How Old Are You?" title
/// - Description text
/// - Large displayed age number
/// - Horizontal age picker carousel (2-110)
/// - Continue button at bottom
/// - Dark mode support
/// - Single page layout
class AgeSelectionScreen extends StatefulWidget {
  const AgeSelectionScreen({super.key});

  @override
  State<AgeSelectionScreen> createState() => _AgeSelectionScreenState();
}

class _AgeSelectionScreenState extends State<AgeSelectionScreen> {
  final ScrollController _scrollController = ScrollController();
  int _selectedAge = 28; // Default age
  final int _minAge = 2;
  final int _maxAge = 110;

  @override
  void initState() {
    super.initState();
    // Scroll to default age position after first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollToAge(_selectedAge);
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToAge(int age) {
    final index = age - _minAge;
    final itemWidth = 80.0; // Width of each age item
    final targetOffset = index * itemWidth - (MediaQuery.of(context).size.width / 2 - itemWidth / 2);
    
    _scrollController.animateTo(
      targetOffset.clamp(0.0, _scrollController.position.maxScrollExtent),
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }

  void _onAgeChanged(int age) {
    setState(() {
      _selectedAge = age;
    });
  }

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

            // Main content - single page
            Expanded(
              child: Column(
                children: [
                  // Title and description
                  Flexible(
                    child: _TitleSection(),
                  ),

                  // Large age display and carousel
                  Flexible(
                    flex: 2,
                    child: _AgePickerSection(
                      selectedAge: _selectedAge,
                      minAge: _minAge,
                      maxAge: _maxAge,
                      scrollController: _scrollController,
                      onAgeChanged: _onAgeChanged,
                    ),
                  ),
                ],
              ),
            ),

            // Continue button at bottom
            _ContinueButton(
              isDarkMode: isDarkMode,
          onContinue: () {
            // Navigate to weight selection screen
            Navigator.pushNamed(context, '/weight-selection');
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

/// Title section with title and description
class _TitleSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title
          Text(
            'How Old Are You?',
            style: GoogleFonts.inter(
              fontSize: 28.0,
              fontWeight: FontWeight.w700,
              color: Colors.white,
              height: 1.2,
            ),
            textAlign: TextAlign.left,
          ),

          const SizedBox(height: 16.0),

          // Description
          Text(
            'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
            style: GoogleFonts.inter(
              fontSize: 14.0,
              fontWeight: FontWeight.w400,
              color: Colors.white.withOpacity(0.7), // Light gray
              height: 1.5,
            ),
            textAlign: TextAlign.left,
          ),
        ],
      ),
    );
  }
}

/// Age picker section with large display and carousel
class _AgePickerSection extends StatefulWidget {
  final int selectedAge;
  final int minAge;
  final int maxAge;
  final ScrollController scrollController;
  final void Function(int) onAgeChanged;

  const _AgePickerSection({
    required this.selectedAge,
    required this.minAge,
    required this.maxAge,
    required this.scrollController,
    required this.onAgeChanged,
  });

  @override
  State<_AgePickerSection> createState() => _AgePickerSectionState();
}

class _AgePickerSectionState extends State<_AgePickerSection> {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Large age display
        Text(
          '${widget.selectedAge}',
          style: GoogleFonts.inter(
            fontSize: 80.0, // Very large bold number
            fontWeight: FontWeight.w700,
            color: Colors.white,
            height: 1.0,
          ),
        ),

        const SizedBox(height: 8.0),

        // Yellow-green upward pointing triangle indicator
        Icon(
          Icons.arrow_drop_up,
          color: AppColors.neonLime, // Bright yellow-green (#DFFF6B)
          size: 32.0,
        ),

        const SizedBox(height: 16.0),

        // Age picker carousel (purple section)
        Expanded(
          child: Container(
            width: double.infinity,
            decoration: const BoxDecoration(
              color: Color(0xFF9370DB), // Light purple
            ),
            child: _AgeCarousel(
              selectedAge: widget.selectedAge,
              minAge: widget.minAge,
              maxAge: widget.maxAge,
              scrollController: widget.scrollController,
              onAgeChanged: widget.onAgeChanged,
            ),
          ),
        ),
      ],
    );
  }
}

/// Horizontal age carousel widget
class _AgeCarousel extends StatefulWidget {
  final int selectedAge;
  final int minAge;
  final int maxAge;
  final ScrollController scrollController;
  final void Function(int) onAgeChanged;

  const _AgeCarousel({
    required this.selectedAge,
    required this.minAge,
    required this.maxAge,
    required this.scrollController,
    required this.onAgeChanged,
  });

  @override
  State<_AgeCarousel> createState() => _AgeCarouselState();
}

class _AgeCarouselState extends State<_AgeCarousel> {
  @override
  void initState() {
    super.initState();
    widget.scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    widget.scrollController.removeListener(_onScroll);
    super.dispose();
  }

  void _onScroll() {
    if (!widget.scrollController.hasClients || !mounted) return;
    
    final screenWidth = MediaQuery.of(context).size.width;
    final itemWidth = 80.0;
    final centerOffset = screenWidth / 2 - itemWidth / 2;
    final scrollOffset = widget.scrollController.offset;
    final index = ((scrollOffset + centerOffset) / itemWidth).round();
    final age = (index + widget.minAge).clamp(widget.minAge, widget.maxAge);
    
    if (age != widget.selectedAge) {
      widget.onAgeChanged(age);
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final itemWidth = 80.0;
    final centerOffset = screenWidth / 2 - itemWidth / 2;

    return Stack(
      children: [
        // Age list - only show selected age in center, others completely hidden
        ListView.builder(
          controller: widget.scrollController,
          scrollDirection: Axis.horizontal,
          padding: EdgeInsets.symmetric(horizontal: centerOffset),
          itemCount: widget.maxAge - widget.minAge + 1,
          physics: const ClampingScrollPhysics(),
          itemBuilder: (context, index) {
            final age = widget.minAge + index;
            final isSelected = age == widget.selectedAge;

            // Calculate distance from center for opacity fade
            final scrollOffset = widget.scrollController.hasClients 
                ? widget.scrollController.offset 
                : 0.0;
            final itemOffset = index * itemWidth - scrollOffset;
            final distanceFromCenter = (itemOffset - centerOffset).abs();
            final maxDistance = itemWidth * 2;
            final opacity = (1.0 - (distanceFromCenter / maxDistance).clamp(0.0, 0.8)).clamp(0.0, 1.0);

            return Container(
              width: itemWidth,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                border: isSelected
                    ? const Border(
                        left: BorderSide(color: Colors.white, width: 2.0),
                        right: BorderSide(color: Colors.white, width: 2.0),
                      )
                    : null,
              ),
              child: Opacity(
                opacity: isSelected ? 1.0 : opacity.clamp(0.0, 0.2), // Very faded for non-selected
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '$age',
                      style: GoogleFonts.inter(
                        fontSize: isSelected ? 32.0 : 14.0, // Large for selected, tiny for others
                        fontWeight: isSelected ? FontWeight.w700 : FontWeight.w400,
                        color: isSelected ? Colors.white : Colors.white.withOpacity(0.4),
                      ),
                    ),
                    if (isSelected)
                      Container(
                        margin: const EdgeInsets.only(top: 8.0),
                        width: 60.0,
                        height: 3.0,
                        decoration: const BoxDecoration(
                          color: Color(0xFF007BFF), // Blue underline
                          borderRadius: BorderRadius.all(Radius.circular(1.5)),
                        ),
                      ),
                  ],
                ),
              ),
            );
          },
        ),

        // Center indicator overlay (white vertical lines) - single centered divider
        Positioned(
          left: centerOffset,
          top: 0,
          bottom: 0,
          child: Container(
            width: itemWidth,
            decoration: BoxDecoration(
              border: Border.symmetric(
                vertical: BorderSide(color: Colors.white.withOpacity(0.8), width: 2.0),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Continue button at bottom
class _ContinueButton extends StatelessWidget {
  final bool isDarkMode;
  final VoidCallback onContinue;

  const _ContinueButton({
    required this.isDarkMode,
    required this.onContinue,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(24.0, 16.0, 24.0, 24.0),
      decoration: BoxDecoration(
        color: AppColors.backgroundDarkFitness,
      ),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: onContinue,
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 16.0),
            backgroundColor: AppColors.buttonDarkFitness, // Dark gray
            side: const BorderSide(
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
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}

