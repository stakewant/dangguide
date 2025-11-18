// lib/pages/MBTI_start.dart

import 'package:flutter/material.dart';

class MBTIStartPage extends StatelessWidget {
  // 부모(ContentPage)로부터 함수를 전달받을 변수
  final VoidCallback? onStartPressed;

  const MBTIStartPage({
    super.key,
    required this.onStartPressed,
  });

  @override
  Widget build(BuildContext context) {
    // 공통으로 사용하는 버튼/강조 색상 (start_page.dart 참고)
    const Color accentColor = Color(0xFFED6D11);

    // 공통으로 사용하는 본문 배경색 (home_page.dart 등 참고)
    const Color backgroundColor = Color(0xFFF0E8DD);

    const Color buttonColor = Colors.white; // 상단 버튼 배경
    const Color borderColor = Color(0xFFE0E0E0); // 상단 버튼 테두리

    // CommonFrame의 body에 들어갈 내용
    return Container(
      color: backgroundColor, // 공통 배경색으로 수정
      width: double.infinity,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              // '강아지 MBTI 검사' 버튼
              Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                decoration: BoxDecoration(
                  color: buttonColor,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: borderColor),
                ),
                child: const Text(
                  '강아지 MBTI 검사',
                  // 폰트 지정 X -> 앱의 기본 폰트 스타일을 따라가도록 함
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
              const SizedBox(height: 40),

              SizedBox(
                height: 200,
                width: 200,
                // TODO: 'assets/pomeranian.png' 이미지를 pubspec.yaml에 등록하세요.
                child: Image.asset('assets/pomeranian.png',
                    errorBuilder: (context, error, stackTrace) {
                      // 이미지가 없을 때 깨진 아이콘 표시
                      return Container(
                          color: Colors.grey[200],
                          child: const Icon(Icons.image_not_supported));
                    }),
              ),
              const SizedBox(height: 40),

              // START 버튼 (1개)
              ElevatedButton(
                onPressed: onStartPressed,
                style: ElevatedButton.styleFrom(
                  backgroundColor: accentColor, // 강조 색상으로 수정
                  minimumSize: const Size(double.infinity, 60),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'START',
                  style: TextStyle(fontSize: 20, color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}