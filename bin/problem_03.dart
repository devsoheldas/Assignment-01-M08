// Abstract base class
abstract class Appliance {
  void turnOn();
  void turnOff();
}

// Subclass: Fan
class Fan extends Appliance {
  @override
  void turnOn() {
    print('Fan is now running.');
  }

  @override
  void turnOff() {
    print('Fan has been turned off.');
  }
}

// Subclass: Light
class Light extends Appliance {
  @override
  void turnOn() {
    print('Light is switched on.');
  }

  @override
  void turnOff() {
    print('Light is switched off.');
  }
}

void main() {
  Fan fan = Fan();
  Light light = Light();

  print('========== Appliance Control ==========');
  print('--- Fan ---');
  fan.turnOn();
  fan.turnOff();

  print('--- Light ---');
  light.turnOn();
  light.turnOff();
  print('---------------------------------------');
}