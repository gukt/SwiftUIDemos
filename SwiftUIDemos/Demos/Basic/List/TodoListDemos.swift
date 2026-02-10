//
//  TodoListDemos.swift
//  SwiftUIDemos
//
//  Created by ktgu on 2023/6/14.
//

import SwiftUI

// MARK: - TodoListDemo1

/// 一个简单的 Todo List 示例，可以新增、移动和删除。
///
struct TodoListDemo1: View {
    @State private var todoList = [
        "Eat breakfast",
        "Swimming",
        "Running"
    ]

    @State private var selectedItems = Set<String>()

    var body: some View {
        // 注意：List 视图本身只是一个容器视图，
        // 它可以包含多个列表项，但它本身不表示单个列表项
        NavigationView {
            List(selection: $selectedItems) {
                // 如果数据源中的元素遵循 Identifiable 协议，则这里不用提供 id 参数
                ForEach(todoList, id: \.self) { todo in
                    HStack {
                        Text(todo)
                        Spacer()
                        // 这里只是实验自己加这玩的，如果我们使用 EditButton 触发让 List 进入 Edit 模式，此时 List 项 trailing 位置会自动出现一个拖动句柄图标的
                        Image(systemName: "line.3.horizontal")
                            .foregroundColor(.secondary)
                    }
                }
                // NOTE：List View 上没有 onDelete 和 onMove，因为 List 只是一个容器，并不代表列表项的集合
                // indexSet 表示被删除项的索引（可能会删除多个，所以使用 IndexSet 这个类型实例传递）
                .onDelete { indexSet in
                    todoList.remove(atOffsets: indexSet)
                }
                .onMove { sourceIndices, destIndex in
                    todoList.move(fromOffsets: sourceIndices, toOffset: destIndex)
                }

                Button("New ...") {
                    todoList.append("New task")
                }

                // Section 可用于分开显示另一个 List
                Section("Another list") {
                    ForEach(1 ... 5, id: \.self) {
                        Text("Item-\($0)")
                    }
                }
            }
            // NOTE：navigationTitle 只有放在 NavigationView 中才会生效
            .navigationTitle("Todo List")
            .toolbar {
                // 内置提供了 EditButton 点击可让列表进入 Edit 模式
                EditButton()
            }
        }
    }
}

// MARK: - TodoListDemo2

/// TodoList Demo2 (by ChatGPT)
///
/// Prompts:
/// 帮我用 SwiftUI 实现一个简单的 TODO List，要求如下：
/// 1. 默认提供三个项：“Task1”， Task2， Task3
/// 2. 在行上左滑可以删除该项
/// 3. 可以拖动排序
/// 4. 可多选一次性删除，批量删除之前需要有确认框（前面的单项删除不用确认）
/// 5. 在 TODO list 下面有一个按钮，label 显示 “Add”,点击后，可以新增一个任务，名称为 “New Task”
///
/// 第一次生成的不太理想，主要问题如下：
/// 1. 拖动有 bug, 它是自己实现拖动的，实际上在 ForEach 上可以使用 .onMove 实现拖动
/// 2. List 提供了 selection，可以自动实现状态绑定和高亮，而 GPT 是自己实现了高亮以及 selectedTasks 的变更
struct TodoListDemo2: View {
    @State private var tasks = ["Task1", "Task2", "Task3"]
    @State private var selectedTasks = Set<Int>()
    @State private var showDeleteConfirmation = false
    @State private var newTaskName = "New Task"

    var body: some View {
        VStack {
            List {
                ForEach(tasks.indices, id: \.self) { index in
                    HStack {
                        Text(tasks[index])
                            .padding()

                        Spacer()

                        Image(systemName: "trash")
                            .foregroundColor(.red)
                            .onTapGesture {
                                tasks.remove(at: index)
                            }
                    }
                    .contentShape(Rectangle())
                    .background(selectedTasks.contains(index) ? Color.gray.opacity(0.3) : Color.clear)
                    .gesture(
                        DragGesture()
                            .onChanged { value in
                                let currentIndex = index
                                let newIndex = min(max(Int((value.translation.height) / 50.0) + currentIndex, 0), tasks.count - 1)

                                if newIndex != currentIndex {
                                    tasks.move(fromOffsets: IndexSet(integer: currentIndex), toOffset: newIndex)
                                }
                            }
                    )
                    .onTapGesture {
                        if selectedTasks.isEmpty {
                            selectedTasks.insert(index)
                        } else {
                            if selectedTasks.contains(index) {
                                selectedTasks.remove(index)
                            } else {
                                selectedTasks.insert(index)
                            }
                        }
                    }
                }
                .onDelete(perform: deleteTasks)
            }

            HStack {
                Button(action: {
                    tasks.append(newTaskName)
                    newTaskName = ""
                }) {
                    Text("Add")
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                }
                .disabled(newTaskName.isEmpty)

                TextField("New Task", text: $newTaskName)
                    .padding()
                    .textFieldStyle(RoundedBorderTextFieldStyle())
            }
            .padding()

            if !selectedTasks.isEmpty {
                Button(action: {
                    showDeleteConfirmation = true
                }) {
                    Text("Delete Selected (\(selectedTasks.count))")
                        .padding()
                        .background(Color.red)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                }
            }
        }
        .alert(isPresented: $showDeleteConfirmation) {
            Alert(
                title: Text("Confirmation"),
                message: Text("Are you sure you want to delete the selected tasks?"),
                primaryButton: .destructive(Text("Delete")) {
                    deleteSelectedTasks()
                },
                secondaryButton: .cancel()
            )
        }
    }

    private func deleteTasks(at offsets: IndexSet) {
        tasks.remove(atOffsets: offsets)
    }

    private func deleteSelectedTasks() {
        tasks.remove(atOffsets: IndexSet(selectedTasks))
        selectedTasks.removeAll()
    }
}

// MARK: - Previews

struct TodoListDemos_Previews: PreviewProvider {
    static var previews: some View {
        TodoListDemo1()
        TodoListDemo2()
    }
}
