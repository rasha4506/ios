//
//  ContentView.swift
//  friend_movie
//
//  Created by ddukk17 on 07.08.25.
//

import SwiftUI

struct Item: Identifiable, Equatable {
    let id = UUID()
    var name: String
}

struct ContentView: View {
    @State private var items: [Item] = []
    @State private var newItemName: String = ""

    // Edit state
    @State private var isEditing = false
    @State private var itemToEdit: Item? = nil
    @State private var editedName: String = ""

    var body: some View {
        NavigationView {
            VStack {
                TextField("New Item", text: $newItemName)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .padding()

                Button("Add Item") {
                    addItem(name: newItemName)
                    newItemName = ""
                }
                .padding(.bottom)

                List {
                    ForEach(items) { item in
                        Text(item.name)
                            .onTapGesture {
                                startEditing(item: item)
                            }
                    }
                    .onDelete(perform: deleteItem)
                }
            }
            .navigationTitle("Items")
            .toolbar {
                EditButton()
            }
            .sheet(isPresented: $isEditing, onDismiss: {
                itemToEdit = nil
            }) {
                if let editingItem = itemToEdit {
                    EditItemView(name: $editedName) {
                        saveEdit()
                    } onCancel: {
                        isEditing = false
                    }
                }
            }
        }
    }

    func addItem(name: String) {
        guard !name.isEmpty else { return }
        let newItem = Item(name: name)
        items.append(newItem)
    }

    func startEditing(item: Item) {
        itemToEdit = item
        editedName = item.name
        isEditing = true
    }

    func saveEdit() {
        guard let editingItem = itemToEdit else { return }
        guard !editedName.isEmpty else { return }

        if let index = items.firstIndex(where: { $0.id == editingItem.id }) {
            items[index].name = editedName
        }
        isEditing = false
    }

    func deleteItem(at offsets: IndexSet) {
        items.remove(atOffsets: offsets)
    }
}

struct EditItemView: View {
    @Binding var name: String
    var onSave: () -> Void
    var onCancel: () -> Void

    var body: some View {
        NavigationView {
            Form {
                TextField("Edit Name", text: $name)
            }
            .navigationTitle("Edit Item")
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        onSave()
                    }
                }
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        onCancel()
                    }
                }
            }
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}


