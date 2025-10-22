# SwiftUI Basics
Just some notes to remember the basics, you can also find live examples in ContentView

## Property Wrappers
In SwiftUI, data flows between views using property wrappers that help manage state and
bindings.

**@State:** Used to store local state within a view. It is typically used for simple, mutable data like
toggling a boolean or storing user input.

```
struct ContentView: View {
    @State private var isOn = false

    var body: some View {
        Toggle("Switch", isOn: $isOn)
    }
}
```

**@Binding:** Used to create a two-way connection to state data, typically passed from a parent
view to a child. It allows the child view to modify the state in the parent vie

```
struct ParentView: View {
@State private var isToggled = false
    
    var body: some View {
        ChildView(isOn: $isToggled)
    }
}

struct ChildView: View {
    @Binding var isOn: Bool
    var body: some View {
        Toggle("Child Switch", isOn: $isOn)
    }
}
```

**@ObservedObject:** Used for observing a **reference type object** that conforms to the
**ObservableObject protocol**. It notifies the view when the data in the object changes.


```
class UserSettings: ObservableObject {
    @Published var username: String = "John Doe"
}

struct ContentView: View {
    @ObservedObject var userSettings = UserSettings()
    
    var body: some View {
        Text(userSettings.username)
    }
}
```

**@StateObject** is used to create a reference type inside views and it stays alive for use in that view and others you share it with, the difference with **@ObservedObject** is that ObservedObject is created in an external object


**@EnvironmentObject:** A shared data object that can be accessed by any view in the
hierarchy without passing it explicitly.

```
class AppSettings: ObservableObject {
    @Published var theme: String = "Light"
}

struct ContentView: View {
@EnvironmentObject var settings: AppSettings
    var body: some View {
        Text("Current theme: \(settings.theme)")
    }
}
```
