// Automatic FlutterFlow imports
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ImageSliderWidget extends StatefulWidget {
  const ImageSliderWidget({
    Key? key,
    this.width,
    this.height,
  }) : super(key: key);

  final double? width;
  final double? height;

  @override
  _ImageSliderWidgetState createState() => _ImageSliderWidgetState();
}

class _ImageSliderWidgetState extends State<ImageSliderWidget> {
  final ScrollController _scrollController = ScrollController();
  double _sliderValue = 0.0;
  List<String> _imageUrls = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadImages();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.hasClients) {
      final maxScroll = _scrollController.position.maxScrollExtent;
      final currentScroll = _scrollController.position.pixels;

      if (maxScroll > 0) {
        setState(() {
          _sliderValue = currentScroll / maxScroll;
        });
      }
    }
  }

  Future<void> _loadImages() async {
    try {
      final querySnapshot = await FirebaseFirestore.instance
          .collection('campaign_images')
          .get();

      setState(() {
        _imageUrls = querySnapshot.docs
            .map((doc) => doc.data()['imageUrl'] as String?)
            .where((url) => url != null && url.isNotEmpty)
            .cast<String>()
            .toList();
        _isLoading = false;
      });
    } catch (e) {
      print('Error loading images: $e');
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _onSliderChanged(double value) {
    if (_scrollController.hasClients) {
      final maxScroll = _scrollController.position.maxScrollExtent;
      final targetScroll = value * maxScroll;

      _scrollController.animateTo(
        targetScroll,
        duration: Duration(milliseconds: 200),
        curve: Curves.easeInOut,
      );
    }
  }

  void _onImageTapped(String imageUrl) {
    // Update FFAppState with the selected image URL
    FFAppState().update(() {
      FFAppState().campaignImageSelection = imageUrl;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget.width,
      height: widget.height ?? 140,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Image row
          Expanded(
            child: _isLoading
                ? Center(
                    child: CircularProgressIndicator(
                      color: FlutterFlowTheme.of(context).primary,
                    ),
                  )
                : _imageUrls.isEmpty
                    ? Center(
                        child: Text(
                          'No images available',
                          style: FlutterFlowTheme.of(context).bodyMedium,
                        ),
                      )
                    : ListView.builder(
                        controller: _scrollController,
                        scrollDirection: Axis.horizontal,
                        itemCount: _imageUrls.length,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: EdgeInsets.only(
                              left: index == 0 ? 8 : 4,
                              right: index == _imageUrls.length - 1 ? 8 : 4,
                            ),
                            child: GestureDetector(
                              onTap: () => _onImageTapped(_imageUrls[index]),
                              child: Container(
                                width: 75,
                                height: 75,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
                                    color: FFAppState().campaignImageSelection ==
                                            _imageUrls[index]
                                        ? FlutterFlowTheme.of(context).primary
                                        : Colors.transparent,
                                    width: 2,
                                  ),
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: Image.network(
                                    _imageUrls[index],
                                    width: 75,
                                    height: 75,
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) {
                                      return Container(
                                        width: 75,
                                        height: 75,
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                        child: Icon(
                                          Icons.broken_image,
                                          color: FlutterFlowTheme.of(context)
                                              .secondaryText,
                                        ),
                                      );
                                    },
                                    loadingBuilder: (context, child, loadingProgress) {
                                      if (loadingProgress == null) return child;
                                      return Container(
                                        width: 75,
                                        height: 75,
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                        child: Center(
                                          child: CircularProgressIndicator(
                                            value: loadingProgress
                                                        .expectedTotalBytes !=
                                                    null
                                                ? loadingProgress
                                                        .cumulativeBytesLoaded /
                                                    loadingProgress
                                                        .expectedTotalBytes!
                                                : null,
                                            strokeWidth: 2,
                                            color: FlutterFlowTheme.of(context)
                                                .primary,
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
          ),
          // Slider
          if (_imageUrls.length > 1)
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: SliderTheme(
                data: SliderThemeData(
                  trackHeight: 2,
                  thumbShape: RoundSliderThumbShape(enabledThumbRadius: 6),
                  overlayShape: RoundSliderOverlayShape(overlayRadius: 12),
                  activeTrackColor: FlutterFlowTheme.of(context).primary,
                  inactiveTrackColor:
                      FlutterFlowTheme.of(context).alternate,
                  thumbColor: FlutterFlowTheme.of(context).primary,
                ),
                child: Slider(
                  value: _sliderValue,
                  min: 0.0,
                  max: 1.0,
                  onChanged: _onSliderChanged,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
