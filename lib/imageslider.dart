import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Imageslider extends StatefulWidget {
  const Imageslider({super.key});

  @override
  State<Imageslider> createState() => _ImageSliderState();
}

class _ImageSliderState extends State<Imageslider> {
  // เก็บ index ของรูปที่กำลังแสดงอยู่
  int currentIndex = 0;

  // รายการรูปภาพ
  final List<String> images = [
    'assets/images/man2.jpg',
    'assets/images/man4.jpg',
    'assets/images/man5.jpg',
  ];

  // ไปหน้าต่อไป
  void nextImage() {
    setState(() {
      if (currentIndex < images.length - 1) {
        currentIndex++;
      }
    });
  }

  // ย้อนกลับ
  void previousImage() {
    setState(() {
      if (currentIndex > 0) {
        currentIndex--;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F5FF),
      appBar: AppBar(
        title: const Text(
          'manchester united',
          style: TextStyle(
            fontSize: 25,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.purple,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "No need for drama",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),

              // แสดงรูปปัจจุบัน
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  images[currentIndex],
                  width: double.infinity,
                  height: 500,
                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(height: 20),

              // ปุ่ม Previous / Next
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton.icon(
                    onPressed: currentIndex > 0 ? previousImage : null,
                    icon: const Icon(Icons.arrow_back),
                    label: const Text("Previous"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                    ),
                  ),
                  const SizedBox(width: 20),
                  ElevatedButton.icon(
                    onPressed: currentIndex < images.length - 1
                        ? nextImage
                        : null,
                    icon: const Icon(Icons.arrow_forward),
                    label: const Text(
                      "Next",
                      style: TextStyle(
                        color: CupertinoColors.extraLightBackgroundGray,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
