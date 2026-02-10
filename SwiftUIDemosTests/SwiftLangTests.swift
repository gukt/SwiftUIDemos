//
//  SwiftLangTests.swift
//  SwiftUIDemosTests
//
//  Created by Gu Kaitong  on 2023/9/14.
//

import XCTest

final class SwiftLangTests: XCTestCase {
    override func setUpWithError() throws {
        // Put setup code here. This method is called before the invocation of each test method in the class.
    }

    override func tearDownWithError() throws {
        // Put teardown code here. This method is called after the invocation of each test method in the class.
    }

    func testExample() throws {
        // This is an example of a functional test case.
        // Use XCTAssert and related functions to verify your tests produce the correct results.
        // Any test you write for XCTest can be annotated as throws and async.
        // Mark your test throws to produce an unexpected failure when your test encounters an uncaught error.
        // Mark your test async to allow awaiting for asynchronous code to complete. Check the results with assertions afterwards.
    }

    func test11() {
        func findIndex<T: Equatable>(of valueToFind: T, in array: [T]) -> Int? {
            for (index, value) in array.enumerated() {
                if value == valueToFind {
                    return index
                }
            }
            return nil
        }
    }

    func testAutoclouse() {
        var customersInLine = ["Chris", "Alex", "Ewa", "Barry", "Daniella"]
        print(customersInLine.count)
        // Prints "5"

        let customerProvider = { customersInLine.remove(at: 0) }
        print(customersInLine.count)
        // Prints "5"

        print("Now serving \(customerProvider())!")
        // Prints "Now serving Chris!"
        print(customersInLine.count)
        // Prints "4"
    }

    func testTypeCastingAny() {
        var things: [Any] = []

        things.append(0)
        things.append(0.0)
        things.append(42)
        things.append(3.14159)
        things.append("hello")
        things.append((3.0, 5.0))
//        things.append(Movie(name: "Ghostbusters", director: "Ivan Reitman"))
        // 闭包表达式是什么？
        things.append { (name: String) -> String in "Hello, \(name)" }

        for thing in things {
            switch thing {
            case 0 as Int:
                print("zero as an Int")
            case 0 as Double:
                print("zero as a Double")
//                case 0: // Error: Type 'Any' cannot conform to 'Equatable'
//                    print("0")
//                case 0.0: // Error: Type 'Any' cannot conform to 'Equatable'
//                    print("0.0")
            case let someInt as Int:
                print("an integer value of \(someInt)")
            case let someDouble as Double where someDouble > 0:
                print("a positive double value of \(someDouble)")
            case is Double:
                print("some other double value that I don't want to print")
            case let someString as String:
                print("a string value of \"\(someString)\"")
            case let (x, y) as (Double, Double):
                print("an (x, y) point at \(x), \(y)")
//            case let movie as Movie:
//                print("a movie called \(movie.name), dir. \(movie.director)")
            case let stringConverter as (String) -> String:
                print(stringConverter("Michael"))
            default:
                print("something else")
            }
        }

        print(things)
    }

    func test1() {
        struct ShoppingListItem {
            var name: String?
            var quantity: Int = 0
            var purchased = false
        }

        let item1 = ShoppingListItem()
        let item2 = ShoppingListItem(quantity: 10)
        let item3 = ShoppingListItem(name: "Wine")
        let item4 = ShoppingListItem(purchased: true)
        print(item1, item2, item3, item4)

        struct Person {
            var name: String = "John"
            var age: Int = 0
            var gender: Int = 0
            var info: String?
        }

        struct Point {
            var x: Int = 0
            var y: Int = 0
            private var z: Int = 0
        }

//        extension Point {
//            init(x: Int) {
//                self.init(x: 10, y: 10, z: 10)
//            }
//        }

        var p1 = Point()
        print(p1.x)
        print(p1.y)
//        print(p1.z) // Error: 'z' is inaccessible due to 'private' protection level

//        Point()
//        Point(y: 0)
//        Point(x: <#T##Int#>, y: <#T##Int#>)

//        Person(name: "John", age: 18)

        // MARK: - Person#v1

        // Swift 会为 struct 中的 public 存储属性自动合成构造器

//        struct Person {
//            var name: String = "Joe"
//        }
//        let p1 = Person()
//        let p2 = Person(name: "John")

        // MARK: - Person#v2

//        struct Person {
//            // name 为 public 的，Swift 将自动为其合成一个初始化器 Person(name:)
//            // 你可以在外部使用 Person(name: "John") 来实例化
//            var name: String
//        }
//        let p1 = Person

//        struct Person {
//            private var name: String
//
//            init(name: String) {
//                self.name = name
//            }
//        }

//        let p1 = Person(name: "John")
    }

    // MARK: - Stable TestCases

    /// https://useyourloaf.com/blog/swift-stride-quick-guide/
    func testStrideable() {
        // stride 返回一个序列，从 from（包含） 到 to（不包含），步长由 by 参数指定。
        // 如果序列中包含值，则第一个值为 from；
        // 当 from 等于 to 时，序列是不包含值的，此时什么都不会输出，请看下面的例子
        // 除了 stride(from:to:by:) 外，还有 stride(from:through:by:)
        // Prints: 0 2 4 6
        for i in stride(from: 0, to: 8, by: 2) {
            print(i)
        }

        // Prints: 0 2 4 6 8
        for i in stride(from: 0, through: 8, by: 2) {
            print(i)
        }

        // 序列中不包含任何值，因为 to 等于 from，
        // Prints: Nothing
        for i in stride(from: 0, to: 0, by: 2) {
            print(i)
        }

        // Prints: 0 -2 -4 -6
        for i in stride(from: 0, to: -8, by: -2) {
            print(i)
        }

        let sequence: StrideTo = stride(from: 0, to: 8, by: 2)
        print(sequence.underestimatedCount)
    }

    // MARK: - Performance Testing

    func testPerformanceExample() throws {
        // This is an example of a performance test case.
        measure {
            // Put the code you want to measure the time of here.
        }
    }
}
