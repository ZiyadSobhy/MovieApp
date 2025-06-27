import 'package:flutter/material.dart';

import '../../core/resources/color_manger/color_manger.dart';
import 'onbording_model.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({
    super.key,
    required this.pages,
    required this.onDone,
  });

  final List<OnboardingModel> pages;
  final VoidCallback onDone;

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  late PageController _controller;
  int _currentPage = 0;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _controller = PageController();
  }

  void _nextPage() {
    if (_currentPage < widget.pages.length - 1) {
      _controller.animateToPage(
        _currentPage + 1,
        duration: Duration(microseconds: 300),
        curve: Curves.easeIn,
      );
    } else {
      widget.onDone();
    }
  }

  void _previousPage() {
    if (_currentPage > 0) {
      _controller.animateToPage(
        _currentPage - 1,
        duration: Duration(microseconds: 300),
        curve: Curves.easeIn,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView.builder(
        pageSnapping: true,
        controller: _controller,
        itemCount: widget.pages.length,
        onPageChanged: (currentPage) {
          setState(() {
            _currentPage = currentPage;
          });
        },
        itemBuilder: (context, index) {
          final page = widget.pages[index];
          return Stack(
            children: [
              Positioned.fill(
                child: Image.asset(page.backgroundImage, fit: BoxFit.fill),
              ),
              Align(
                alignment: Alignment.bottomCenter,
                child: Container(
                  decoration: BoxDecoration(
                    color: ColorManger.black,
                    border: Border.all(color: ColorManger.black, width: 1.0),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(26.0),
                      topRight: Radius.circular(26.0),
                    ),
                  ),
                  child: SafeArea(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            page.title,
                            style: TextStyle(
                              color: ColorManger.white,
                              fontSize: 24.0,
                              fontWeight: FontWeight.w700,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: 8.0),
                          Text(
                            page.description,
                            style: TextStyle(
                              color: ColorManger.white,
                              fontSize: 20.0,
                              fontWeight: FontWeight.w400,
                            ),
                            maxLines: 4,
                            overflow: TextOverflow.ellipsis,
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: 16.0),
                          ElevatedButton(
                            onPressed: _nextPage,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: ColorManger.yellow,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20.0),
                              ),
                            ),
                            child:
                                _currentPage == widget.pages.length - 1
                                    ? Text(
                                      'Finish',
                                      style: TextStyle(
                                        color: ColorManger.black,
                                        fontSize: 20.0,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    )
                                    : Text(
                                      'Next',
                                      style: TextStyle(
                                        color: ColorManger.black,
                                        fontSize: 20.0,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                          ),
                          SizedBox(height: 8.0),
                          _currentPage > 0
                              ? ElevatedButton(
                                onPressed: _previousPage,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: ColorManger.black,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(20.0),
                                    side: BorderSide(
                                      color: ColorManger.yellow,
                                      width: 1.0,
                                    ),
                                  ),
                                ),
                                child: Text(
                                  'Back',
                                  style: TextStyle(
                                    color: ColorManger.yellow,
                                    fontSize: 20.0,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              )
                              : SizedBox.shrink(),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
