import 'package:flutter/material.dart';

enum TrafficLightState {
  red,    
  yellow, 
  green,  
  off,    
}

class TrafficLightWidget extends StatefulWidget {
  const TrafficLightWidget({super.key});

  @override
  State<TrafficLightWidget> createState() => _TrafficLightWidgetState();
}

class _TrafficLightWidgetState extends State<TrafficLightWidget> {
  TrafficLightState _currentState = TrafficLightState.off;

  static const double _onOpacity = 1.0;
  static const double _offOpacity = 0.3;

  static const Duration _animationDuration = Duration(milliseconds: 500);

  void _toggleLight() {
    setState(() {
      switch (_currentState) {
        case TrafficLightState.off:
        case TrafficLightState.red:
          _currentState = TrafficLightState.green;
          break;
        case TrafficLightState.green:
          _currentState = TrafficLightState.yellow;
          break;
        case TrafficLightState.yellow:
          _currentState = TrafficLightState.red;
          break;
      }
      print('Current State: $_currentState');
    });
  }

  double _getOpacity(TrafficLightState lightColor) {
    double opacity = _offOpacity;
    if (_currentState == lightColor) {
      opacity = _onOpacity;
    }
    if (_currentState == TrafficLightState.off) {
      opacity = _offOpacity;
    }

    return opacity;
  }

  Widget _buildLight(Color color, TrafficLightState lightColor) {
    return AnimatedOpacity(
      opacity: _getOpacity(lightColor),
      duration: _animationDuration,
      child: Container(
        width: 100,
        height: 100,
        margin: const EdgeInsets.symmetric(vertical: 10.0),
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(_getOpacity(lightColor) == _onOpacity ? 0.8 : 0.1),
              blurRadius: _getOpacity(lightColor) == _onOpacity ? 15.0 : 5.0,
              spreadRadius: _getOpacity(lightColor) == _onOpacity ? 5.0 : 1.0,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        _buildLight(Colors.red, TrafficLightState.red),
        _buildLight(Colors.yellow, TrafficLightState.yellow),
        _buildLight(Colors.green, TrafficLightState.green),
        const SizedBox(height: 40),
        ElevatedButton(
          onPressed: _toggleLight,
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
            backgroundColor: Colors.blue,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8.0),
            ),
          ),
          child: const Text(
            'เปลี่ยนไฟ',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }
}