import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:notes_app/Screen/dialog_box.dart';
import 'package:notes_app/Screen/note_card.dart';
import 'package:notes_app/database/notes_database.dart';

class NotesScreen extends StatefulWidget {
  const NotesScreen({super.key});

  @override
  State<NotesScreen> createState() => _NotesScreenState();
}

class _NotesScreenState extends State<NotesScreen>
    with SingleTickerProviderStateMixin {
  List<Map<String, dynamic>> notes = [];
  List<Map<String, dynamic>> filteredNotes = [];
  final TextEditingController _searchController = TextEditingController();
  late AnimationController _fabController;
  late Animation<double> _fabScale;
  bool _isSearching = false;

  @override
  void initState() {
    super.initState();
    _fabController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _fabScale = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fabController, curve: Curves.easeOutBack),
    );
    fetchNotes();
    _fabController.forward();
  }

  @override
  void dispose() {
    _fabController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  Future<void> fetchNotes() async {
    final fetchedNotes = await NotesDatabase.instance.getNotes();
    setState(() {
      notes = fetchedNotes;
      _filterNotes(_searchController.text);
    });
  }

  void _filterNotes(String query) {
    if (query.isEmpty) {
      filteredNotes = List.from(notes);
    } else {
      filteredNotes = notes.where((note) {
        final title = (note['title'] ?? '').toString().toLowerCase();
        final desc = (note['description'] ?? '').toString().toLowerCase();
        return title.contains(query.toLowerCase()) ||
            desc.contains(query.toLowerCase());
      }).toList();
    }
  }


  static const List<Color> noteAccentColors = [
    Color(0xFF6C5CE7), // Deep Purple (primary_container)
    Color(0xFF00D0D1), // Teal (secondary_container)
    Color(0xFFC2484A), // Coral (tertiary_container)
    Color(0xFFFDCB6E), // Amber
    Color(0xFF74B9FF), // Sky Blue
    Color(0xFFFD79A8), // Pink
    Color(0xFFC6BFFF), // Lavender (primary)
    Color(0xFF45EDEE), // Bright Teal (secondary)
    Color(0xFFFFB3B0), // Soft Coral (tertiary)
    Color(0xFF55E6C1), // Mint
    Color(0xFFA29BFE), // Periwinkle
    Color(0xFFFF7675), // Salmon
    Color(0xFFDFE6E9), // Cloud
    Color(0xFF636E72), // Storm
    Color(0xFFB2BEC3), // Silver
  ];

  void showNoteDialog({
    int? id,
    String? title,
    String? content,
    int colorIndex = 0,
  }) {
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: 'Note Dialog',
      barrierColor: const Color(0xFF0E0E13).withValues(alpha: 0.7),
      transitionDuration: const Duration(milliseconds: 450),
      pageBuilder: (context, anim1, anim2) {
        return NotesDialog(
          colorIndex: colorIndex,
          noteAccentColors: noteAccentColors,
          noteId: id,
          title: title,
          content: content,
          onNoteSaved:
              (newTitle, newDescription, currentDate, selectedColorIndex) async {
            if (id == null) {
              await NotesDatabase.instance.addNote(
                newTitle,
                newDescription,
                currentDate,
                selectedColorIndex,
              );
            } else {
              await NotesDatabase.instance.updateNote(
                id,
                newTitle,
                newDescription,
                currentDate,
                selectedColorIndex,
              );
            }
            fetchNotes();
          },
        );
      },
      transitionBuilder: (context, anim1, anim2, child) {
        return SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0, 0.12),
            end: Offset.zero,
          ).animate(
              CurvedAnimation(parent: anim1, curve: Curves.easeOutCubic)),
          child: FadeTransition(opacity: anim1, child: child),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF131318),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ─── Header ───
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 28, 24, 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Notes',
                        style: GoogleFonts.manrope(
                          fontSize: 34,
                          fontWeight: FontWeight.w800,
                          color: const Color(0xFFE4E1E9),
                          letterSpacing: -0.8,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${notes.length} ${notes.length == 1 ? 'note' : 'notes'}',
                        style: GoogleFonts.manrope(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFF928EA0),
                          letterSpacing: 0.3,
                        ),
                      ),
                    ],
                  ),
                  // Search toggle — Ghost style
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        _isSearching = !_isSearching;
                        if (!_isSearching) {
                          _searchController.clear();
                          _filterNotes('');
                        }
                      });
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: _isSearching
                            ? const Color(0xFF6C5CE7).withValues(alpha: 0.15)
                            : const Color(0xFF1F1F24),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: _isSearching
                              ? const Color(0xFF6C5CE7).withValues(alpha: 0.3)
                              : const Color(0xFF474554).withValues(alpha: 0.15),
                          width: 1,
                        ),
                      ),
                      child: Icon(
                        _isSearching
                            ? Icons.close_rounded
                            : Icons.search_rounded,
                        color: _isSearching
                            ? const Color(0xFFC6BFFF)
                            : const Color(0xFFC8C4D7),
                        size: 22,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // ─── Search Bar — Glassmorphism ───
            AnimatedCrossFade(
              duration: const Duration(milliseconds: 300),
              crossFadeState: _isSearching
                  ? CrossFadeState.showFirst
                  : CrossFadeState.showSecond,
              firstChild: Padding(
                padding: const EdgeInsets.fromLTRB(24, 18, 24, 0),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1F1F24).withValues(alpha: 0.6),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color:
                              const Color(0xFF474554).withValues(alpha: 0.15),
                          width: 1,
                        ),
                      ),
                      child: TextField(
                        controller: _searchController,
                        autofocus: true,
                        onChanged: (value) {
                          setState(() => _filterNotes(value));
                        },
                        style: GoogleFonts.manrope(
                          fontSize: 15,
                          color: const Color(0xFFE4E1E9),
                        ),
                        cursorColor: const Color(0xFF6C5CE7),
                        decoration: InputDecoration(
                          hintText: 'Search your notes...',
                          hintStyle: GoogleFonts.manrope(
                            color: const Color(0xFF928EA0),
                            fontSize: 15,
                          ),
                          border: InputBorder.none,
                          icon: const Icon(
                            Icons.search_rounded,
                            color: Color(0xFF928EA0),
                            size: 20,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              secondChild: const SizedBox.shrink(),
            ),

            const SizedBox(height: 24),

            // ─── Notes Grid ───
            Expanded(
              child: filteredNotes.isEmpty
                  ? _buildEmptyState()
                  : Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: GridView.builder(
                        physics: const BouncingScrollPhysics(),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 14,
                          mainAxisSpacing: 14,
                          childAspectRatio: 0.78,
                        ),
                        itemCount: filteredNotes.length,
                        itemBuilder: (context, index) {
                          final note = filteredNotes[index];
                          return NoteCard(
                            note: note,
                            noteAccentColors: noteAccentColors,
                            index: index,
                            onTap: () => showNoteDialog(
                              id: note['id'],
                              title: note['title']?.toString() ?? '',
                              content:
                                  note['description']?.toString() ?? '',
                              colorIndex: note['color'] ?? 0,
                            ),
                            onDelete: () async {
                              await NotesDatabase.instance
                                  .deleteNote(note['id']);
                              fetchNotes();
                            },
                          );
                        },
                      ),
                    ),
            ),
          ],
        ),
      ),

      // ─── FAB — The Crown Jewel ───
      floatingActionButton: ScaleTransition(
        scale: _fabScale,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF6C5CE7), Color(0xFFC6BFFF)],
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF6C5CE7).withValues(alpha: 0.30),
                blurRadius: 24,
                offset: const Offset(0, 8),
              ),
              BoxShadow(
                color: const Color(0xFFC6BFFF).withValues(alpha: 0.10),
                blurRadius: 48,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: FloatingActionButton(
            onPressed: () => showNoteDialog(),
            elevation: 0,
            backgroundColor: Colors.transparent,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Icon(
              Icons.add_rounded,
              color: Color(0xFFFAF6FF),
              size: 28,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Glassmorphic icon container
          Container(
            padding: const EdgeInsets.all(32),
            decoration: BoxDecoration(
              color: const Color(0xFF6C5CE7).withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(32),
              border: Border.all(
                color: const Color(0xFF6C5CE7).withValues(alpha: 0.12),
                width: 1,
              ),
            ),
            child: const Icon(
              Icons.edit_note_rounded,
              size: 48,
              color: Color(0xFFC6BFFF),
            ),
          ),
          const SizedBox(height: 28),
          Text(
            'The Gallery Awaits',
            style: GoogleFonts.manrope(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: const Color(0xFFE4E1E9),
              letterSpacing: -0.3,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'Tap + to capture your first thought',
            style: GoogleFonts.manrope(
              fontSize: 14,
              color: const Color(0xFF928EA0),
            ),
          ),
        ],
      ),
    );
  }
}
