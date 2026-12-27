abstract class WidgetService {
  factory WidgetService(String type) {
    switch (type) {
      case 'a':
        return ConcreteWidgetServiceA();
      case 'b':
        return ConcreteWidgetServiceB();
      default:
        return DummyWidgetServiceA();
    }
  }
}

class ConcreteWidgetServiceA implements WidgetService {}
class ConcreteWidgetServiceB implements WidgetService {}
class DummyWidgetServiceA implements WidgetService {}

void main() {
  print(WidgetService('a').runtimeType);
  print(WidgetService('z').runtimeType);
}
