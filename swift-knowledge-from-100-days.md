# What I Know About Swift

Based on the Swift-only part of Hacking with Swift's `100 Days of SwiftUI`, with SwiftUI-specific UI material intentionally excluded.

## Scope

This file covers:

- the Swift fundamentals taught in the course's Swift introduction block,
- the language features that are core to later iOS work,
- a small appendix of non-UI Swift/Foundation patterns that also show up later in the course.

This file does not cover:

- SwiftUI views,
- layout,
- modifiers,
- property wrappers used only for UI,
- app lifecycle and interface building.

## Swift-Only Course Map

The current public syllabus for the Swift foundation section is:

1. Day 1: variables, constants, strings, and numbers
2. Day 2: Booleans, string interpolation, and checkpoint 1
3. Day 3: Arrays, dictionaries, sets, and enums
4. Day 4: type annotations and checkpoint 2
5. Day 5: if, switch, and the ternary operator
6. Day 6: loops, summary, and checkpoint 3
7. Day 7: functions, parameters, and return values
8. Day 8: default values, throwing functions, and checkpoint 4
9. Day 9: closures, passing functions into functions, and checkpoint 5
10. Day 10: structs, computed properties, and property observers
11. Day 11: access control, static properties and methods, and checkpoint 6
12. Day 12: classes, inheritance, and checkpoint 7
13. Day 13: protocols, extensions, and checkpoint 8
14. Day 14: optionals, nil coalescing, and checkpoint 9
15. Day 15: Swift review

## 1. Basic Values and Types

- I know Swift is type-safe: every value has a specific type.
- I know Swift usually uses type inference, so I often do not need to write the type explicitly.
- I know `var` creates a variable and `let` creates a constant.
- I know constants are preferred when a value should not change.
- I know the basic scalar types: `String`, `Int`, `Double`, and `Bool`.
- I know integer literals can use underscores for readability, such as `1_000_000`.
- I know `Double` is used for decimal numbers.
- I know strings can be single-line or multi-line.
- I know Swift strings are values, not C-style mutable character buffers.
- I know string interpolation uses `\(value)` inside a string.
- I know `Bool` stores `true` or `false`.
- I know type annotations are useful when inference is unclear or when I want to be explicit.

```swift
let name = "Bilol"
var score = 0
let pi = 3.14159
let isReady = true
let bigNumber = 1_000_000

let city: String = "Rome"
let temperature: Double = 21.5
```

## 2. Collections and Grouped Data

- I know arrays store ordered collections and allow duplicate values.
- I know sets store unique values and are useful for fast membership checks.
- I know dictionaries store key-value pairs.
- I know dictionary lookups can return `nil` if the key does not exist.
- I know dictionaries can use a default value when reading.
- I know tuples group a fixed number of values into one compound value.
- I know enums let me define a fixed set of possible cases.
- I know enums make code safer than passing around raw strings.
- I know arrays, sets, and dictionaries can all be empty, and sometimes their type must be declared explicitly.

```swift
var numbers = [1, 2, 3]
var uniqueNumbers = Set([1, 2, 2, 3])
var capitals = ["Italy": "Rome", "France": "Paris"]

let user = (name: "Bilol", age: 21)

enum Direction {
    case north
    case south
    case east
    case west
}
```

Useful reminders:

- Arrays: ordered, duplicates allowed.
- Sets: unordered, duplicates not allowed.
- Dictionaries: lookup by key.
- Tuples: fixed shape, good for returning or bundling related values.
- Enums: model states and choices clearly.

## 3. Type Annotations and Type Thinking

- I know Swift often infers types correctly, but explicit annotations are still important.
- I know type annotations help with empty collections such as `[Int]()`, `Set<String>()`, and `[String: Int]()`.
- I know type annotations make intent clearer in interview or contest code.
- I know mixing `Int` and `Double` requires conversion rather than automatic coercion.

```swift
let age: Int = 21
let height: Double = 1.82
let tags: [String] = []
let seen: Set<Int> = []
let counts: [String: Int] = [:]
```

## 4. Operators and Expressions

- I know Swift supports standard arithmetic operators: `+`, `-`, `*`, `/`, `%`.
- I know comparison operators include `==`, `!=`, `<`, `<=`, `>`, `>=`.
- I know logical operators include `&&`, `||`, and `!`.
- I know `+=`, `-=`, and similar shorthand operators update values in place.
- I know string concatenation uses `+`.
- I know operator results still follow types, so integer division behaves differently from floating-point division.

```swift
let a = 10
let b = 3
let quotient = a / b       // 3
let remainder = a % b      // 1
let precise = 10.0 / 3.0   // 3.333...
```

## 5. Conditions and Branching

- I know `if`, `else if`, and `else` are used for conditional logic.
- I know conditions must evaluate to `Bool`.
- I know `switch` is useful when comparing one value against several cases.
- I know `switch` in Swift is more powerful and safer than in many languages.
- I know the ternary operator is a short form of `if/else` when choosing between two values.
- I know complex logic is often clearer with `switch` or early returns than with deeply nested `if` statements.

