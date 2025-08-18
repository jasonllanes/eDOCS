import 'package:flutter/material.dart';
import 'package:eTemplatePad/app/config/colors.config.dart';

class DocumentCard extends StatefulWidget {
  final String title;
  final String description;
  final String? documentIcon;
  final VoidCallback? onTap;
  final VoidCallback? onShare;
  final VoidCallback? onCopy;
  final bool isTemplate;
  final bool enableSwipe; // New parameter to control swipe functionality
  final String tag; // New parameter to display the actual tag

  const DocumentCard({
    Key? key,
    required this.title,
    required this.description,
    this.documentIcon,
    this.onTap,
    this.onShare,
    this.onCopy,
    this.isTemplate = false,
    this.enableSwipe = true, // Enabled by default for backward compatibility
    this.tag = '', // Default to Memorandum for backward compatibility
  }) : super(key: key);

  @override
  State<DocumentCard> createState() => _DocumentCardState();
}

class _DocumentCardState extends State<DocumentCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  bool _isSlided = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggleSlide() {
    setState(() {
      _isSlided = !_isSlided;
      if (_isSlided) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      onHorizontalDragEnd: widget.enableSwipe
          ? (details) {
              if (details.primaryVelocity! < 0) {
                // Swipe left
                if (!_isSlided) _toggleSlide();
              } else if (details.primaryVelocity! > 0) {
                // Swipe right
                if (_isSlided) _toggleSlide();
              }
            }
          : null, // Disable horizontal drag when enableSwipe is false
      child: Stack(
        children: [
          // Action buttons container (behind the card)
          Positioned(
            right: 0,
            top: 12,
            bottom: 0,
            width: 100,
            child: Container(
              decoration: BoxDecoration(
                color: ColorsConfig.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildActionButton(Icons.link, onTap: widget.onCopy),
                  _buildActionButton(Icons.share, onTap: widget.onShare),
                ],
              ),
            ),
          ),

          // Main card
          AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              return Transform.translate(
                offset: Offset(-100 * _controller.value, 0),
                child: Container(
                  margin: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: Colors.black, width: 3),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        spreadRadius: 1,
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(13),
                    child: Stack(
                      children: [
                        // Decorative triangles in corners (inside the card)
                        Positioned(
                          left: 0,
                          top: 0,
                          child: _buildDecorationTriangle(
                            ColorsConfig.darkBlue,
                            20,
                          ),
                        ),
                        Positioned(
                          right: 0,
                          top: 0,
                          child: _buildDecorationTriangle(
                            ColorsConfig.darkYellow,
                            20,
                          ),
                        ),
                        Positioned(
                          left: 0,
                          bottom: 0,
                          child: _buildDecorationTriangle(
                            ColorsConfig.darkBlue,
                            20,
                          ),
                        ),
                        Positioned(
                          right: 0,
                          bottom: 0,
                          child: _buildDecorationTriangle(ColorsConfig.red, 20),
                        ),

                        // Card content
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24.0,
                            vertical: 20.0,
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Document icon
                              Container(
                                width: 65,
                                height: 65,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
                                    color: Colors.grey.withOpacity(0.2),
                                    width: 1,
                                  ),
                                ),
                                child: Center(
                                  child: widget.documentIcon != null
                                      ? Image.asset(
                                          widget.documentIcon!,
                                          width: 40,
                                          height: 40,
                                        )
                                      : Icon(
                                          Icons.description,
                                          size: 40,
                                          color: ColorsConfig.primary,
                                        ),
                                ),
                              ),
                              const SizedBox(width: 16),

                              // Document information
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      widget.title,
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black87,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      "Description: ${widget.description}",
                                      style: TextStyle(
                                        fontSize: 13,
                                        color: Colors.grey[600],
                                      ),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),

                                    // Badge for document type (Template or actual tag)
                                    Container(
                                      margin: const EdgeInsets.only(top: 8),
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 12,
                                        vertical: 4,
                                      ),
                                      decoration: BoxDecoration(
                                        color: widget.isTemplate
                                            ? ColorsConfig.darkBlue
                                            : ColorsConfig.red,
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: Text(
                                        widget.isTemplate
                                            ? "Template"
                                            : widget.tag,
                                        style: const TextStyle(
                                          fontSize: 12,
                                          color: Colors.white,
                                          fontWeight: FontWeight.w500,
                                        ),
                                        overflow: TextOverflow.ellipsis,
                                        maxLines: 1,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              // Hint to swipe (only show when swipe is enabled)
                              if (widget.enableSwipe)
                                Icon(
                                  Icons.chevron_left,
                                  color: Colors.grey[400],
                                ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildDecorationTriangle(Color color, [double size = 20]) {
    return Container(
      width: size,
      height: size,
      child: CustomPaint(painter: TrianglePainter(color)),
    );
  }

  Widget _buildActionButton(IconData icon, {VoidCallback? onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.all(8),
        child: Icon(icon, size: 24, color: Colors.grey[700]),
      ),
    );
  }
}

// Custom painter for triangle decorations
class TrianglePainter extends CustomPainter {
  final Color color;

  TrianglePainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()..color = color;
    final path = Path();

    path.moveTo(0, 0);
    path.lineTo(size.width, 0);
    path.lineTo(0, size.height);
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
