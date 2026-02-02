import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:gallery_saver_plus/gallery_saver.dart';
import 'dart:io';
import 'dart:ui' as ui;
import 'dart:typed_data';

List<CameraDescription> cameras = [];

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    cameras = await availableCameras();
  } on CameraException catch (e) {
    print('Error in fetching the cameras: $e');
  }
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'My Camera App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const CameraScreen(),
    );
  }
}

class CameraScreen extends StatefulWidget {
  const CameraScreen({super.key});

  @override
  State<CameraScreen> createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen> {
  CameraController? controller;
  bool _isCameraInitialized = false;
  int selectedCameraIndex = 0;
  
  // กุญแจสำหรับจับภาพหน้าจอ
  final GlobalKey _globalKey = GlobalKey();

  Color? _selectedFilterColor;
  final Map<String, Color?> _filters = {
    'Original': null,
    'Sepia': Colors.brown,
    'Blue': Colors.blue,
    'Red': Colors.red,
    'B&W': Colors.grey,
  };

  @override
  void initState() {
    super.initState();
    if (cameras.isNotEmpty) {
      onNewCameraSelected(cameras[selectedCameraIndex]);
    }
  }

  void onNewCameraSelected(CameraDescription cameraDescription) async {
    if (controller != null) {
      await controller!.dispose();
    }

    controller = CameraController(
      cameraDescription,
      ResolutionPreset.high,
      enableAudio: false,
    );

    try {
      await controller!.initialize();
      if (!mounted) return;
      setState(() {
        _isCameraInitialized = true;
      });
    } on CameraException catch (e) {
      print('Camera Error: $e');
    }
  }

  Future<void> _takePicture() async {
    try {
      // 1. แคปเจอร์ภาพจากหน้าจอ (RenderRepaintBoundary)
      RenderRepaintBoundary boundary = _globalKey.currentContext!.findRenderObject() as RenderRepaintBoundary;
      
      // ปรับ pixelRatio เป็น 3.0 เพื่อให้ภาพชัดขึ้น (เหมือน HD)
      ui.Image image = await boundary.toImage(pixelRatio: 3.0); 
      ByteData? byteData = await image.toByteData(format: ui.ImageByteFormat.png);
      Uint8List pngBytes = byteData!.buffer.asUint8List();

      // 2. สร้างไฟล์ชั่วคราว
      final tempDir = Directory.systemTemp;
      final file = await File('${tempDir.path}/filtered_image.png').create();
      await file.writeAsBytes(pngBytes);

      // 3. บันทึกลง Gallery
      await GallerySaver.saveImage(file.path).then((bool? success) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('บันทึกรูปพร้อมฟิลเตอร์เรียบร้อย! ✅')),
        );
      });
    } catch (e) {
      print(e);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('เกิดข้อผิดพลาด: $e')),
      );
    }
  }

  void _switchCamera() {
    if (cameras.length < 2) return;
    setState(() {
      _isCameraInitialized = false;
      selectedCameraIndex = (selectedCameraIndex == 0) ? 1 : 0;
    });
    onNewCameraSelected(cameras[selectedCameraIndex]);
  }

  @override
  void dispose() {
    controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(title: const Text('My Camera App')),
      body: Column(
        children: [
          // ส่วนแสดงผลกล้อง (Preview)
          Expanded(
            child: _isCameraInitialized
                ? RepaintBoundary(
                    key: _globalKey, // จุดสำคัญ: ครอบไว้เพื่อแคปจอ
                    child: _selectedFilterColor == null
                        // กรณีที่ 1: ไม่เลือกฟิลเตอร์ -> โชว์กล้องสด
                        ? CameraPreview(controller!)
                        // กรณีที่ 2: เลือกฟิลเตอร์ -> เอา ColorFiltered ครอบกล้องโดยตรง
                        : ColorFiltered(
                            colorFilter: ColorFilter.mode(
                              _selectedFilterColor!,
                              BlendMode.color, // ย้อมสีภาพ
                            ),
                            child: CameraPreview(controller!),
                          ),
                  )
                : const Center(child: CircularProgressIndicator()),
          ),

          // แถบเลือก Filter
          Container(
            height: 70,
            color: Colors.black87,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: _filters.entries.map((entry) {
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedFilterColor = entry.value;
                    });
                  },
                  child: Container(
                    margin: const EdgeInsets.all(8),
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                        color: _selectedFilterColor == entry.value
                            ? Colors.blue
                            : Colors.grey[800],
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: Colors.white54)),
                    alignment: Alignment.center,
                    child: Text(entry.key,
                        style: const TextStyle(
                            color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
                );
              }).toList(),
            ),
          ),

          // ปุ่มควบคุม
          Container(
            padding: const EdgeInsets.all(20),
            color: Colors.black,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                IconButton(
                  icon: const Icon(Icons.cameraswitch,
                      color: Colors.white, size: 30),
                  onPressed: _switchCamera,
                ),
                FloatingActionButton(
                  backgroundColor: Colors.white,
                  onPressed: _takePicture,
                  child: const Icon(Icons.camera_alt,
                      color: Colors.black, size: 35),
                ),
                const SizedBox(width: 30),
              ],
            ),
          ),
        ],
      ),
    );
  }
}