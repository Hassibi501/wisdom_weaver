## Phase 1 Project: The "Wisdom Weaver" - An Interactive Console-Based Fact Explorer

This project will allow you to create a console application that explores interesting facts related to your chosen interests: sci-fi, philosophy, economics, and perhaps even some general knowledge. You'll be able to load data, browse facts, and even "learn" new ones, all while mastering the foundational Dart concepts.

The project will primarily output to the console, demonstrating Dart's capabilities without the visual complexities of Flutter. We will use a local JSON file to represent our data, which is a common format for data exchange (e.g., from APIs) and will allow us to use Dart's `dart:convert` library.

### Project Goal:

Develop a command-line Dart application that reads a collection of facts (from a JSON file), allows the user to browse them by category or search, and displays random facts. This will deeply exercise your understanding of Dart's core features.

### Setup and VS Code Tools Guide:

Let's start by setting up your environment correctly and understanding how to use VS Code for a pure Dart console application.

1.  **Open VS Code**: Launch Visual Studio Code.
2.  **Open Command Palette**: Press `Ctrl+Shift+P` (Windows/Linux) or `Cmd+Shift+P` (macOS) to open the Command Palette.
3.  **Create a New Dart Project**:
    -   Type `Dart: New Project` and select it.
    -   Choose `Console Application` from the options. This is crucial to avoid creating a Flutter project with UI files you don't need right now.
    -   Select a folder for your project (e.g., `C:\src\` or `~/projects/`).
    -   Name your project: `wisdom_weaver`.
4.  **Explore the Project Structure**:
    -   After creation, VS Code will open the new project. You'll see a `lib` folder and `bin` folder.
    -   Your main entry point for a console application will be `bin/wisdom_weaver.dart`. This file contains the `main()` function, which is where your program's execution begins.
    -   To see "Hello World" (or similar output): Open `bin/wisdom_weaver.dart`. You should see a basic `main` function with a `print` statement.
        
        ```
        void main(List<String> arguments) {
          print('Hello world!'); // This is how you print to the console!
        }
        
        ```
        
5.  **Running Your Dart Code in VS Code**:
    -   **From Terminal**: Open the integrated terminal in VS Code (`Ctrl+`` or`Cmd+``). Navigate to your project's root directory if you're not already there. Then, run: `dart run`. This will execute your `main()` function and print "Hello world!" to the terminal.
    -   **Using Run and Debug (VS Code)**: Click on the "Run and Debug" icon in the left sidebar (looks like a bug with a play button). At the top, you'll see a dropdown that often says "Dart & Flutter". Make sure it's selected, and then click the green "Play" button. This will run your application and show output in the "DEBUG CONSOLE" tab.
6.  **Debugging in VS Code**:
    -   **Breakpoints**: Click in the gutter (left of line numbers) next to any line of code (e.g., `print('Hello world!');`) to set a red dot, which is a breakpoint.
    -   **Run with Debugger**: Click the green "Play" button in the "Run and Debug" panel. Execution will pause at your breakpoint.
    -   **Stepping**: Use the controls at the top of the debug panel (Step Over, Step Into, Step Out, Continue) to navigate your code line by line. Observe variable values in the "Variables" pane. This is _invaluable_ for understanding how your code executes.

Now that your environment is set up and you know how to run and debug a basic Dart console app, let's dive into the project!

----------

### Project Specification: The "Wisdom Weaver"

This project is designed to integrate every Phase 1 Dart concept in a meaningful and practical way.

#### Data Set: `facts.json`

We'll create a simple JSON file named `facts.json` inside a `data` folder at the root of your project. This file will contain an array of fact objects.

**`data/facts.json` content:**

```
[
  {
    "id": 1,
    "category": "sci-fi",
    "content": "The speed of light in a vacuum is approximately 299,792,458 meters per second.",
    "source": "Physics Handbook",
    "year": 1905,
    "tags": ["physics", "light", "relativity"]
  },
  {
    "id": 2,
    "category": "philosophy",
    "content": "Cogito, ergo sum (I think, therefore I am) is a philosophical proposition by René Descartes.",
    "source": "Discourse on the Method",
    "year": 1637,
    "tags": ["descartes", "epistemology"]
  },
  {
    "id": 3,
    "category": "economics",
    "content": "Supply and demand is an economic model of price determination in a market.",
    "source": "Principles of Economics",
    "year": 1890,
    "tags": ["market", "microeconomics"]
  },
  {
    "id": 4,
    "category": "islam",
    "content": "The Quran is the central religious text of Islam, believed by Muslims to be a revelation from God.",
    "source": "Islamic Texts",
    "year": null,
    "tags": ["holy book", "religion"]
  },
  {
    "id": 5,
    "category": "sci-fi",
    "content": "A black hole is a region of spacetime where gravity is so strong that nothing—no particles or even electromagnetic radiation such as light—can escape from it.",
    "source": "General Relativity",
    "year": 1915,
    "tags": ["astronomy", "cosmology"]
  },
  {
    "id": 6,
    "category": "politics",
    "content": "Democracy is a system of government where citizens exercise power either directly or through elected representatives.",
    "source": "Various Political Theories",
    "year": null,
    "tags": ["government", "civics"]
  }
]

```

#### Project Structure:

Your project will reside in the `wisdom_weaver` directory.

-   `bin/wisdom_weaver.dart`: The main entry point for your application.
-   `lib/fact.dart`: Defines the `Fact` class and potentially `FactCategory` (enum).
-   `lib/fact_repository.dart`: Handles loading and managing the facts.
-   `lib/utils.dart`: Contains utility functions (e.g., for user input).
-   `data/facts.json`: Your dataset.

----------

### Detailed Instructions for Phase 1 Concepts Implementation:

Follow these steps, implementing each concept as indicated. Use comments (`//`, `/* */`, `///`) to explain your code, especially where you apply a new concept.

**Step 1: Project Initialization and "Hello World" (Already covered in setup)**

-   You've already created the console project using `dart create console` and ran `print('Hello world!');`. This demonstrates the `main()` function and basic console output.

**Step 2: Defining Data Structure with Classes and Built-in Types** In `lib/fact.dart`:

1.  **Define `FactCategory` Enum**:
    -   Create an `enum` called `FactCategory` to represent the categories of facts (e.g., `sci_fi`, `philosophy`, `economics`, `politics`, `islam`, `general`).
    -   _Concept_: **Enums**.
    -   _Useful Use_: Provides a type-safe way to represent a fixed set of categories, improving code readability and preventing typos.
2.  **Define `Fact` Class**:
    -   Create a class named `Fact` to model a single fact entry.
    -   This class should have the following properties: `id` (int), `category` (FactCategory), `content` (String), `source` (String), `year` (int?), and `tags` (List).
        -   _Concept_: **Classes & Objects** (blueprint for facts).
        -   _Concept_: **Built-in Types** (`int`, `String`, `bool` implicitly if you use comparisons later, `num` if you ever use a generic number type, `List`).
        -   _Concept_: **Nullable Types** (`int?` for `year` and other optional fields if any, as some facts might not have a year).
    -   **Generative Constructor**: Create a constructor that takes all required properties as parameters. Use `this.propertyName` shorthand for initializing formal parameters.
        -   _Concept_: **Generative Constructors**.
        -   _Concept_: **Initializing Formal Parameters**.
    -   **Named Constructor `fromMap`**: Create a named constructor `Fact.fromMap(Map<String, dynamic> map)` that takes a map (parsed from JSON) and constructs a `Fact` object from it.
        -   Handle potential `null` values from the JSON map for `year` using null-aware operators (e.g., `map['year'] as int?`).
        -   Handle `tags` by casting to `List<dynamic>` and then mapping to `List<String>`.
        -   _Concept_: **Named Constructors**.
        -   _Concept_: **Map** (used for JSON data).
        -   _Concept_: **Null-Aware Operators** (`?.`, `??`, `?[]`, `?..` not applicable yet but will be later if chained operations) and **Null-Assert Operator** (`!`, use sparingly as it bypasses null safety).
    -   **Override `toString()` Method**: Override the `toString()` method to provide a readable string representation of a `Fact` object. Use string interpolation.
        -   _Concept_: **Methods** (overriding).
        -   _Concept_: **String Interpolation**.
        -   _Concept_: **@override annotation**.

**Step 3: Data Loading and Repository with Asynchronous Programming** In `lib/fact_repository.dart`:

1.  **Import necessary libraries**: `dart:convert` for JSON parsing and `dart:io` for file operations (reading `facts.json`).
2.  **`FactRepository` Class**:
    -   Create a class `FactRepository`.
    -   **Private Field**: Define a private `List<Fact>` field (e.g., `_allFacts`) to store the loaded facts. Make it `late final`.
        -   _Concept_: **Variables** (`late final` for a field initialized asynchronously).
        -   _Concept_: **List** (collection).
    -   **Asynchronous `loadFacts()` Method**:
        -   Create an `async` method `Future<void> loadFacts()` that reads `data/facts.json`.
        -   Inside, use `File('data/facts.json').readAsString()` which returns a `Future<String>`. `await` its result.
        -   Use `jsonDecode()` (from `dart:convert`) to parse the JSON string into a `List<dynamic>`.
        -   Iterate over this list and create `Fact` objects using your `Fact.fromMap` named constructor, adding them to `_allFacts`.
        -   _Concept_: **Asynchronous Programming** (`async`, `await`, `Future`).
        -   _Concept_: **Loops** (`for-in` loop for iterating over the list of raw facts).
        -   _Concept_: **jsonDecode** (from `dart:convert`).
    -   **Getter for Facts**: Provide a `List<Fact> get allFacts => _allFacts;` getter.
        -   _Concept_: **Getters**.

**Step 4: Interactive User Experience and Control Flow** In `bin/wisdom_weaver.dart`:

1.  **Instantiate `FactRepository`**: Create an instance of `FactRepository`.
2.  **Call `loadFacts()`**: Call `repository.loadFacts()` using `await` in your `main` function (remember to mark `main` as `async`).
3.  **Main Application Loop**:
    -   Implement a `while` loop that continues until the user chooses to exit.
    -   Inside the loop, display a menu of options to the user (e.g., "1. Get a random fact", "2. Browse by category", "3. Search facts", "4. Exit").
    -   Read user input from the console (`stdin.readLineSync()`). Handle potential `null` input safely.
    -   Use a `switch` statement or `if-else if` chain to handle user choices.
        -   _Concept_: **Control Flow Statements** (`while`, `if`, `switch` statements/expressions).
        -   _Concept_: **`stdin.readLineSync()`** (from `dart:io` for user input, remember to import `dart:io`).
        -   _Concept_: **`print()`** (for displaying output and menu).
    -   **Error Handling**: Wrap the main logic of your `main` function with a `try-catch` block to gracefully handle any potential exceptions during file reading or JSON parsing. Print an informative error message.
        -   _Concept_: **Error Handling** (`try-catch`, `Exception`, `Error`, `StackTrace`).
4.  **Helper Functions**:
    -   Create a function `_getRandomFact(FactRepository repository)` that returns a random `Fact`.
        -   Use `dart:math` for random number generation.
        -   _Concept_: **Functions** (return types, parameters).
    -   Create a function `_browseByCategory(FactRepository repository)`:
        -   Display available categories (iterate over your `FactCategory` enum values).
        -   Prompt the user to enter a category.
        -   Filter the `_allFacts` list to find facts matching the chosen category.
        -   _Concept_: **Collections** (filtering `List` data).
    -   Create a function `_searchFacts(FactRepository repository)`:
        -   Prompt the user for a search term.
        -   Filter facts whose content or tags contain the search term (case-insensitive).
        -   _Concept_: **String methods** (e.g., `toLowerCase()`, `contains()`).
        -   _Concept_: **Operators** (e.g., `==`, `||`, `&&` for logic).

**Step 5: Advanced Dart Concepts Integration**

1.  **`var` vs. `final` Usage**:
    
    -   Use `final` for variables whose values won't change after initialization (e.g., the `FactRepository` instance, parsed JSON data, `Fact` properties in its constructor).
    -   Use `var` for local variables where their value might change, or when type inference makes the type obvious and the variable is mutable (e.g., user input string, loop counters).
    -   _Useful Use_: `final` helps enforce immutability where appropriate, preventing accidental modification and making code more predictable. `var` provides conciseness when the type is clear.
2.  **Collections - Sets and Spread Operators**:
    
    -   When displaying unique categories available in your facts, convert `_allFacts.map((fact) => fact.category).toSet()` to get a `Set` of unique categories. Then iterate over this set for display.
    -   _Concept_: **Set** (unordered, unique elements).
    -   If you wanted to combine tags from multiple facts into a single list without duplicates, you could use a spread operator with a `Set` for deduplication. While not strictly necessary for this project, consider where `...` or `...?` could be used.
        -   _Concept_: **Spread Operator**.
        -   _Useful Use_: Efficiently handle collections of unique items.
3.  **Dart 3.0+ Features (Patterns & Records, Switch Expressions)**:
    
    -   **Records**: When a function needs to return multiple values, use a Record instead of a Map or a custom class if the structure is ad-hoc. For example, a function that attempts to parse user input could return `(bool success, String? errorMessage)`.
        
        ```
        (bool, String?) parseInput(String input) {
          try {
            int value = int.parse(input);
            return (true, null);
          } catch (e) {
            return (false, 'Invalid input: $e');
          }
        }
        // In main:
        var (isValid, message) = parseInput(userInput);
        if (!isValid) print(message);
        
        ```
        
        -   _Concept_: **Records**.
        -   _Useful Use_: Concise way to group multiple values from a function, especially when destructuring.
    -   **Switch Expressions (as an alternative to switch statements)**: If you have a function that maps a category enum to a display string, `switch` expressions are concise:
        
        ```
        String getCategoryDisplayName(FactCategory category) => switch (category) {
              FactCategory.sci_fi => 'Science Fiction',
              FactCategory.philosophy => 'Philosophy',
              FactCategory.economics => 'Economics',
              FactCategory.politics => 'Politics',
              FactCategory.islam => 'Islam',
              FactCategory.general => 'General Knowledge',
            };
        
        ```
        
        -   _Concept_: **Switch Expressions**.
        -   _Useful Use_: Makes simple conditional logic more expressive and can guarantee exhaustiveness for enums.
    -   **Patterns (Object Patterns and Wildcard Patterns)**: When filtering or searching, you can use patterns. For example, in your `_searchFacts` or `_browseByCategory` functions, when iterating through facts, you could use an object pattern to quickly access properties:
        
        ```
        for (final Fact(category: factCategory, content: factContent) in repository.allFacts) {
          // You now have factCategory and factContent variables
          if (factCategory == FactCategory.sci_fi) {
            print(factContent);
          }
        }
        
        ```
        
        And if you only care about certain parts or want to ignore a variable:
        
        ```
        if (fact is Fact(category: FactCategory.sci_fi, content: String _)) { // Wildcard _
          print('Found a sci-fi fact!');
        }
        
        ```
        
        -   _Concept_: **Patterns** (matching, validating, destructuring).
        -   _Concept_: **Wildcard Pattern** (`_`).
        -   _Useful Use_: Streamlines data extraction and conditional logic, making code more readable for complex checks.
4.  **Optional but Recommended: Mixins or Inheritance (for "useful use")**
    
    -   **Mixins**: Create a simple mixin, e.g., `LoggerMixin`, that provides a `log(String message)` method. Have your `FactRepository` class `with LoggerMixin`.
        
        ```
        mixin LoggerMixin {
          void log(String message) {
            print('[LOG] $message');
          }
        }
        
        class FactRepository with LoggerMixin {
          // ...
          Future<void> loadFacts() async {
            log('Attempting to load facts from data/facts.json');
            // ... rest of your loading logic
            log('Facts loaded successfully!');
          }
        }
        
        ```
        
        -   _Concept_: **Mixins**.
        -   _Useful Use_: Reuses code across different classes without needing common inheritance, e.g., for logging, validation, or common utility functionality.
    -   **Inheritance**: If you wanted to differentiate between types of facts (e.g., `HistoricalFact` with a `date` field and `PhilosophicalQuote` with an `author` field), you could create a base `Fact` class and extend it. For a simple Phase 1 project, this might be a bit much, but consider it as a future refactoring.
        -   _Concept_: **Inheritance (`extends`)**.
        -   _Useful Use_: Models "is-a" relationships, allowing common behavior to be shared and specialized.

**Important Considerations and Best Practices:**

-   **Effective Dart Guidelines**: While coding, try to keep in mind the "Effective Dart" guidelines. Focus on good style and documentation initially. For example, use `///` for documentation comments on your classes, methods, and enums. This makes your code self-documenting.
-   **Conciseness**: Aim for economical code, not dense code. Use features like arrow syntax for single-expression functions if they improve readability.
-   **Don't Over-rely on Packages Initially**: Stick to core Dart libraries (`dart:core`, `dart:io`, `dart:convert`, `dart:math`) as much as possible for this phase.
-   **Incremental Development**: Implement one concept at a time. Test it, make sure it works, then move to the next. This prevents you from getting lost again.
-   **`pubspec.yaml`**: For a console app, you might not add many dependencies. However, you'll see a `pubspec.yaml` file in your project. This file is crucial for managing your project's metadata and dependencies. For now, you mainly need to understand its existence.

----------

### Phase 1 Concept Checklist for "Wisdom Weaver":

Upon completion, ensure you have actively used and understood the following:

-   [ ] **Hello World & `main()` function**
-   [ ] **Variables**: `var` vs. `final`
-   [ ] **Built-in Types**: `int`, `double` (maybe for some hypothetical numeric fact), `String`, `bool`, `num` (if needed for a generic number)
-   [ ] **Operators**: Basic arithmetic, relational (e.g., `==`, `!=`, `<`, `>`), logical (`&&`, `||`)
-   [ ] **Comments**: `//`, `/* */`, `///`
-   [ ] **Collections**: `List`, `Set`, `Map`
-   [ ] **Collection Literals and Spread Operators**
-   [ ] **Control Flow Statements**: `for`, `while`, `do-while` (optional), `break` (optional), `continue` (optional), `if`, `switch` statements/expressions
-   [ ] **Classes & Objects**
-   [ ] **Constructors**: Generative, Named (e.g., `fromMap`), Factory (optional if you want to cache facts, but likely overkill for Phase 1), Constant (optional), Redirecting (optional)
-   [ ] **Methods, Getters, Setters** (if you create a setter for a mutable property, but generally prefer immutability)
-   [ ] **Inheritance (`extends`)** (optional, use if you differentiate fact types)
-   [ ] **Mixins (`with`)** (optional, e.g., `LoggerMixin`)
-   [ ] **Enums**
-   [ ] **`@override` annotation**
-   [ ] **Sound Null Safety**: Nullable types (`?`), Null-aware operators (`?.`, `??`), Null-assert operator (`!`, used cautiously)
-   [ ] **Asynchronous Programming**: `Future`, `async`, `await` (for file I/O)
-   [ ] **`Stream`** (optional, not strictly needed for this console app, but understand its purpose for a sequence of events). (You can mention this as "future learning" if the project doesn't naturally fit it).
-   [ ] **Dart 3.0+ Features**: Patterns & Records, `switch` expressions, Class Modifiers (`sealed` - just conceptual understanding for this phase).

This project will give you a hands-on experience with the core concepts of Dart. When you've completed it, you'll have a practical understanding of how to structure a Dart program, handle data, and manage control flow.

Once you feel you've completed this project and incorporated all the necessary elements, let me know, and I can create a quiz to test your comprehension of these Phase 1 Dart fundamentals!