```swift
if score > 90 {
    print("Excellent")
} else if score > 70 {
    print("Good")
} else {
    print("Keep practicing")
}

switch direction {
case .north:
    print("Up")
case .south:
    print("Down")
case .east:
    print("Right")
case .west:
    print("Left")
}

let message = isReady ? "Go" : "Wait"
```

## 6. Loops and Iteration

- I know `for-in` loops iterate over ranges and collections.
- I know `while` loops run while a condition remains true.
- I know `break` exits a loop early.
- I know `continue` skips the current iteration and moves to the next one.
- I know `_` can be used when the loop variable is not needed.
- I know closed ranges use `...` and half-open ranges use `..<`.
- I know labeled loops can be used when breaking out of nested loops.

```swift
for i in 1...5 {
    print(i)
}

for _ in 1...3 {
    print("Repeat")
}

var countdown = 3
while countdown > 0 {
    print(countdown)
    countdown -= 1
}
```

## 7. Functions

- I know functions let me reuse logic and avoid repetition.
- I know functions can take parameters and return values.
- I know return types are written after `->`.
- I know parameter labels are part of Swift's readable function-call style.
- I know I can use `_` to omit an external parameter label when needed.
- I know functions can return tuples when more than one piece of information is needed.
- I know functions can call other functions, which supports composition.

```swift
func greet(person name: String) -> String {
    "Hello, \(name)"
}

func add(_ a: Int, _ b: Int) -> Int {
    a + b
}

func minMax(_ values: [Int]) -> (min: Int, max: Int)? {
    guard let first = values.first else { return nil }
    var low = first
    var high = first

    for value in values.dropFirst() {
        if value < low { low = value }
        if value > high { high = value }
    }

    return (low, high)
}
```

## 8. Parameters, Defaults, and Error Handling

- I know function parameters can have default values.
- I know default values reduce repeated boilerplate at the call site.
- I know some functions can `throw` errors.
- I know thrown errors must be handled with `do/catch`, `try`, `try?`, or `try!`.
- I know `try?` converts a throwing result into an optional.
- I know `try!` should be used only when failure is impossible or intentionally fatal.
- I know error handling is explicit in Swift.

```swift
func printTimesTable(for number: Int, end: Int = 12) {
    for i in 1...end {
        print("\(i) x \(number) = \(i * number)")
    }
}

enum PasswordError: Error {
    case short
    case obvious
}

func checkPassword(_ password: String) throws -> String {
    if password.count < 5 { throw PasswordError.short }
    if password == "12345" { throw PasswordError.obvious }
    return "OK"
}

do {
    let result = try checkPassword("secret123")
    print(result)
} catch {
    print("Password error:", error)
}
```

## 9. Closures

- I know closures are functions I can store in variables or pass around.
- I know closures can take parameters and return values.
- I know closures can be passed into functions.
- I know trailing closure syntax is used when the last argument is a closure.
- I know Swift supports shorthand closure parameters like `$0`, `$1`.
- I know closures can capture values from the surrounding scope.
- I know closures are heavily used with sorting, filtering, mapping, and async APIs.
- I know functions can accept other functions because functions are values too.

```swift
let sayHello = {
    print("Hello")
}

let multiply: (Int, Int) -> Int = { a, b in
    a * b
}

let names = ["Taylor", "Bilol", "Alex"]
let sortedNames = names.sorted { $0 < $1 }
```

Common closure ideas I know:

- passing a closure into a function,
- returning a closure from a function,
- capturing values from surrounding scope,
- using trailing closure syntax to keep code readable.

## 10. Structs

- I know `struct` is a value type.
- I know structs are one of Swift's core ways to model data.
- I know structs can contain stored properties and computed properties.
- I know structs can contain methods.
- I know methods that modify the struct must be marked `mutating`.
- I know computed properties calculate a value instead of storing it directly.
- I know property observers like `willSet` and `didSet` react to changes.
- I know custom initializers let me control how an instance is created.
- I know Swift often prefers structs over classes unless shared identity is needed.

```swift
struct Employee {
    var name: String
    var vacationDays: Int

    var remainingVacationDescription: String {
        "\(name) has \(vacationDays) vacation days left."
    }

    mutating func takeVacation(days: Int) {
        vacationDays -= days
    }
}
```

Property observer example:

```swift
struct Game {
    var score = 0 {
        didSet {
            print("Score is now \(score)")
        }
    }
}
```

## 11. Access Control and Type-Level Members

- I know Swift uses access control to restrict visibility.
- I know common access levels include `private`, `fileprivate`, `internal`, and `public`.
- I know `private` is useful for hiding implementation details.
- I know `static` properties and methods belong to the type itself, not to an instance.
- I know type-level members are useful for shared constants, counters, factories, and utility methods.

```swift
struct AppConstants {
    static let maxLoginAttempts = 3
}

struct BankAccount {
    private var funds = 0

    mutating func deposit(_ amount: Int) {
        funds += amount
    }
}
```

## 12. Classes and Inheritance

