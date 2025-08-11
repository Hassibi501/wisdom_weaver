import 'dart:convert';
import 'dart:io';
import 'dart:math';

// ignore: constant_identifier_names
enum FactCategory { sci_fi, philosophy, economics, politics, islam, general }

class Fact {
  // Most initialize properties either by hard coding it like e.g int id = 0;
  // Or you can initialize by creating a generative constructor

  int id;
  FactCategory category;
  String content;
  String source;
  int? year;
  List<String> tags;

  // Generative Constructor makes it so it guarantees that these properties will be assigned a value when an object is made.
  Fact(this.id, this.category, this.content, this.source, this.year, this.tags);

  // Named constructor for initializing data from a map
  Fact.fromMap(Map<String, dynamic> map)
    : id = map["id"] as int,
      category = FactCategory.values.byName(
        (map["category"] as String).replaceAll('-', '_'),
      ),
      content = map["content"] as String,
      source = map["source"] as String,
      year = map["year"] as int?,
      tags = (map["tags"] as List<dynamic>).map((e) => e.toString()).toList();

  @override
  String toString() {
    return '''
  Fact:
    ID: $id
    Category: $category
    Content: $content
    Source: $source
    Year: $year
    Tags: $tags
  ''';
  }
}

class FactRepository {
  // The field is private because of the leading underscore

  // late means that your telling dart that the variable is not initialized rn but it will be initialized later. We do this because its needed when you have to load data asynchronously (e.g from a file or the internet)

  // final means after the variable is initialized its value can't change, it's constant

  late final List<Fact> _allFacts;

  List<Fact> get allFacts => _allFacts;

  Future<void> loadFacts() async {
    final file = File("data/facts.json");
    final jsonString = await file.readAsString();
    final List<dynamic> factMaps = json.decode(jsonString);

    _allFacts = [];
    for (var factMap in factMaps) {
      _allFacts.add(Fact.fromMap(factMap));
    }
  }
}

Future<void> main() async {
  // THis is how to create an instance of a class
  final repository = FactRepository();

  // This calls the method loadFacts() thats asynchronous and it pauses execution until tall the facts are fully loaded from the json file.
  await repository.loadFacts();

  int option = 0;
  print("===================================");
  print("1. Get a random fact");
  print("2. Browse by category");
  print("3. Search facts");
  print("4. Exit");
  print("===================================");

  print("");
  while (option != 4) {
    print("");
    print("Please select one of the options from the menu (1-4):");
    String? input = stdin.readLineSync();

    try {
      if (input != null) {
        option = int.parse(input);
      }
    } on Exception catch (e) {
      print("Exception details: \n $e");
    } catch (e, s) {
      print("Exception details: \n $e");
      print("Stack tree: \n $s");
    }

    if (option == 1) {
      print(_getRandomFact(repository));
    } else if (option == 2) {
      print("browse by category");
    } else if (option == 3) {
      print("search facts");
    } else {
      print("Error: Please type a valid input (1-4).");
    }
  }
}

Fact _getRandomFact(FactRepository repository) {
  var random = Random();

  final allFacts = repository.allFacts;

  int min = 0;
  int max = allFacts.length - 1;

  int randomNumber = random.nextInt(max - min + 1) + min;

  final randomIndex = randomNumber;

  final randomFact = allFacts[randomIndex];

  return randomFact;
}
