import 'dart:async'; // ۱. برای مدیریت استریم سنسور اضافه شد
import 'dart:math';
import 'package:flame_forge2d/flame_forge2d.dart';
import 'package:flutter/material.dart';
import 'package:sensors_plus/sensors_plus.dart'; // ۲. پکیج سنسور اضافه شد

class LogoPhysicsGame extends Forge2DGame {
  // ۳. متغیر برای نگهداری اشتراک سنسور
  StreamSubscription<AccelerometerEvent>? _accelSubscription;

  LogoPhysicsGame() : super(zoom: 1, gravity: Vector2(0, 150));

  @override
  Future<void> onLoad() async {
    final screenSize = camera.visibleWorldRect;
    
    final bl = Vector2(screenSize.bottomLeft.dx, screenSize.bottomLeft.dy);
    final br = Vector2(screenSize.bottomRight.dx, screenSize.bottomRight.dy);
    final tl = Vector2(screenSize.topLeft.dx, screenSize.topLeft.dy);
    final tr = Vector2(screenSize.topRight.dx, screenSize.topRight.dy);

    await world.add(Wall(bl, br));
    await world.add(Wall(bl, tl));
    await world.add(Wall(br, tr));
    // ۴. سقف را هم اضافه می‌کنیم که وقتی گوشی برعکس شد، دکمه‌ها بیرون نریزند
    await world.add(Wall(tl, tr)); 

    final logos = [
      _LogoData('Airbnb', Colors.redAccent),
      _LogoData('Meta', Colors.blue),
      _LogoData('Tesla', const Color.fromARGB(255, 223, 129, 133)),
      _LogoData('Google', const Color(0xFF34A853)),
      _LogoData('Apple', Colors.grey),
      _LogoData('Uber', Colors.black),
      _LogoData('Spotify', const Color(0xFF1DB954)),
      _LogoData('Netflix', const Color.fromARGB(255, 9, 229, 9)),
      _LogoData('Amazon', const Color(0xFFFF9900)),
      _LogoData('Microsoft', const Color(0xFF00A4EF)),
      _LogoData('PepsiCo', const Color(0xFF004B93)),
      _LogoData('Adobe', const Color(0xFFFF0000)),
      _LogoData('Samsung', const Color(0xFF1428A0)),
      _LogoData('Twitter', const Color(0xFF1DA1F2)),
      _LogoData('Nike', Colors.black),
      _LogoData('Coca-Cola', const Color.fromARGB(255, 203, 17, 128)),
      _LogoData('Intel', const Color(0xFF0071C5)),
      _LogoData('Discord', const Color(0xFF5865F2)),
      _LogoData('Slack', const Color(0xFF4A154B)),
      _LogoData('Oracle', const Color(0xFFF80000)),
      _LogoData('Visa', const Color(0xFF1A1F71)),
      _LogoData('Zoom', const Color(0xFF2D8CFF)),
      _LogoData('TikTok', Colors.black),
      _LogoData('IBM', const Color(0xFF006699)),
      _LogoData('YouTube', const Color(0xFFFF0000)),
    ];
    Random rnd = Random();
    for (var logo in logos) {
      await Future.delayed(const Duration(milliseconds: 150));
      double xPos = (rnd.nextDouble() * 15) - 7.5;
      
      world.add(LogoBody(
        text: logo.name,
        color: logo.color,
        position: Vector2(xPos, -30),
      ));
    }
  }

  // ۵. وقتی بازی روی صفحه سوار می‌شود، سنسور را روشن می‌کنیم
  @override
  void onMount() {
    super.onMount();
    _accelSubscription = accelerometerEvents.listen((event) {
      // داده‌های سنسور را می‌خوانیم و جاذبه را تغییر می‌دهیم
      // ضرب در 15 یا 20 می‌کنیم تا قدرت جاذبه با سایز بزرگ دکمه‌های شما همخوانی داشته باشد
      double newGravityX = -event.x * 20; 
      double newGravityY = event.y * 20;

      world.gravity = Vector2(newGravityX, newGravityY);
    });
  }

  // ۶. وقتی از بازی خارج می‌شویم، سنسور را خاموش می‌کنیم (برای باتری)
  @override
  void onRemove() {
    _accelSubscription?.cancel();
    super.onRemove();
  }
}

class _LogoData {
  final String name;
  final Color color;
  _LogoData(this.name, this.color);
}

class Wall extends BodyComponent {
  final Vector2 start;
  final Vector2 end;
  Wall(this.start, this.end);

  @override
  Body createBody() {
    final shape = EdgeShape()..set(start, end);
    final fixtureDef = FixtureDef(shape, friction: 0.3);
    final bodyDef = BodyDef(type: BodyType.static);
    return world.createBody(bodyDef)..createFixture(fixtureDef);
  }
}

class LogoBody extends BodyComponent {
  final String text;
  final Color color;
  final Vector2 position;

  LogoBody({required this.text, required this.color, required this.position});

  @override
  Body createBody() {
    final shape = PolygonShape();
    // ابعاد شما بسیار بزرگ است (50.5)، پس فیزیک سنگینی دارد
    shape.setAsBox(50.5, 25.5, Vector2.zero(), 0);

    final fixtureDef = FixtureDef(
      shape, 
      restitution: 0.2, 
      density: 1.0, 
      friction: 0.4
    );
    
    final bodyDef = BodyDef(
      position: position, 
      type: BodyType.dynamic, 
      angularDamping: 0.8
    );

    return world.createBody(bodyDef)..createFixture(fixtureDef);
  }

  @override
  void render(Canvas canvas) {
    final paint = Paint()..color = color;
    final rect = RRect.fromLTRBR(-50.5, -25.5, 50.5, 25.5, const Radius.circular(30));
    canvas.drawRRect(rect, paint);

    final textSpan = TextSpan(
      text: text,
      style: const TextStyle(
        color: Colors.white, 
        fontSize: 20.0, 
        fontWeight: FontWeight.bold
      ),
    );
    final tp = TextPainter(text: textSpan, textDirection: TextDirection.ltr);
    tp.layout();
    tp.paint(canvas, Offset(-tp.width / 2, -tp.height / 2));
  } 
}