- I know `class` is a reference type.
- I know copying a class instance copies the reference, not the underlying object.
- I know classes can have methods, properties, and initializers just like structs.
- I know classes can inherit from other classes.
- I know subclasses can override methods from their parent class.
- I know `final` prevents further inheritance.
- I know classes are useful when identity and shared mutable state matter.
- I know unlike structs, classes do not get a free memberwise initializer.

```swift
class Vehicle {
    func travel() {
        print("Moving")
    }
}

class Car: Vehicle {
    override func travel() {
        print("Driving")
    }
}

final class SecureStore {
}
```

Struct vs class summary I know:

- Structs are value types.
- Classes are reference types.
- Structs are copied by value.
- Classes share the same underlying object across references.
- Structs are often safer by default.
- Classes are useful when shared identity is required.

## 13. Protocols

- I know protocols define required properties and methods.
- I know a protocol describes what something can do, not what it is.
- I know types conform to protocols to promise specific behavior.
- I know protocol-oriented design is a major Swift style.
- I know protocol requirements can specify `get` or `get set` for properties.

```swift
protocol Identifiable {
    var id: String { get }
}

struct User: Identifiable {
    let id: String
}
```

## 14. Extensions

- I know extensions let me add functionality to existing types.
- I know extensions are good for organizing code and adding helper methods.
- I know extensions cannot add stored properties.
- I know extensions can add computed properties, methods, initializers, and protocol conformances.
- I know extensions are often used to keep related logic together.

```swift
extension String {
    func trimmed() -> String {
        trimmingCharacters(in: .whitespacesAndNewlines)
    }
}
```

## 15. Optionals

- I know optionals represent values that may or may not exist.
- I know `String?` means either a `String` or `nil`.
- I know Swift forces me to handle optionals explicitly before using them.
- I know this helps avoid null-reference bugs.
- I know optional binding uses `if let` or `guard let`.
- I know force unwrapping with `!` is dangerous unless I am absolutely sure a value exists.
- I know `??` provides a default when an optional is `nil`.
- I know optional chaining uses `?.` to continue safely through optional values.
- I know implicitly unwrapped optionals (`String!`) exist, but should be used carefully.

```swift
let username: String? = "Bilol"

if let username {
    print("Hello, \(username)")
}

let nickname: String? = nil
let displayName = nickname ?? "Anonymous"

let names = ["Vincent", "Pablo", "Claude"]
let firstUppercased = names.first?.uppercased()
```

## 16. Review-Level Ideas I Should Be Comfortable Explaining

- I know the difference between `let` and `var`.
- I know the difference between `Int` and `Double`.
- I know when to choose an array, set, dictionary, tuple, or enum.
- I know how to branch using `if` and `switch`.
- I know how to write `for` and `while` loops.
- I know how to write functions with labels, parameters, and return values.
- I know how default parameters and thrown errors work.
- I know what closures are and why trailing closure syntax is common.
- I know why structs are usually preferred over classes in Swift.
- I know what protocols and extensions are for.
- I know how to unwrap optionals safely.

## 17. Small Non-UI Swift/Foundation Extras That Also Show Up Later

These are not the core Day 1-15 Swift block, but they are still useful non-UI things that appear later in the course.

- I know `Double("3.14")` returns an optional because parsing can fail.
- I know arrays can be shuffled with `.shuffled()`.
- I know I can pick a random element with `.randomElement()`, which returns an optional.
- I know strings can be split using methods such as `components(separatedBy:)`.
- I know whitespace can be removed with `trimmingCharacters(in:)`.
- I know files inside an app bundle can be loaded with `Bundle.main.url(forResource:withExtension:)`.
- I know file contents can be read with `String(contentsOf:)`.

```swift
let amount = Double("12.5") ?? 0

let words = "one two three".components(separatedBy: " ")
let randomWord = words.randomElement()

let cleaned = "  hello  ".trimmingCharacters(in: .whitespacesAndNewlines)
```

## 18. My Swift Mental Model

- Swift tries to be safe, explicit, and readable.
- The language wants me to model data clearly with types.
- Value semantics matter a lot, especially with structs.
- Optionals and error handling force me to think about failure.
- Protocols and extensions help me write flexible, organized code.
- Closures are everywhere in modern Swift.
- Good Swift code usually looks intentional rather than clever.

## 19. What I Should Practice Next

- Write small functions from scratch without autocomplete.
- Solve array and dictionary problems in Swift.
- Get comfortable with closures and optionals under time pressure.
- Explain value vs reference semantics out loud.
- Practice structs, classes, protocols, and extensions until I can use them naturally.
- Be able to convert problem statements into types and functions quickly.

## Sources

- Hacking with Swift course page: <https://www.hackingwithswift.com/100/swiftui>
- Public syllabus mirror with day-by-day Swift section: <https://www.classcentral.com/course/hackingwithswift-100-swiftui-98570>
- Cross-check notes: <https://www.joekotlan.com/100-days/>
- Cross-check notes: <https://www.alvinmilton.com/100-days-of-swiftui-day-1/>
- Cross-check notes: <https://dev.to/zeitschlag/100-days-of-swiftui-day-2-1ef7>
- Cross-check notes: <https://binaryspritz.com/swift/2024/06/20/my-journey-for-100-days-of-swiftui.html>
