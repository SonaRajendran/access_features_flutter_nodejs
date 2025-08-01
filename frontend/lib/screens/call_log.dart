import 'package:flutter/material.dart';
import 'package:call_log/call_log.dart';
import 'package:permission_handler/permission_handler.dart';

class CallLogScreen extends StatefulWidget {
  const CallLogScreen({super.key});

  @override
  _CallLogScreenState createState() => _CallLogScreenState();
}

class _CallLogScreenState extends State<CallLogScreen> {
  Iterable<CallLogEntry> _callLogs = [];

  @override
  void initState() {
    super.initState();
    _fetchCallLogs();
  }

  Future<void> _fetchCallLogs() async {
    final status = await Permission.phone.request();
    if (status.isGranted) {
      final Iterable<CallLogEntry> logs = await CallLog.get();
      setState(() {
        _callLogs = logs;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Call Logs")),
      body: ListView.builder(
        itemCount: _callLogs.length,
        itemBuilder: (context, index) {
          final log = _callLogs.elementAt(index);
          return ListTile(
            title: Text(log.name ?? 'Unknown'),
            subtitle: Text('${log.number} | ${log.duration}s'),
          );
        },
      ),
    );
  }
}
