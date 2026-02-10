//
//  MiscTests.swift
//  SwiftUIDemosTests
//
//  Created by ktgu on 2023/6/18.
//

import XCTest
import SwiftUI

protocol MySequence {
    associatedtype Iterator: IteratorProtocol
    typealias Element = Iterator.Element
}

protocol P {}
extension String: P {}


final class MiscTests: XCTestCase {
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

    func test1() {
        let s1 = "foo"
        let char1: Character = "A"
        let n1 = 0
        let f1: Float = 0.0
        let d1 = 0.0
        let b1 = false
        let tuple1 = (404, "Not Found")
        let arr1: [Int] = [1, 2]
        let set1: Set<Int> = [1, 2, 3]
        let dict1: [Int: String] = [1: "foo", 2: "bar"]
        let date1 = Date()
        let range1: ClosedRange<Int> = 1 ... 5

        let foo = "foo"
        let bar = "bar"
        print(foo, bar, separator: ", ")
    }

    /// 测试数字字面量
    /// https://docs.swift.org/swift-book/documentation/the-swift-programming-language/thebasics#Numeric-Literals
    func testNumericLiteral() {
        let decimalInteger = 17
        let binaryInteger = 0b10001 // 17 in binary notation
        let octalInteger = 0o21 // 17 in octal notation
        let hexadecimalInteger = 0x11 // 17 in hexadecimal notation

        print(decimalInteger, binaryInteger, octalInteger, hexadecimalInteger)

        // 1.25 * 10^2
        let n1 = 1.25e2
        // 1.23 / 10^2
        let n2 = 1.25e-1

        // 15 * 2^2 = 60
        let n3 = 0xFp2
        // 15 / 2^2 = 3.75
        let n4 = 0xFp-2

        print(n1, n2, n3, n4)
    }

    func testTupleBasicUsage() {
        // 使用括号定义元组
        let http404Error = (404, "Not Found")

        // 使用元组进行解构赋值
        let (statusCode, statusMessage) = http404Error
        print(http404Error, statusCode, statusMessage)

        // 不需要赋值的变量可以使用 _代替
        let (justTheStatusCode, _) = http404Error
        print("The status code is \(justTheStatusCode)")

        // 可以使用多个 _ 以忽略多个不需要读取的变量
        let tuple2 = ("foo", 1, false)
        let (v1, _, _) = tuple2
        print(v1)

        // self 表示自身变量
        print("http404Error.self", http404Error.self, http404Error == http404Error.self)
        // Prints 'http404Error.self (404, "Not Found") true'

        // 或者，使用从零开始的索引号访问元组中的单个元素值:
        print("The status code is \(http404Error.0)")
        // Prints "The status code is 404"
        print("The status message is \(http404Error.1)")
        // Prints "The status message is Not Found"

        // 我们可以命名元组中的单个元组
        // 使用了命名元组，就好像在使用一个类型实例，
        // 但是元组是很灵活的，不用实现定义类型属性,也不用初始化类型实例等繁琐操作，
        // 使用元组，可以直接而明确地表示多个不同名称和类型的数据，这在函数返回多个值时非常有用。
        let http200 = (code: 200, message: "OK")
        print("http200", http200, http200.code, http200.message)
        // Prints 'http200 (code: 200, message: "OK") 200 OK'
    }

    /// 测试可选类型 (Optional type)，可选绑定 (Optional Binding) 等
    func testOptionalBasicUsage() {
        let possibleNumber = "123"
        // Int 构造函数可以返回一个可选类型，因为不是所有的字符串都可以解析成数值类型
        let convertedNumber = Int(possibleNumber)
        // 👆 convertedNumber 被自动推断为 Int? （可选类型）

        // 一旦你判断了某个值确实存在，你就可以在可选变量后面加上感叹号(!) 来读取值，
        // 这个过程叫做：Force unwrapping（强制展开）
        if convertedNumber != nil {
            print("convertedNumber has an integer value of \(convertedNumber!).")
        }
        // Prints "convertedNumber has an integer value of 123."
    }

