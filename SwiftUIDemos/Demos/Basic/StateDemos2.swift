//
//  StateDemos2.swift
//  SwiftUIDemos
//
//  Created by Gu Kaitong  on 2023/11/7.
//

import SwiftUI

// MARK: - StateDemos21

struct Person: Identifiable {
    let id: Int
    var name: String
}

class PersonStore: ObservableObject {
    @Published var persons: [Person] = [
        .init(id: 1, name: "John"),
        .init(id: 2, name: "Jack")
    ]

    func removePerson(_ person: Person) {
        persons.removeAll { $0.id == person.id }
    }
}

struct StateDemos21: View {
    @StateObject var store = PersonStore()

    init() {
        print("👉🏻 StateDemos21: init.")
    }

    var body: some View {
        let _ = Self._printChanges()
        let _ = print("StateDemos21: Computing body.")

        NavigationStack {
            List {
                ForEach($store.persons) { person in
                    NavigationLink(person.name.wrappedValue) {
                        PersonDetail(person: person)
                    }
                }
            }
        }
        .environmentObject(store)
    }

    struct PersonDetail: View {
        @Binding var person: Person
        @EnvironmentObject private var store: PersonStore
        @Environment(\.dismiss) private var dismiss

        init(person: Binding<Person>) {
            print("👉🏻 PersonDetail: init.")
            self._person = person
        }

        var body: some View {
            let _ = Self._printChanges()
            let _ = print("PersonDetail: Computing body.", person)

            VStack {
                Text(person.name).font(.largeTitle)

                Button("Delete") {
                    print("Deleting the person #\(person)")
                    store.removePerson(person)
                }

                Button("Delete 2") {
                    // 调用 dismiss 就是从 navigation stack 中 pop 栈顶的页面，也就是返回到上一页
                    dismiss()
                    store.removePerson(person)
                }
            }
            .navigationTitle(person.name)
            .navigationBarTitleDisplayMode(.large)
        }
    }
}

// MARK: - StateDemos22

struct StateDemos22: View {
//    private var persons = ["Jack", "Joe"]
    private var persons = ["Jack"]

    init() {
        print("👉🏻 StateDemos22: init.")
    }

    var body: some View {
        let _ = Self._printChanges()
        let _ = print("StateDemos22: Computing body.")

        NavigationStack {
            List(persons, id: \.self) { person in
                NavigationLink(person) {
                    PersonDetail(person: person)
                }
            }
            .onAppear(perform: {
                print("List appearing.")
            })
            .onDisappear {
                print("List disappearing.")
            }

//            NavigationLink(persons[0]) {
//                PersonDetail(person: persons[0])
//            }
        }
    }

    struct PersonDetail: View {
        var person: String

        init(person: String) {
            self.person = person
            print("👉🏻 PersonDetail: init.", person, self.person.hashValue)
        }

        var body: some View {
            let _ = Self._printChanges()
            let _ = print("PersonDetail: Computing body.", person)

            Text(person)
        }
    }
}

/// 演示使用 NavigationLink(_:value:) 结合 navigationDestination(for:destination:) 以避免在循环体内将每个 Cell 点击后需要调整到的目标视图都初始化（注意：是初始化实例，而非计算 body）一遍的问题。
/// 虽然小的结构体初始化是非常高效的，只要我们不要将繁重的计算任务放到视图初始化逻辑中。但是能避免还是尽量避免。使用本例这种方式要优于之前的直接在 NavigationLink 中指定 destination 视图的方式。
struct StateDemos22_1: View {
    private var persons = ["Jack", "Joe"]

    init() {
        print("👉🏻 StateDemos22_1: init.")
    }

    var body: some View {
        let _ = Self._printChanges()
        let _ = print("StateDemos22_1: Computing body.")

        NavigationStack {
            List(persons, id: \.self) { person in
                NavigationLink(person, value: person)
            }
            // 让 navigationDestination 作为父级。
            .navigationDestination(for: String.self) { person in
                // 直到被触发后才会初始化。
                PersonDetail(person: person)
            }
        }
    }

    struct PersonDetail: View {
        var person: String

        init(person: String) {
            self.person = person
            print("👉🏻 PersonDetail: init.", person, self.person.hashValue)
        }

        var body: some View {
            let _ = Self._printChanges()
            let _ = print("PersonDetail: Computing body.", person)

            Text(person)
        }
    }
}

/// 实验证明：toggle 只会
struct StateDemos23_1: View {
    @State private var enabled = false

    init(enabled: Bool = false) {
        self.enabled = enabled
        print("StateDemos23_1: init.")
    }

    var body: some View {
        let _ = Self._printChanges()
        let _ = print("StateDemos23_1: Computing body.")

        VStack {
            Toggle("Enabled", isOn: $enabled)
            ToggleView(isOn: $enabled)
        }.padding()
    }

    struct ToggleView: View {
        @Binding var isOn: Bool

        init(isOn: Binding<Bool>) {
            self._isOn = isOn
            print("ToggleView: init.")
        }

        var body: some View {
            let _ = Self._printChanges()
            let _ = print("ToggleView: Computing body.")

            Toggle("Enabled", isOn: $isOn)
        }
    }
}

//
struct StateDemos23: View {
    @State private var enabled = false

    init(enabled: Bool = false) {
        self.enabled = enabled
        print("StateDemos23: init.")
    }

    var body: some View {
        let _ = Self._printChanges()
        let _ = print("StateDemos23: Computing body.")

        ToggleView(isOn: $enabled)
    }

    struct ToggleView: View {
        @Binding var isOn: Bool

        init(isOn: Binding<Bool>) {
            self._isOn = isOn
            print("ToggleView: init.")
        }

        var body: some View {
            let _ = Self._printChanges()
            let _ = print("ToggleView: Computing body.")

            Toggle("Enabled", isOn: $isOn)
        }
    }
}

// #Preview { StateDemos21() }
// #Preview { StateDemos22() }
// #Preview { StateDemos22_1() }
 #Preview { StateDemos23() }
//#Preview { StateDemos23_1() }
