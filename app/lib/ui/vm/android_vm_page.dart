import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AndroidVmPage extends StatefulWidget {
  const AndroidVmPage({super.key});

  @override
  State<AndroidVmPage> createState() => _AndroidVmPageState();
}

class _AndroidVmPageState extends State<AndroidVmPage> {
  static const _channel = MethodChannel('dsh/android_vm');

  String _status = '查询中…';

  @override
  void initState() {
    super.initState();
    _refresh();
  }

  Future<void> _refresh() async {
    try {
      final result = await _channel.invokeMethod('status');
      if (!mounted) return;
      setState(() => _status = '$result');
    } catch (e) {
      if (!mounted) return;
      setState(() => _status = '不可用：$e');
    }
  }

  Future<void> _openScreen() async {
    try {
      await _channel.invokeMethod('openScreen');
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('打开失败：$e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Android 虚拟机')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('M1 骨架：vm-engine 模块 + dsh/android_vm 通道', textAlign: TextAlign.center),
              const SizedBox(height: 16),
              Text(_status, textAlign: TextAlign.center),
              const SizedBox(height: 24),
              ElevatedButton(onPressed: _refresh, child: const Text('刷新')),
              const SizedBox(height: 8),
              ElevatedButton(onPressed: _openScreen, child: const Text('打开虚拟机屏幕（占位）')),
            ],
          ),
        ),
      ),
    );
  }
}
