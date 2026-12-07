import 'dart:io';
import 'package:http/http.dart' as http;

const version = "0.1.0";

void main(List<String> arguments) {
  if (arguments.isEmpty || arguments.first == 'help') {
    printUsage();
  } else if (arguments.first == 'version') {
    print("Version: $version");
  } else if (arguments.first == 'wiki') {
    final searchFor = arguments.length > 1 ? arguments.sublist(1) : null;
    searchWiki(searchFor);
  } else {
    printUsage();
  }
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