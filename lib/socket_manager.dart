import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;
import 'command_enum.dart';
import 'call_request.dart';
import 'call_handler.dart'; // Importáljuk a CallHandler osztályt

class SocketManager {
  late IO.Socket socket;
  Function? onConnectCallback;  // Csatlakozási callback
  Function? onDisconnectCallback; // Leválasztási callback
  Function? onCommandReceived; // Parancs fogadási callback

  // Szerver csatlakozása
  Future<void> connect() async {
    // Appsettings betöltése
    final String response = await rootBundle.loadString('assets/appsettings.json');
    final Map data = await json.decode(response);
    
    String url = data['server']['url'];
    int port = data['server']['port'];

    // Konfiguráljuk a socket kapcsolatot
    socket = IO.io('$url:$port', <String, dynamic>{
      'transports': ['websocket'],
      'autoConnect': false,
    });

    socket.connect();

    // Csatlakozási események kezelése
    socket.onConnect((_) {
      if (onConnectCallback != null) {
        onConnectCallback!();
      }
    });

    socket.onDisconnect((_) {
      if (onDisconnectCallback != null) {
        onDisconnectCallback!();
      }
    });

    // Parancsok fogadása
    socket.on('command', (commandData) {

      if (commandData['command'] == CommandEnum.call.toString().split('.').last) {
        CallRequest callRequest = CallRequest.fromJson(commandData['data']);
        
        // Hívás indítása
        CallHandler.makePhoneCall(callRequest.phone);
        
        // Parancs fogadása callback-en keresztül
        if (onCommandReceived != null) {
          onCommandReceived!(callRequest.phone);
        }
      }
    });
  }
}