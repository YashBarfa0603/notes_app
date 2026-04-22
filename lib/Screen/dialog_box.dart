import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class NotesDialog extends StatefulWidget {
  final int? noteId;
  final String? title;
  final String? content;
  final int colorIndex;
  final List<Color> noteAccentColors;
  final Function onNoteSaved;

  const NotesDialog({
    super.key,
    this.noteId,
    this.title,
    this.content,
    required this.colorIndex,
    required this.noteAccentColors,
    required this.onNoteSaved,
  });

  @override
  State<NotesDialog> createState() => _NotesDialogState();
}

class _NotesDialogState extends State<NotesDialog> {
  late int _selectedColorIndex;
  late TextEditingController _titleController;
  late TextEditingController _descriptionController;

  @override
  void initState() {
    super.initState();
    _selectedColorIndex = widget.colorIndex;
    _titleController = TextEditingController(text: widget.title);
    _descriptionController = TextEditingController(text: widget.content);
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final currentDate = DateFormat('E d MMM, yyyy').format(DateTime.now());
    final accentColor = widget.noteAccentColors[
        _selectedColorIndex.clamp(0, widget.noteAccentColors.length - 1)];

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Center(
        child: ClipRRect(
          borderRadius: BorderRadius.circular(32),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 40),
              decoration: BoxDecoration(
                color: const Color(0xFF2A292F),
                borderRadius: BorderRadius.circular(32),
                border: Border.all(
                  color: const Color(0xFF474554).withValues(alpha: 0.2),
                  width: 1,
                ),
                boxShadow: [
                  BoxShadow(
                    color: accentColor.withValues(alpha: 0.08),
                    blurRadius: 48,
                    offset: const Offset(0, 16),
                  ),
                  BoxShadow(
                    color: const Color(0xFF0E0E13).withValues(alpha: 0.6),
                    blurRadius: 40,
                    offset: const Offset(0, 12),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // ─── Top Bar ───
                  Padding(
                    padding: const EdgeInsets.fromLTRB(8, 8, 8, 0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Close button
                        IconButton(
                          onPressed: () => Navigator.pop(context),
                          icon: const Icon(Icons.close_rounded,
                              color: Color(0xFFC8C4D7), size: 22),
                          style: IconButton.styleFrom(
                            backgroundColor: const Color(0xFF1F1F24),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                        ),
                        Row(
                          children: [
                            Text(
                              currentDate,
                              style: GoogleFonts.manrope(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: const Color(0xFF928EA0),
                              ),
                            ),
                            const SizedBox(width: 12),
                            _buildSaveButton(currentDate),
                          ],
                        ),
                      ],
                    ),
                  ),

                  // ─── Accent indicator ───
                  Container(
                    margin: const EdgeInsets.fromLTRB(28, 16, 28, 0),
                    height: 3,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          accentColor,
                          accentColor.withValues(alpha: 0.1),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),

                  // ─── Content ───
                  Flexible(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(28, 24, 28, 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Title input
                          TextField(
                            controller: _titleController,
                            style: GoogleFonts.manrope(
                              fontSize: 24,
                              fontWeight: FontWeight.w700,
                              color: const Color(0xFFE4E1E9),
                              letterSpacing: -0.3,
                            ),
                            cursorColor: const Color(0xFF6C5CE7),
                            decoration: InputDecoration(
                              hintText: 'Note title...',
                              hintStyle: GoogleFonts.manrope(
                                fontSize: 24,
                                fontWeight: FontWeight.w700,
                                color: const Color(0xFF474554),
                              ),
                              border: InputBorder.none,
                              contentPadding: EdgeInsets.zero,
                            ),
                          ),
                          const SizedBox(height: 20),
                          // Description input
                          TextField(
                            controller: _descriptionController,
                            maxLines: 10,
                            minLines: 5,
                            style: GoogleFonts.manrope(
                              fontSize: 15,
                              color: const Color(0xFFC8C4D7),
                              height: 1.7,
                            ),
                            cursorColor: const Color(0xFF6C5CE7),
                            decoration: InputDecoration(
                              hintText: 'Start writing...',
                              hintStyle: GoogleFonts.manrope(
                                fontSize: 15,
                                color: const Color(0xFF474554),
                                height: 1.7,
                              ),
                              border: InputBorder.none,
                              contentPadding: EdgeInsets.zero,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // ─── Color Picker ───
                  Container(
                    padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
                    decoration: const BoxDecoration(
                      color: Color(0xFF1F1F24),
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(32),
                        bottomRight: Radius.circular(32),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'COLOR',
                          style: GoogleFonts.manrope(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: const Color(0xFF928EA0),
                            letterSpacing: 1.5,
                          ),
                        ),
                        const SizedBox(height: 12),
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: List.generate(
                              widget.noteAccentColors.length,
                              (index) => Padding(
                                padding: const EdgeInsets.only(right: 10),
                                child: GestureDetector(
                                  onTap: () => setState(
                                      () => _selectedColorIndex = index),
                                  child: AnimatedContainer(
                                    duration: const Duration(milliseconds: 200),
                                    width: 36,
                                    height: 36,
                                    decoration: BoxDecoration(
                                      color: widget.noteAccentColors[index],
                                      shape: BoxShape.circle,
                                      border: _selectedColorIndex == index
                                          ? Border.all(
                                              color: const Color(0xFFE4E1E9),
                                              width: 2.5)
                                          : Border.all(
                                              color: const Color(0xFF474554)
                                                  .withValues(alpha: 0.3),
                                              width: 1.5),
                                      boxShadow: _selectedColorIndex == index
                                          ? [
                                              BoxShadow(
                                                color: widget
                                                    .noteAccentColors[index]
                                                    .withValues(alpha: 0.4),
                                                blurRadius: 12,
                                                offset: const Offset(0, 2),
                                              )
                                            ]
                                          : [],
                                    ),
                                    child: _selectedColorIndex == index
                                        ? const Icon(Icons.check_rounded,
                                            color: Color(0xFFE4E1E9), size: 16)
                                        : null,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSaveButton(String currentDate) {
    return GestureDetector(
      onTap: () {
        widget.onNoteSaved(
          _titleController.text,
          _descriptionController.text,
          currentDate,
          _selectedColorIndex,
        );
        Navigator.pop(context);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF6C5CE7), Color(0xFFC6BFFF)],
          ),
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF6C5CE7).withValues(alpha: 0.25),
              blurRadius: 16,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Text(
          'Save',
          style: GoogleFonts.manrope(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: const Color(0xFFFAF6FF),
          ),
        ),
      ),
    );
  }
}
