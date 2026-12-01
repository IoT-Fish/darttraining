import 'dart:io';

const version = "0.1.0";

void main(List<String> arguments) {
  if (arguments.isEmpty || arguments.first == 'help') {
    printUsage();
  } else if (arguments.first == 'version') {
    print("Version: $version");
  } else if (arguments.first == 'search') {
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

void searchWiki (List<String>? args) {
  final String articleTitle;

  if (args == null || args.isEmpty) {
    print('Please enter article title: ');
    articleTitle = stdin.readLineSync() ?? '';
  } else {
    articleTitle = args.join(' ');
  }

  print("Searching Wiki for: $articleTitle");
  print('Loading results....');
  print('[pretend its wiki]');
}