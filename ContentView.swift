import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundColor(.accentColor)
            Text("Hello, world!")
        }
    }
}

// MARK: - @State
struct StateExampleView: View {
    @State private var count = 0
    
    var body: some View {
        Button("Tap me") {
            self.count += 1
        }
        .padding()
        
        Text("You tapped \(count) times")
    }
}

// MARK: - @Binding
struct BindingParentExampleView: View {
    @State private var count: Int = 0
    
    var body: some View {
        
        Text("Parent View")
            .padding()
            .bold()
        Text("You tapped \(count) times in the other View")
            .padding(.bottom)
        Text("Child View")
            .padding()
            .bold()
        BindingChildExampleView(count: $count)
    }
}

struct BindingChildExampleView: View {
    
    @Binding var count: Int
    
    var body: some View {
        
        Text("You tapped \(count) times in child view")
        Button("Tap me") {
            self.count += 1
        }
    }
    
}

// MARK: - @ObservableObject
class UserSettings: ObservableObject {
    @Published var username: String = "John Doe"
    
    func updateName(newName: String) {
        username = newName
    }
}

struct ObservedObjectExampleView: View {
    @ObservedObject var userSettings = UserSettings()
    
    @State private var name: String = ""
    
    var body: some View {
        Text(userSettings.username)
        TextField("Enter New Name", text: $name)
            .padding()
            .textFieldStyle(.roundedBorder)
        Button("Change Name") {
            self.userSettings.updateName(newName: name)
        }
    }
}

// MARK: - @EnvironmentObject
final class Theme: ObservableObject {
    @Published var primaryColor: Color = .orange
}

struct EnvironmentObjectExampleView: View {
@EnvironmentObject var theme: Theme
    var body: some View {
        Text("Current theme color")
            .foregroundStyle(theme.primaryColor)
    }
}

#Preview {
    ContentView()
}
#Preview("State Example") {
    StateExampleView()
}
#Preview("Binding Example") {
    BindingParentExampleView()
}
#Preview("ObservedObject Example"){
    ObservedObjectExampleView()
}
#Preview("Environment Object Example") {
    EnvironmentObjectExampleView()
        .environmentObject(Theme())
}
