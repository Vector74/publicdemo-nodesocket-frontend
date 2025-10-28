import 'package:flutter/material.dart';
import 'socket_manager.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Socket Frontend',
      home: SocketHomePage(),
    );
  }
}

class SocketHomePage extends StatefulWidget {
  const SocketHomePage({super.key});

  @override
  _SocketHomePageState createState() => _SocketHomePageState();
}

class _SocketHomePageState extends State<SocketHomePage> {
  late SocketManager socketManager;
  String connectionStatus = "Várakozás a csatlakozásra..."; // Csatlakozási státusz üzenet
  List<String> commandsLog = []; // Parancsok logja

  @override
  void initState() {
    super.initState();
    socketManager = SocketManager();

    socketManager.onConnectCallback = () {
      setState(() {
        connectionStatus = 'Csatlakozva a szerverhez';
      });
    };

    socketManager.onDisconnectCallback = () {
      setState(() {
        connectionStatus = 'Leválasztva a szerverről';
      });
    };

    socketManager.onCommandReceived = (command) {
      final currentTime = DateTime.now();
      final timeString = '${currentTime.hour}:${currentTime.minute}:${currentTime.second}';
      setState(() {
        commandsLog.add('[$timeString] Parancs: $command');
      });
    };

    socketManager.connect(); // Csatlakozás a szerverhez
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Socket Frontend'),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          ListTile(
            leading: Icon(FontAwesomeIcons.link, color: Colors.green), // Csatlakozás ikon
            title: Text(connectionStatus), // Csatlakozási státusz kiírása a képernyőre
          ),
          SizedBox(height: 20),
          Expanded(
            child: ListView.builder(
              itemCount: commandsLog.length,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: Icon(FontAwesomeIcons.forward, color: Colors.blue), // Parancs ikon
                  title: Text(commandsLog[index]), // Parancs kiírása
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}