    func testOptionalBinding() {
        let possibleNumber = "123"

        // 使用 Optional Binding 判断某个可选变量是否存在值，如果存在，就将他们读取到零时的变量或常量中
        // 这经常在 if 或 while 语句中使用，比如：
        // 这里可以使用 let 或 var 定义临时常量或变量，它们的作用于范围只在这个 if 语句内
        if let actualNumber = Int(possibleNumber) { // <- 如果有值，就将其赋值给临时变量 actualNumber
            print("The string \"\(possibleNumber)\" has an integer value of \(actualNumber)")
        } else {
            print("The string \"\(possibleNumber)\" couldn't be converted to an integer")
        }
        // Prints "The string "123" has an integer value of 123"

        // 在一个 if 语句中，可以同时包含多个可选绑定 (Optional Binding)，使用逗号分隔
        // 而且还可以使用前面求值过的变量进行条件判断
        // NOTE: 对于 if 语句中存在多个可选绑定，以及可能还存在 Boolean 条件判断时，
        // 如果任意一个 Optional binding 返回 nil 或 条件判断返回 false，都不会进入 if 语句块
        if let firstNumber = Int("4"), let secondNumber = Int("42"), firstNumber < secondNumber, secondNumber < 100 {
            print("\(firstNumber) < \(secondNumber) < 100")
        }
        // Prints "4 < 42 < 100"

        // 不会进入 if 语句块，因为 firstNumber 返回 nil
        if let firstNumber = Int("4a"), let secondNumber = Int("42"), firstNumber < secondNumber, secondNumber < 100 {
            print("\(firstNumber) < \(secondNumber) < 100")
        }

        // 不会进入 if 语句块，因为 secondNumber 返回 nil
        if let firstNumber = Int("4"), let secondNumber = Int("42xx"), firstNumber < secondNumber, secondNumber < 100 {
            print("\(firstNumber) < \(secondNumber) < 100")
        }
    }

    func testThrowError() {
        func canThrowError() throws {
            // ...
        }

        func makeASandwich() throws {
            // ...
        }

        // 当调用一个可能抛出错误的方法时，需要在调用语句前面加上 try 关键字，不然会出现编译错误：
        // Call can throw, but it is not marked with 'try' and the error is not handled
        // canThrowError() // <- 取消注释看看

        // try canThrowError() 必须放在 do ... catch 语句中处理异常，否则会抛出以下编译错误：
        // Errors thrown from here are not handled
        // try canThrowError() // <- 取消注释看看

        // do 语句后面可以带多个 catch 语句，以捕捉不同类型的错误
        do {
            try canThrowError()
            // no errors throw
        } catch {
            // an error was thrown
        }
        // other catch blocks
    }

    func testRange() {
        // 这个表示闭区间：包含 1 和 5
        let range1 = 1 ... 5 // <- let range1: ClosedRange<Int>

        // 这个表示半开区间：包含 1，但不包含 5
        let range2: Range<Int> = 1 ..< 5 // <- let range2: Range<Int>

        print(range1, range2)
    }

    func testArray() {
        var arr1 = [1, 2, 3]
        // append 一个元素
        arr1.append(4)
        // append 多个元素
        arr1.append(contentsOf: [5, 6])
        // append 多个元素的快捷方式（使用 + 运算符）
        arr1 += [7, 8]
        print("arr1", arr1)

        // 更新单个元素或某个范围内的元素
        var arr2 = [1, 2, 3, 4, 5, 6]
        arr2[0] = 10
        // 更新一个范围，等效于先删除该范围内的所有元素，再插入指定的元素集合
        arr2[1 ... 3] = [11, 12]
        print("arr2", arr2)
        // Prints 'arr2 [10, 11, 12, 5, 6]'

        var arr3 = [1, 2, 3, 4, 5, 6]
        arr3.insert(7, at: 0)
        // 插入多个元素，at 不能超过 endIndex，否则会抛出运行时异常
        arr3.insert(contentsOf: [8, 9], at: arr3.endIndex)
        print("arr3", arr3)
        // Prints 'arr3 [7, 1, 2, 3, 4, 5, 6, 8, 9]'

        var arr4 = [1, 2, 3]
        arr4.remove(at: 0)
    }

    func testIterable() {
        let numbers = [1, 2, 3]
        for name in numbers {
            print(name)
        }

        for index in numbers.indices {
            print(numbers[index])
        }

        let names = ["foo", "bar", "baz"]
        for (index, name) in names.enumerated() {
            print(index, name)
        }

        let person: [String: Any] = ["john": 18, "joe": "17 years old", "tom": 19]
        for (key, value) in person {
            print(key, value)
        }

        for n in 101 ... 103 {
            print(n)
        }

        let minuteInterval = 5
        // stride 是步幅，跨越的意思
        // 表示在 [0, 60] 区间内间隔 5 取出数字序列后遍历
        for tickMark in stride(from: 0, to: 60, by: minuteInterval) {
            print(tickMark)
            // render the tick mark every 5 minutes (0, 5, 10, 15 ... 45, 50, 55)
        }
    }

