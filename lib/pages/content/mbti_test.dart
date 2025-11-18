// lib/pages/MBTI_test.dart

import 'package:flutter/material.dart';

class MBTITestPage extends StatelessWidget {
  final VoidCallback onTestFinished;
  final VoidCallback onBackPressed;

  const MBTITestPage({
  super.key,
  required this.onTestFinished,
  required this.onBackPressed,
});

@override
Widget build(BuildContext context) {
  const Color buttonColor = Colors.white;
  const Color borderColor = Color(0xFFE0E0E0);
  // 👇 1. 팀원들 공통 배경색 (home_page.dart 등 참고)
  const Color backgroundColor = Color(0xFFF0E8DD);

  return Scaffold(
    backgroundColor: backgroundColor, // 👈 2. 배경색 적용
    appBar: AppBar(
      backgroundColor: backgroundColor, // 👈 3. AppBar 배경색도 통일
      elevation: 0,
      foregroundColor: Colors.black,

      // 👇 4. 제목을 '콘텐츠'(탭이름) -> '페이지 이름'으로 변경
      title: const Text(
        'MBTI 검사',
        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
      ),
      centerTitle: true,

      // '뒤로 가기' (테스트 -> 시작) 버튼은 유지
      leading: IconButton(
        icon: const Icon(Icons.arrow_back),
        onPressed: onBackPressed,
      ),

      // 👇 5. [제거됨] 중복되는 설정 버튼 제거 (board_detail_page.dart와 통일)
      // actions: [ ... ],
    ),
    body: Container(
      color: backgroundColor, // 👈 6. 본문 배경색 적용
      width: double.infinity,
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 30.0, vertical: 20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              padding:
              const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              decoration: BoxDecoration(
                color: buttonColor,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: borderColor),
              ),
              child: const Text('강아지 MBTI 검사'),
            ),
            const SizedBox(height: 20),
            const Text('1/20',
                style: TextStyle(fontSize: 16, color: Colors.grey)),
            const SizedBox(height: 15),
            const Text(
              '코코는 산책갈 때, 어떤 반응을 보이나요?',
              // 폰트 지정 X -> 앱의 기본 폰트 스타일을 따르도록 함
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),

            // (임시) 첫 번째 답변 누르면 -> 결과 화면으로
            _buildAnswerOption(
              context: context,
              imagePath: 'assets/cat_image.png',
              text: '신발장 앞에서 기다리며 흥분한다.',
              onTap: onTestFinished, // 👈 결과 화면으로
            ),
            const SizedBox(height: 20),
            const Text('VS',
                style: TextStyle(
                    fontSize: 18,
                    color: Colors.grey,
                    fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),

            // (임시) 두 번째 답변 누르면 -> 결과 화면으로
            _buildAnswerOption(
              context: context,
              imagePath: 'assets/cat_image.png',
              text: '먼저 움직일 때까지 가만히 있는다.',
              onTap: onTestFinished, // 👈 결과 화면으로
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    ),
  );
}

// 답변 버튼 공통 위젯
Widget _buildAnswerOption({
  required BuildContext context,
  required String imagePath,
  required String text,
  required VoidCallback onTap,
}) {
  const Color buttonColor = Colors.white;
  const Color borderColor = Color(0xFFE0E0E0);

  return Column(
    children: [
      // 이미지
      ClipRRect(
        borderRadius: BorderRadius.circular(15.0),
        child: Image.asset(
          imagePath, // TODO: pubspec.yaml에 이미지 등록 필요
          width: double.infinity,
          height: 200,
          fit: BoxFit.cover,
          // 이미지를 못 찾을 경우 대비
          errorBuilder: (context, error, stackTrace) {
            return Container(
              width: double.infinity,
              height: 200,
              color: Colors.grey[200],
              child:
              const Icon(Icons.image_not_supported, color: Colors.grey),
            );
          },
        ),
      ),
      const SizedBox(height: 15),
      // 텍스트 버튼
      Material(
        color: buttonColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
          side: BorderSide(color: borderColor),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(30),
          onTap: onTap,
          child: Container(
            height: 55,
            alignment: Alignment.center,
            child: Text(
              text,
              style:
              const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
          ),
        ),
      ),
    ],
  );
}
}