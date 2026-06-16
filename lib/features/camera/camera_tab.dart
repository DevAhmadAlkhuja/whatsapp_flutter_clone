import 'package:flutter/material.dart';

class CameraTab extends StatelessWidget {
  const CameraTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          const Expanded(
            child: Center(
              child: Icon(Icons.camera_alt_outlined, color: Colors.white54, size: 80),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 30.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                IconButton(icon: const Icon(Icons.flash_off, color: Colors.white, size: 28), onPressed: () {}),
                Container(
                  height: 70,
                  width: 70,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 4),
                  ),
                ),
                IconButton(icon: const Icon(Icons.flip_camera_ios, color: Colors.white, size: 28), onPressed: () {}),
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.only(bottom: 16.0),
            child: Text('Hold for video, tap for photo', style: TextStyle(color: Colors.white, fontSize: 12)),
          )
        ],
      ),
    );
  }
}