//
//  UserDefaultsTests.swift
//  SwiftUIDemosTests
//
//  Created by Gu Kaitong  on 2023/12/3.
//

import XCTest

final class UserDefaultsTests: XCTestCase {
    override func setUpWithError() throws {
        // Put setup code here. This method is called before the invocation of each test method in the class.
    }

    override func tearDownWithError() throws {
        // Put teardown code here. This method is called after the invocation of each test method in the class.
    }

    func test1() throws {
        let defaults = UserDefaults.standard
        // String,Integer, Double, Float, URL
        defaults.set("hello", forKey: "Hello")
        defaults.set(true, forKey: "UseTouchID")
        defaults.set(Date.now, forKey: "LastUpdatedAt")
        defaults.set(18, forKey: "Age")
        defaults.set(0.618, forKey: "GoldPoint")
        defaults.set(CGFloat.pi, forKey: "PI")
        defaults.set(URL(string: "documents"), forKey: "DocumentsURL")
        // Array
        defaults.set(["foo", 1, Date.now], forKey: "MiscArray1")
        // Dictionary
        let dict = ["Name": "Paul", "Country": "UK"]
        defaults.set(dict, forKey: "SavedDict")

        // Output: defaults:  <NSUserDefaults: 0x600000c01800>
        print("defaults: ", defaults)
        // 使用 dictionaryRepresentation() 方法，可以将 UserDefaults 中的所有数据以字典的形式返回
        print(defaults.dictionaryRepresentation())
        // 如果觉得使用上面的一次输出太多，我们还可以指定要输出哪些 keys
        print("👉🏻", defaults.dictionaryWithValues(forKeys: ["Hello", "PI", "Age", "GoldPoint", "MiscArray1", "SavedDict"]))

        // Read values
        print(defaults.string(forKey: "Hello")) // Optional("hello")
        print(defaults.bool(forKey: "UseTouchID")) // true, 如果使用 string(forKey: "UseTouchID") 来读取 UseTouchID（ bool 型的值），返回：Optional("1")

        print(defaults.value(forKey: "LastUpdatedAt")) // Optional(2023-12-03 04:30:32 +0000),注意：没有 date(forKey:) 这个方法，要读取保存的 Date 值，需要使用 value(forKey:)
        print(defaults.object(forKey: "LastUpdatedAt")) // Optional(2023-12-03 04:32:58 +0000)，好像通过 object（forkey：） 也是可以访问到保存的 Date 值的。

        print(defaults.string(forKey: "Age")) // Optional("18")
        print(defaults.string(forKey: "GoldPoint")) // Optional("0.618")
        print(defaults.string(forKey: "PI")) // Optional("3.141592653589793")
        print(defaults.url(forKey: "DocumentsURL")) // Optional(documents)
        print(defaults.array(forKey: "MiscArray1")) // Optional([foo, 1, 2023-12-03 04:29:46 +0000])
        print(defaults.dictionary(forKey: "SavedDict")) // Optional(["Country": UK, "Name": Paul])
    }

    func testPerformanceExample() throws {
        // This is an example of a performance test case.
        self.measure {
            // Put the code you want to measure the time of here.
        }
    }
}
