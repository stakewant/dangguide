// lib/pages/inquiry_page.dart
import 'package:flutter/material.dart';
import '../../common_frame.dart';

class InquiryPage extends StatefulWidget
{
  const InquiryPage({super.key});

  @override
  State<InquiryPage> createState()
  {
    return _InquiryPageState();
  }
}

class _InquiryPageState extends State<InquiryPage>
{
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _contentController = TextEditingController();

  @override
  void dispose()
  {
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context)
  {
    return CommonFrame(
      body: _buildBody(),
      currentIndex: 4,          // 마이페이지 영역 쪽이라고 가정
      onTapNav: (_) {},
      showBackButton: true,
    );
  }

  Widget _buildBody()
  {
    return Container(
      color: const Color(0xFFF0E8DD),
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '제목',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _titleController,
              decoration: InputDecoration(
                filled: true,
                fillColor: const Color(0xFFF2EDE8),
                hintText: '제목을 입력하세요.',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: BorderSide(
                    color: Colors.black.withOpacity(0.2),
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: BorderSide(
                    color: Colors.black.withOpacity(0.2),
                  ),
                ),
                focusedBorder: const OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(24)),
                  borderSide: BorderSide(
                    color: Color(0xFFED6D11),
                    width: 2,
                  ),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 12,
                ),
              ),
            ),
            const SizedBox(height: 24),

            const Text(
              '내용',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),

            SizedBox(
              height: 220,
              child: TextField(
                controller: _contentController,
                maxLines: null,
                expands: true,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: const Color(0xFFF2EDE8),
                  hintText: '내용을 입력하세요.',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                    borderSide: BorderSide(
                      color: Colors.black.withOpacity(0.2),
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                    borderSide: BorderSide(
                      color: Colors.black.withOpacity(0.2),
                    ),
                  ),
                  focusedBorder: const OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(24)),
                    borderSide: BorderSide(
                      color: Color(0xFFED6D11),
                      width: 2,
                    ),
                  ),
                  contentPadding: const EdgeInsets.all(18),
                ),
              ),
            ),

            const SizedBox(height: 32),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFED6D11),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24),
                  ),
                  elevation: 0,
                ),
                onPressed: ()
                {
                  // TODO: 실제 문의 전송 로직
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('문의가 접수되었습니다.')),
                  );
                },
                child: const Text(
                  '문의하기',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFFFCF9F7),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
