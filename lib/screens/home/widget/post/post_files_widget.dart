import 'package:api/models/home/post/files.dart';
import 'package:flutter/material.dart';
import 'package:twogeda/core/app_export.dart';
import 'package:twogeda/core/utils/file_types.dart';
import 'package:twogeda/screens/home/widget/post/post_media_widget.dart';

class PostFilesWidget extends StatelessWidget {
  const PostFilesWidget({super.key, required this.files});
  final List<Files> files;

  @override
  Widget build(BuildContext context) {
    final screenWidth = SizeUtils.width;
    final hasMultipleFiles = files.length > 1;

    return GestureDetector(
      onTap: hasMultipleFiles ? () => _showAllImages(context) : null,
      child: Stack(
        children: [
          // Main/First file display
          PostMediaWidget(
            fileType: getFileType(files.first.fileType),
            imageHeight: _getMainFileHeight(files.first),
            imageWidth: screenWidth,
            file: files.first.file,
            fileExtension: files.first.fileType.split('/').last,
          ),

          // Overlay showing count for multiple files (centered)
          if (hasMultipleFiles)
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.4),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Center(
                  child: Text(
                    '+${files.length - 1}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 32,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  // Calculate height for the main file based on type
  double _getMainFileHeight(Files file) {
    final fileType = getFileType(file.fileType);

    switch (fileType) {
      case CustomFileType.video:
        return 280.v;
      case CustomFileType.image:
        return 250.v;
      case CustomFileType.music:
      case CustomFileType.voiceNote:
        return 80.v;
      case CustomFileType.word:
      case CustomFileType.excel:
      case CustomFileType.other:
        return 200.v;
      default:
        return 200.v;
    }
  }

  void _showAllImages(BuildContext context) {
    Navigator.of(context).push(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) {
          return SwipeableImageViewer(files: files);
        },
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
        },
        transitionDuration: const Duration(milliseconds: 300),
      ),
    );
  }
}

class SwipeableImageViewer extends StatefulWidget {
  final List<Files> files;

  const SwipeableImageViewer({super.key, required this.files});

  @override
  State<SwipeableImageViewer> createState() => _SwipeableImageViewerState();
}

class _SwipeableImageViewerState extends State<SwipeableImageViewer> {
  late PageController _pageController;
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // Main image viewer
          PageView.builder(
            controller: _pageController,
            itemCount: widget.files.length,
            onPageChanged: (index) {
              setState(() {
                _currentIndex = index;
              });
            },
            itemBuilder: (context, index) {
              final file = widget.files[index];
              final fileType = getFileType(file.fileType);

              return Center(
                child: InteractiveViewer(
                  minScale: 0.8,
                  maxScale: 4.0,
                  child: _buildMediaWidget(file, fileType),
                ),
              );
            },
          ),

          // Top bar with close button and counter
          Positioned(
            top: MediaQuery.of(context).padding.top + 10,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Close button
                  GestureDetector(
                    onTap: () => Navigator.of(context).pop(),
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.5),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.close,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                  ),

                  // Counter
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.5),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '${_currentIndex + 1} / ${widget.files.length}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Bottom indicator dots
          if (widget.files.length > 1)
            Positioned(
              bottom: MediaQuery.of(context).padding.bottom + 30,
              left: 0,
              right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  widget.files.length,
                      (index) => AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: _currentIndex == index ? 12 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: _currentIndex == index
                          ? Colors.white
                          : Colors.white.withOpacity(0.4),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildMediaWidget(Files file, CustomFileType fileType) {
    switch (fileType) {
      case CustomFileType.image:
        return Image.network(
          file.file,
          fit: BoxFit.contain,
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) return child;
            return Center(
              child: CircularProgressIndicator(
                value: loadingProgress.expectedTotalBytes != null
                    ? loadingProgress.cumulativeBytesLoaded /
                    loadingProgress.expectedTotalBytes!
                    : null,
                color: Colors.white,
              ),
            );
          },
          errorBuilder: (context, error, stackTrace) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.error_outline,
                    color: Colors.white,
                    size: 48,
                  ),
                  SizedBox(height: 16),
                  Text(
                    'Failed to load image',
                    style: TextStyle(color: Colors.white),
                  ),
                ],
              ),
            );
          },
        );

      case CustomFileType.video:
        return Container(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.of(context).size.height * 0.8,
            maxWidth: MediaQuery.of(context).size.width,
          ),
          child: PostMediaWidget(
            fileType: fileType,
            imageHeight: null,
            imageWidth: null,
            file: file.file,
            fileExtension: file.fileType.split('/').last,
          ),
        );

      default:
        return Container(
          width: MediaQuery.of(context).size.width * 0.8,
          height: 200,
          child: PostMediaWidget(
            fileType: fileType,
            imageHeight: 200,
            imageWidth: MediaQuery.of(context).size.width * 0.8,
            file: file.file,
            fileExtension: file.fileType.split('/').last,
          ),
        );
    }
  }
}

CustomFileType getFileType(String fileType) {
  if (MyFileTypes.imageTypes.contains(fileType)) {
    return CustomFileType.image;
  } else if (MyFileTypes.videoTypes.contains(fileType)) {
    return CustomFileType.video;
  } else if (MyFileTypes.wordDocs.contains(fileType)) {
    return CustomFileType.word;
  } else if (MyFileTypes.excel.contains(fileType)) {
    return CustomFileType.excel;
  } else if (MyFileTypes.voiceNoteTypes.contains(fileType)) {
    return CustomFileType.voiceNote;
  } else if (MyFileTypes.musicTypes.contains(fileType)) {
    return CustomFileType.music;
  } else {
    return CustomFileType.other;
  }
}