    func testSet1() {
        let houseAnimals: Set = ["🐶", "🐱"]
        let farmAnimals: Set = ["🐮", "🐔", "🐑", "🐶", "🐱"]
        let cityAnimals: Set = ["🐦", "🐭"]

        print(houseAnimals.isSubset(of: farmAnimals))
        // Prints 'true'

        print(farmAnimals.isSuperset(of: houseAnimals))
        // Prints 'true'

        // 检测两个集合是否没有共同的元素 （disjoint: 不相交的）
        print(farmAnimals.isDisjoint(with: cityAnimals))
        // Prints 'true'

        let set1: Set<Int> = [1, 2, 3, 4, 5]
        let set2: Set<Int> = [1, 2, 3]
        let set3: Set<Int> = [1, 2, 3]

        // set2 是 set1 的子集
        print(set2.isSubset(of: set1))
        // Prints true

        // set2 是 set1 的真子集（因为 set1 除了包含 set2 的元素外，还有额外的元素）
        print(set2.isStrictSubset(of: set1))
        // Prints true

        // set2 和 set3 元素个数相同，也返回 true
        print(set2.isSubset(of: set3))
        // Prints true

        // 但是 isStrictSubset 需要判断是否还包含额外的元素，因此这里返回 false
        print(set2.isStrictSubset(of: set3))
        // Prints false

        // 当然了，和自身对，使用 isStrictSubset 永远放回 false
        print(set2.isStrictSubset(of: set2))
        // Prints false
    }

    func testDictionary() {
        // 创建空 dict
        var namesOfIntegers: [Int: String] = [:]

        // 使用字面量进行初始化，类似于 JSON 语法，只是外层用的是 [] 而不是 {}
        var airports: [String: String] = ["YYZ": "Toronto Pearson", "DUB": "Dublin"]
        print(airports)

        // 赋值
        airports["LHR"] = "London Heathrow"
        print(airports)

        // 赋值的另一种写法：使用 updateValue(_:forKey:) 方法
        // 如果 key 不存在，就插入新的 key-value pair；如果已存在，则更新
        // 该方法会在成功更新后返回一个 old 值 (Optional 类型）
        // 本例中，因为 DEB 键存在，所以 oldValue 有值
        if let oldValue = airports.updateValue("Dublin Airport", forKey: "DUB") {
            print("The old value for DUB was \(oldValue).")
        }
        // Prints "The old value for DUB was Dublin."
    }

    func testSelfAndselfAndType2() {
        class Animal {
            class func run() {
                // self 指向运行时的具体类型
                print("\(self) is running")
            }

            static func run2() {
                print("Invoking run2")
                // Self 指向运行时具体的类型，因此当我们需要调用某个静态方法时，就用 Self 来调用
                self.run()
                // 运行这个效果是相同的，都是调用静态方法 run。
                // 这就很疑惑了，为什么这样呢？
                self.run()

                print("Self.self == self", Self.self == self)
            }

            // TODO: 今日脑子有点搞糊涂了，明日清醒时再看
            static func run3() {
                let runtimeConcreteType1: Animal.Type = self
                let runtimeConcreteType2: Self.Type = Self.self

                runtimeConcreteType1.run()
                runtimeConcreteType2.run()
                self.run()
                Self.run()

//                let runtimeConcreteType3: Self.Type = Self.self
//                runtimeConcreteType3.run()
            }
        }

        class Cat: Animal {}

//        let cat1: Animal = Animal()
//        let cat2: Cat = Cat()
//        let cat3:Animal = Cat()

        // 类型的静态成员中，self 执行运行时实际的类型
        Animal.run()
        // Prints Animal is running
        Cat.run()
        // Prints Cat is running

//        Animal.run2()
        Cat.run2()
    }

    func test201() {
        let name = "foo"
        let s2 = "hello: \(name)"
        let s3 = "bar" as LocalizedStringKey
    }

