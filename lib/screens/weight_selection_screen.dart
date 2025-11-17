import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';

/// Weight Selection screen
/// 
/// Features:
/// - Header with back button
/// - "What Is Your Weight?" title
/// - Description text
/// - Unit toggle (KG/LB)
/// - Weight slider/ruler with increments
/// - Current weight display
/// - Continue button at bottom
/// - Dark mode support
/// - Single page layout
class WeightSelectionScreen extends StatefulWidget {
  const WeightSelectionScreen({super.key});

  @override
  State<WeightSelectionScreen> createState() => _WeightSelectionScreenState();
}

class _WeightSelectionScreenState extends State<WeightSelectionScreen> {
  final ScrollController _scrollController = ScrollController();
  bool _isKg = true; // Default to KG
  double _selectedWeight = 75.0; // Default weight
  final double _minWeightKg = 30.0;
  final double _maxWeightKg = 150.0;
  final double _stepSize = 0.5; // 0.5 kg increments

  @override
  void initState() {
    super.initState();
    // Scroll to default weight position after first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollToWeight(_selectedWeight);
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToWeight(double weight) {
    final kgWeight = _isKg ? weight : weight * 0.453592; // Convert LB to KG
    final steps = ((kgWeight - _minWeightKg) / _stepSize).round();
    final itemWidth = 80.0; // Match age carousel item width
    final screenWidth = MediaQuery.of(context).size.width;
    final centerOffset = screenWidth / 2 - itemWidth / 2;
    final targetOffset = steps * itemWidth - centerOffset;
    
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        targetOffset.clamp(0.0, _scrollController.position.maxScrollExtent),
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  void _onWeightChanged(double weight) {
    setState(() {
      _selectedWeight = weight;
    });
  }

  void _toggleUnit() {
    setState(() {
      // Convert current weight when switching units
      if (_isKg) {
        // Convert KG to LB
        _selectedWeight = _selectedWeight * 2.20462;
      } else {
        // Convert LB to KG
        _selectedWeight = _selectedWeight * 0.453592;
      }
      _isKg = !_isKg;
      // Scroll to new position
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _scrollToWeight(_selectedWeight);
      });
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

            // Main content - single page (matching age selection layout)
            Expanded(
              child: Column(
                children: [
                  // Title and description with unit toggle
                  Flexible(
                    child: _TitleSection(
                      isKg: _isKg,
                      onToggle: _toggleUnit,
                    ),
                  ),

                  // Large weight display and carousel (matching age selection)
                  Expanded(
                    flex: 2,
                    child: _WeightPickerSection(
                      selectedWeight: _selectedWeight,
                      isKg: _isKg,
                      minWeightKg: _minWeightKg,
                      maxWeightKg: _maxWeightKg,
                      stepSize: _stepSize,
                      scrollController: _scrollController,
                      onWeightChanged: _onWeightChanged,
                    ),
                  ),
                ],
              ),
            ),

            // Continue button at bottom
            _ContinueButton(
              isDarkMode: isDarkMode,
              onContinue: () {
                // Navigate to next screen or handle weight selection
                // You can add navigation here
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
                    color: AppColors.neonLime, // Bright yellow-green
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

/// Title section with title, description, and unit toggle
class _TitleSection extends StatelessWidget {
  final bool isKg;
  final VoidCallback onToggle;

  const _TitleSection({
    required this.isKg,
    required this.onToggle,
  });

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
            'What Is Your Weight?',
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

          const SizedBox(height: 16.0),

          // Unit toggle (moved here to save space)
          _UnitToggle(
            isKg: isKg,
            onToggle: onToggle,
          ),
        ],
      ),
    );
  }
}

/// Unit toggle widget (KG/LB) - compact version
class _UnitToggle extends StatelessWidget {
  final bool isKg;
  final VoidCallback onToggle;

  const _UnitToggle({
    required this.isKg,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onToggle,
      borderRadius: BorderRadius.circular(30.0),
      child: Container(
        width: 120.0, // Reduced width
        height: 48.0, // Reduced height
        decoration: BoxDecoration(
          color: AppColors.neonLime, // Bright yellow-green background
          borderRadius: BorderRadius.circular(30.0),
        ),
        child: Stack(
          children: [
            Row(
              children: [
                // KG side - highlighted when selected
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: isKg ? AppColors.neonLime : Colors.transparent,
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(30.0),
                        bottomLeft: Radius.circular(30.0),
                      ),
                    ),
                    child: Center(
                      child: Text(
                        'KG',
                        style: GoogleFonts.inter(
                          fontSize: 16.0,
                          fontWeight: FontWeight.w600,
                          color: isKg ? Colors.white : const Color(0xFF4B5563),
                        ),
                      ),
                    ),
                  ),
                ),

                // LB side - highlighted when selected
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: !isKg ? AppColors.neonLime : Colors.transparent,
                      borderRadius: const BorderRadius.only(
                        topRight: Radius.circular(30.0),
                        bottomRight: Radius.circular(30.0),
                      ),
                    ),
                    child: Center(
                      child: Text(
                        'LB',
                        style: GoogleFonts.inter(
                          fontSize: 16.0,
                          fontWeight: FontWeight.w600,
                          color: !isKg ? Colors.white : const Color(0xFF4B5563),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            
            // Vertical divider line
            Center(
              child: Container(
                width: 1.0,
                height: double.infinity,
                margin: const EdgeInsets.symmetric(vertical: 6.0),
                color: const Color(0xFF4B5563), // Dark gray divider
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Weight picker section with large display and carousel (matching age selection)
class _WeightPickerSection extends StatefulWidget {
  final double selectedWeight;
  final bool isKg;
  final double minWeightKg;
  final double maxWeightKg;
  final double stepSize;
  final ScrollController scrollController;
  final void Function(double) onWeightChanged;

  const _WeightPickerSection({
    required this.selectedWeight,
    required this.isKg,
    required this.minWeightKg,
    required this.maxWeightKg,
    required this.stepSize,
    required this.scrollController,
    required this.onWeightChanged,
  });

  @override
  State<_WeightPickerSection> createState() => _WeightPickerSectionState();
}

class _WeightPickerSectionState extends State<_WeightPickerSection> {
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
    final itemWidth = 20.0;
    final centerOffset = screenWidth / 2 - itemWidth / 2;
    final scrollOffset = widget.scrollController.offset;
    final steps = ((scrollOffset + centerOffset) / itemWidth).round();
    
    final kgWeight = (widget.minWeightKg + steps * widget.stepSize).clamp(
      widget.minWeightKg,
      widget.maxWeightKg,
    );
    
    final weight = widget.isKg ? kgWeight : kgWeight * 2.20462;
    
    if ((weight - widget.selectedWeight).abs() > 0.1) {
      widget.onWeightChanged(weight);
    }
  }

  @override
  Widget build(BuildContext context) {
    final kgWeight = widget.isKg ? widget.selectedWeight : widget.selectedWeight * 0.453592;
    
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Large weight display (matching age selection)
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                kgWeight.toStringAsFixed(1), // Show 1 decimal
                style: GoogleFonts.inter(
                  fontSize: 80.0, // Very large bold number (matching age)
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                  height: 1.0,
                ),
              ),
              const SizedBox(width: 8.0),
              Text(
                widget.isKg ? 'kg' : 'lb',
                style: GoogleFonts.inter(
                  fontSize: 24.0,
                  fontWeight: FontWeight.w400,
                  color: Colors.white.withOpacity(0.6),
                ),
              ),
            ],
          ),
        ),

        // Yellow-green upward pointing triangle indicator (matching age selection)
        Icon(
          Icons.arrow_drop_up,
          color: AppColors.neonLime, // Bright yellow-green (#DFFF6B)
          size: 32.0,
        ),

        const SizedBox(height: 8.0),

        // Weight picker carousel (purple section) - matching age selection layout
        Expanded(
          child: Container(
            width: double.infinity,
            decoration: const BoxDecoration(
              color: Color(0xFF9370DB), // Light purple
            ),
            child: _WeightCarousel(
              selectedWeight: widget.selectedWeight,
              isKg: widget.isKg,
              minWeightKg: widget.minWeightKg,
              maxWeightKg: widget.maxWeightKg,
              stepSize: widget.stepSize,
              scrollController: widget.scrollController,
              onWeightChanged: widget.onWeightChanged,
            ),
          ),
        ),
      ],
    );
  }
}

/// Horizontal weight carousel widget (matching age carousel)
class _WeightCarousel extends StatefulWidget {
  final double selectedWeight;
  final bool isKg;
  final double minWeightKg;
  final double maxWeightKg;
  final double stepSize;
  final ScrollController scrollController;
  final void Function(double) onWeightChanged;

  const _WeightCarousel({
    required this.selectedWeight,
    required this.isKg,
    required this.minWeightKg,
    required this.maxWeightKg,
    required this.stepSize,
    required this.scrollController,
    required this.onWeightChanged,
  });

  @override
  State<_WeightCarousel> createState() => _WeightCarouselState();
}

class _WeightCarouselState extends State<_WeightCarousel> {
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
    final itemWidth = 80.0; // Match age carousel item width
    final centerOffset = screenWidth / 2 - itemWidth / 2;
    final scrollOffset = widget.scrollController.offset;
    
    // Calculate which weight step is at center
    final index = ((scrollOffset + centerOffset) / itemWidth).round();
    final currentKgWeight = (widget.minWeightKg + index * widget.stepSize).clamp(
      widget.minWeightKg,
      widget.maxWeightKg,
    );
    
    final weight = widget.isKg ? currentKgWeight : currentKgWeight * 2.20462;
    
    if ((weight - widget.selectedWeight).abs() > widget.stepSize) {
      widget.onWeightChanged(weight);
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final itemWidth = 80.0; // Match age carousel
    final centerOffset = screenWidth / 2 - itemWidth / 2;
    final kgWeight = widget.isKg ? widget.selectedWeight : widget.selectedWeight * 0.453592;
    final totalSteps = ((widget.maxWeightKg - widget.minWeightKg) / widget.stepSize).round() + 1;

    return Stack(
      children: [
        // Weight list - centered with only selected weight prominent (matching age carousel)
        ListView.builder(
          controller: widget.scrollController,
          scrollDirection: Axis.horizontal,
          padding: EdgeInsets.symmetric(horizontal: centerOffset),
          itemCount: totalSteps,
          physics: const ClampingScrollPhysics(),
          itemBuilder: (context, index) {
            final kgValue = widget.minWeightKg + (index * widget.stepSize);
            final isSelected = (kgValue - kgWeight).abs() < widget.stepSize / 2;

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
                      kgValue.toStringAsFixed(1),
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
                          color: Color(0xFF007BFF), // Blue underline (matching age)
                          borderRadius: BorderRadius.all(Radius.circular(1.5)),
                        ),
                      ),
                  ],
                ),
              ),
            );
          },
        ),

        // Center indicator overlay (white vertical lines) - single centered divider (matching age)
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

