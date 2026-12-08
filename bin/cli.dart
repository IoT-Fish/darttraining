import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:command_runner/command_runner.dart';

const version = "0.1.0";

void main(List<String> arguments) async {
  final verboseOption = Option(
    'verbose',
    type: OptionType.flag,
    abbr: 'v',
    help: 'Display extra logging info',
  );

  print('Defined option: ${verboseOption.name}');
  print('Usage: ${verboseOption.usage}');
}

void printUsage() { // Add this new function
  print(
    "The following commands are valid: 'help', 'version', 'search <ARTICLE-TITLE>'"
  );
}

void searchWiki (List<String>? args) async {
  final String articleTitle;

  if (args == null || args.isEmpty) {
    print('Please enter article title: ');
    final userInput = stdin.readLineSync();
    if (userInput == null || userInput.isEmpty) {
      print('Error! Invalid user input: $userInput');
      return;
    }
    articleTitle = userInput;
  } else {
    articleTitle = args.join(' ');
  }

  print("Searching Wiki for: $articleTitle");

  var article = await getWikiArticle(articleTitle); 
  print(article);
}

Future<String> getWikiArticle(String articleTitle) async {
  final url = Uri.https(
    'en.wikipedia.org', // Wikipedia API domain
    '/api/rest_v1/page/summary/$articleTitle', // API path for article summary
  );

  final response = await http.get(url);
  if (response.statusCode == 200) {
    return response.body;
  }

  return 'Error: Failed to fetch article "$articleTitle". Status code: ${response.statusCode}';
} 