    func testSelfAndselfAndType1() {
        class Student {
            var name: String = ""
            static let maxNameLength = 10

            static func m2() {}

            static func m1() {
                print(self.maxNameLength == self.maxNameLength)
                // Prints true

                // 在 self.m1() 方法上提示：Function call causes an infinite recursion，这是因为会导致无限循环
                // 但为什么不在 Self.m1() 上不提示会有无限循环调用问题呢？
                // print(self.m1(), Self.m1()) <- Function call causes an infinite recursion

                print(self.m2() == self.m2())
                // Prints true

                // 下面一行代码在 Self 上提示编译错误：Expected member name or constructor call after type name
                // 意思是：在类型名称上，预期的行为是要有对 “成员名称” 或 “构造函数” 的调用
                // 奇怪了，这里为什么 self 上不提示编译错误呢？
                // print(self == Self) <- 在 Self 上有编译错误: Expected member name or constructor call after type name

                print(">>>")

                // 根据提示，在 Self 上加上 .self 看看这两个是否相等，
                print(Self.self == self)
                // Prints true
                print(Student.self == self)
                // Prints true
                print(Student.self == Self.self)
                // Prints true

                print("<<<")

//                self.maxNameLength
//                self.m1()
//                self.self
//                self.init()
//
//                Self.maxNameLength
//                Self.m1()
//                Self.self
//                Self.Type
//                Self.init()
            }
        }

        class SuperClass {
            func f1() {}
            func f2() {}

            static func m1() {
                let instance1 = SuperClass()
                instance1.f1()
//                let res = f1(instance1 as! Self)

                print(Self.self == self)
            }
        }

        class Subclass: SuperClass {}

        Student.m1()

        print(SuperClass.self)
        print(Subclass.self)

        // 不能这么比较：type(of: SuperClass.self) == SuperClass.Type
        // 因为右边表示类型，不能用于比较
        print(type(of: SuperClass.self))
        // Prints SuperClass.Type
        print(type(of: Subclass.self))
        // Prints Subclass.Type

        SuperClass.m1()
        Subclass.m1()
    }

    /// 测试类型静态属性以及
    ///
    ///  See also:
    ///  - https://docs.swift.org/swift-book/documentation/the-swift-programming-language/properties/#Type-Property-Syntax
    func testTypePropertyWithStaticAndClassModifier() {
        class Animal {
            // 对于 “类型存储属性”（Type stored properties），只能用 static 来修饰，
            // 不可以使用 class 将其修饰为子类可 override 其实现 (implementation)，
            // 因为对于存储属性来说，声明和赋值同时完成，不存在实现的问题，只有计算属性有实现的概念
            static var type = "动物"
            // 对于 “类型计算属性” (Type computed properties), 可以使用 staic 也可以使用 class 来修饰
            // 使用 class 修饰的 Type computed properties 的目的是使得子类可以修改其实现
            class var type2: String { "动物" }
        }

        class Cat: Animal {
            override class var type2: String { "Cat" }
        }

        // 由于 type 就是在 Animal 这个父类上定义的，所以当然是打印出 “动物”
        print(Animal.type)
        // Prints 动物

        // Cat.type 等效于 Animal.type
        print(Cat.type)
        // Prints 动物

        // type2 就是在 Animal 这个父类上定义的，所以当然打印出 “动物”
        print(Animal.type2)
        // Prints 动物

        // Cat 子类对 type2 这个 Type stored property 进行了 override，所以打印出 “Cat”
        print(Cat.type2)
        // Prints Cat
    }

    /// https://docs.swift.org/swift-book/documentation/the-swift-programming-language/declarations/#Type-Alias-Declaration
    func testTypealiases() {
        // 为一个已存在的类型定义一个别名
        typealias Age = Int
        typealias VoidCallback = () -> Void

        func printHello() {
            print("Hello")
        }

        let callback: VoidCallback = printHello
        let age: Age = 10

        print("age", age)
        callback()
        printHello()

        // 类型别名可以有泛型参数
        typealias StringDictionary<V> = [String: V]
        let dictionary1: StringDictionary<Int> = ["foo": 1, "bar": 2]
        let dictionary2: [String: Int] = dictionary1

        // 类型不匹配
        // Cannot assign value of type 'StringDictionary<Int>' (aka 'Dictionary<String, Int>') to type '[String : String]'
        // let dictionalry3: [String: String] = dictionary1

        print(dictionary1, dictionary2)
        // Prints ["foo": 1, "bar": 2] ["foo": 1, "bar": 2]

        // 定义类型别名时，可以省略已存在类型上的泛型参数
        typealias Dict = Dictionary
        let dict1: Dict<String, Int> = ["foo": 1, "bar": 2]
        print(dict1)
        // Prints ["foo": 1, "bar": 2]
    }

