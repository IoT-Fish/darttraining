import 'package:command_runner/command_runner.dart';

void main(List<String> input) async {
  var commandRunner = CommandRunner();
  await commandRunner.run(input);
}
