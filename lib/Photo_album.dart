import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// ============================================================================
// PhotoAlbumScreen — exact pixel copy of the "Photo Album" design screenshot
// Sections: Back + title row (dark theme), framed photo with blue border,
//           dimension badge (read DYNAMICALLY from the actual decoded image
//           — not a hardcoded string).
// ============================================================================

class PhotoAlbumScreen extends StatefulWidget {
  const PhotoAlbumScreen({super.key});

  @override
  State<PhotoAlbumScreen> createState() => _PhotoAlbumScreenState();
}

class _PhotoAlbumScreenState extends State<PhotoAlbumScreen> {
  // ── Dynamic image source — swap this string to preview any photo ───────
  final String _imagePath = 'assets/Rectangle 195.png';

  // ── Actual pixel width/height of the loaded image. These are NOT
  // hardcoded — they're read from the decoded image itself via
  // ImageStreamListener, so the badge always reflects the real asset.
  int? _imageWidth;
  int? _imageHeight;
  ImageStream? _imageStream;
  late final ImageStreamListener _imageStreamListener;

  @override
  void initState() {
    super.initState();
    _imageStreamListener = ImageStreamListener(_onImageLoaded, onError: (_, __) {
      // Swallow load errors — errorBuilder on Image.asset handles the UI.
    });
    _resolveImageDimensions();
  }

  void _resolveImageDimensions() {
    final provider = AssetImage(_imagePath);
    final stream = provider.resolve(const ImageConfiguration());
    stream.addListener(_imageStreamListener);
    _imageStream = stream;
  }

  void _onImageLoaded(ImageInfo info, bool synchronousCall) {
    if (!mounted) return;
    setState(() {
      _imageWidth = info.image.width;
      _imageHeight = info.image.height;
    });
  }

  @override
  void dispose() {
    _imageStream?.removeListener(_imageStreamListener);
    super.dispose();
  }

  void _onBack() {
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final hasDimensions = _imageWidth != null && _imageHeight != null;
    final dimensionsLabel =
        hasDimensions ? '${_imageWidth} x ${_imageHeight}' : '';

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: Colors.black,
        body: SafeArea(
          child: Column(
            children: [
              // ── Back + title row ──────────────────────────────────────
              Padding(
                padding: const EdgeInsets.fromLTRB(8, 14, 16, 10),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: _onBack,
                      child: const Padding(
                        padding: EdgeInsets.all(6),
                        child: Icon(
                          Icons.arrow_back,
                          color: Colors.white,
                          size: 22,
                        ),
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Text(
                      'Photo Album',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),

              // ── Framed photo — blue border, matches Rectangle 195.png ──
              Expanded(
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    child: Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: const Color(0xFF3B82F6),
                          width: 2,
                        ),
                      ),
                      child: AspectRatio(
                        aspectRatio: hasDimensions
                            ? _imageWidth! / _imageHeight!
                            : 429 / 547,
                        child: Image.asset(
                          _imagePath,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(
                            color: const Color(0xFF2A2A2A),
                            alignment: Alignment.center,
                            child: const Icon(
                              Icons.person,
                              size: 60,
                              color: Color(0xFF666666),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              // ── Dimension badge — dynamic, filled only once the image
              // has actually finished decoding ───────────────────────────
              Padding(
                padding: const EdgeInsets.only(top: 14, bottom: 28),
                child: AnimatedOpacity(
                  opacity: hasDimensions ? 1 : 0,
                  duration: const Duration(milliseconds: 200),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.black,
                      border: Border.all(
                        color: const Color(0xFF3B82F6),
                        width: 1.4,
                      ),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      dimensionsLabel,
                      style: const TextStyle(
                        color: Color(0xFF3B82F6),
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}