    func testTypealiasInsideTheProtocol() {
        // where 写起来有点长
        func sum<T: MySequence>(_ sequence: T) -> Int where T.Iterator.Element == Int {
            return 0
        }

        // 在 MySequence 里定义了一个 typealias Element，所以 where 可以直接用这个更短更简练的类型
        func sum2<T: MySequence>(_ sequence: T) -> Int where T.Element == Int {
            return 0
        }
    }

    /// https://stackoverflow.com/a/36587136
    func testToStringEquivalent() {
        // 等效于 Java 里的重写 toString()
        struct Student: CustomStringConvertible {
            var name: String
            var age: Int
            // 定义这个
            var description: String { "\(self.name)-\(self.age)" }
        }

        let joe = Student(name: "Joe", age: 18)
        print(joe)
        // Prints Joe-18
        print(String(describing: joe))
        // Prints Joe-18
    }

    /// https://developer.apple.com/documentation/swift/type(of:)
    func testTypeof() {
        class Smiley {
            // 定义一个 “类型计算属性” text
            class var text: String {
                return ":)"
            }
        }

        class EmojiSmiley: Smiley {
            // 子类重写父类的类型计算属性：text
            override class var text: String {
                return "😀"
            }
        }

        func printSmileyInfo(_ value: Smiley) {
            // 我们想打印出 “类型计算属性” text 的值，但是我们不能在实例对象上访问 text 属性，因为 text 是静态成员
            // 就像下面这样：
            // print(value.text) // <- Static member 'text' cannot be used on instance of type 'Smiley'
            // 可以直接在 Smiley 或 EmojiSmiley 上调用静态成员 text，

            print(Smiley.text)
            // Prints :)
            print(Smiley.self.text)
            // Prints :)
            print(EmojiSmiley.text)
            // Prints 😀

            // 从上面的输出可以看出，我们必须明确地指定类型名上调用，
            // 这不是我们希望的，我们期望动态获取 value 参数的类型，这时就需要用到 type(of:) 函数了
            // 该函数返回 value 运行时实际的类型的元类型 （MetaType），
            // 也就是 Smiley.Type（请从 Quick Help 面板中查看 smileyType 变量的类型）
            // 在这个 MetaType 上就可以调用静态成员。
            let smileyType = type(of: value)
            print("Smile!", smileyType.text)
            // Prints Smile! 😀
        }

        let emojiSmiley = EmojiSmiley()
        printSmileyInfo(emojiSmiley)
    }

    /// https://developer.apple.com/documentation/swift/type(of:)#Finding-the-Dynamic-Type-in-a-Generic-Context
    func testGetGenericTypeInfoByTypeof() {
        func printGenericInfo<T>(_ value: T) {
            let t = type(of: value)
            print("'\(value)' of type '\(t)'")
        }

        let stringAsP: P = "Hello!"

        // 变量 stringAsP 的实际值是一个字符串，虽然它遵循了协议 P，
        // 但我们期望得到的是 String 而不是它遵循的哪些协议
        //
        printGenericInfo(stringAsP)
        // Prints 'Hello!' of type 'P'

        func betterPrintGenericInfo<T>(_ value: T) {
            //
            let t = type(of: value as Any)
            print("'\(value)' of type '\(t)'")
        }

        betterPrintGenericInfo(stringAsP)
        // Prints 'Hello!' of type 'String'
    }

    func testEnum1() {
//        enum MyDerection {
//            case east
//            case sourth
//            case west
//            case north
//        }
//        print("MyDerection.self", MyDerection.self)

        struct Student {
            var name: String = "foo"

            func say() {
                print("###I am \(self) ###")
            }
        }

        // Constant 'res' inferred to have type '()', which may be unexpected
        // () 是元组类型吧？在一个没有显示返回值的函数调用中，返回的值类型是什么？通过测试看起来应该是没有任何元素的元组类型
        // TODO: 元组类型的字面量如何表示？是不是就是 ()
        let res: () = Student().say()
        let res2 = (1, "foo")
        print("res", res)
        print("res2", res2)
    }

    func testPerformanceExample() throws {
        // This is an example of a performance test case.
        self.measure {
            // Put the code you want to measure the time of here.
        }
    }
}
