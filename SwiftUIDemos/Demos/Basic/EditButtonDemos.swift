//
//  Created by Gu Kaitong  on 2023/10/5.
//

import SwiftUI

struct EditModeText: View {
    @Environment(\.editMode) private var editMode

    var body: some View {
        Text("EditMode: \(EditMode.active.isEditing ? "active" : "inactive")")
            .onAppear {
                print("EditModeText Appear: editMode: \(editMode?.wrappedValue.isEditing ?? false)")
            }
    }
}

struct EditButtonDemo2: View {
    @Environment(\.editMode) private var editMode

    var body: some View {
        NavigationStack {
            VStack {
                Text("EditMode: \(EditMode.active.isEditing ? "active" : "inactive")")

                EditModeText()

                Button("My EditButton") {
                    editMode?.wrappedValue = editMode?.wrappedValue.isEditing == true ? .inactive : .active
                }
                List {
                    ForEach(1 ... 5, id: \.self) { i in
                        Text("Row \(i)")
                    }
                    .onDelete(perform: { indexSet in
                        print("Delete \(indexSet)")
                    })
                }
            }
            .toolbar {
                #if os(iOS)
                EditButton()
                #endif
            }
            .onChange(of: editMode?.wrappedValue) { newValue in
                print("EditMode: \(String(describing: newValue))")
            }
        }
        .environment(\.editMode, editMode)
    }
}

struct EditModeDemo2: View {
    @Environment(\.editMode) private var editMode
    @State private var name = "Maria Ruiz"

    var body: some View {
        Form {
            if editMode?.wrappedValue.isEditing == true {
                TextField("Name", text: $name)
                    .textFieldStyle(.roundedBorder)
            } else {
                Text(name)
            }
        }
        .animation(nil, value: editMode?.wrappedValue)
        .toolbar { // Assumes embedding this view in a NavigationStack.
            #if os(iOS)
            EditButton()
            #endif
        }
    }
}

struct EditButtonDemo3: View {
    @State private var editMode = EditMode.active
    @State private var selection = Set<Int>()

    var body: some View {
        VStack {
            Button(editMode.isEditing ? "Done" : "Edit") {
                editMode = editMode == .active ? .inactive : .active
            }

            List(selection: $selection) {
                ForEach(1 ... 3, id: \.self) {
                    Text("Item \($0)")
                }
                .onDelete(perform: { indexSet in
                    print("Delete \(indexSet)")
                })
                .onMove(perform: { indices, newOffset in
                    print("Move \(indices) to \(newOffset)")
                })
            }
            // 自己控制 List 的编辑模式
            .environment(\.editMode, $editMode)

            if editMode == .active {
                Button {
                    print("Add a new Item")
                } label: {
                    Label("New Item", systemImage: "plus")
                }
            }
        }
    }
}

#Preview("EditButtonDemo2") {
    NavigationStack {
        EditModeDemo2()
    }
}

#Preview("EditButtonDemo3") {
    NavigationStack {
        EditButtonDemo3()
            .toolbar {
                #if os(iOS)
                EditButton()
                #endif
            }
            .navigationTitle("EditButtonDemo3")
    }
}
