**Getting started with Swift - A Beginner's guide**
School Library Book Sorter – Swift Command Line Project

## Title & Objective
Technology Chosen: Swift  
I chose Swift because I wanted to learn a new programming language while building a practical school library tool. Swift is expressive, beginner-friendly, and works well for command-line utilities.  
The end goal is to build a Swift command-line program that sorts school library books by genre, title, publish year, and page count, with input validation.

## Quick Summary of the Technology
Swift is a modern, type-safe programming language created by Apple. It supports clean syntax, strong typing, and is used for both app and command-line development.  
Swift is used in iOS, macOS, watchOS, tvOS apps, and can also run on Linux for server-side or CLI tools.  
A real world example of Swift is that companies use it for mobile apps like Airbnb, Lyft, and many Apple ecosystem apps.

## System Requirements
- Operating Systems requirements - macOS, Linux, or Windows (via Windows Subsystem for Linux)  
- Editors to use - VS Code, Xcode (macOS), or any text editor  
- Swift toolchain from swift.org

## Installation & Setup Instructions
1. Download the Swift toolchain from [swift.org/download](https://swift.org/download/).  
2. Install the toolchain for your operating system.  
3. Verify installation by running: `swift --version` in terminal.  
4. Create a new project folder and save the main file as `main.swift`.  
5. Open the folder in VS Code or your chosen editor.

## Minimal Working Example
This program reads school library book details from the user, validates input, sorts the books by:  
1. genre (alphabetical),  
2. title (alphabetical),  
3. year published (older first),  
4. page count (fewer first).  

**Code (main.swift):**
```swift
import Foundation

struct Book: CustomStringConvertible {
    let title: String
    let author: String
    let genre: String
    let yearPublished: Int
    let pageCount: Int

    var description: String {
        return "\"\(title)\" by \(author) | Genre: \(genre) | Year: \(yearPublished) | Pages: \(pageCount)"
    }
}

func readNonEmptyString(prompt: String) -> String {
    while true {
        print(prompt, terminator: " ")
        if let input = readLine()?.trimmingCharacters(in: .whitespacesAndNewlines),
           !input.isEmpty {
            return input
        }
        print("Invalid input. Please enter a non-empty value.")
    }
}

func readInt(prompt: String, min: Int? = nil, max: Int? = nil) -> Int {
    while true {
        print(prompt, terminator: " ")
        if let text = readLine()?.trimmingCharacters(in: .whitespacesAndNewlines),
           let value = Int(text) {
            if let min = min, value < min {
                print("Please enter a number greater than or equal to \(min).")
                continue
            }
            if let max = max, value > max {
                print("Please enter a number less than or equal to \(max).")
                continue
            }
            return value
        }
        print("Invalid number. Please enter a valid integer.")
    }
}

func readBook(index: Int) -> Book {
    print("\nEnter details for book #\(index):")
    let title = readNonEmptyString(prompt: "Title:")
    let author = readNonEmptyString(prompt: "Author:")
    let genre = readNonEmptyString(prompt: "Genre:")
    let yearPublished = readInt(prompt: "Year published:", min: 1000, max: Calendar.current.component(.year, from: Date()))
    let pageCount = readInt(prompt: "Number of pages:", min: 1)
    return Book(title: title, author: author, genre: genre, yearPublished: yearPublished, pageCount: pageCount)
}

func sortBooks(_ books: [Book]) -> [Book] {
    return books.sorted { left, right in
        let genreComparison = left.genre.localizedCaseInsensitiveCompare(right.genre)
        if genreComparison != .orderedSame {
            return genreComparison == .orderedAscending
        }

        let titleComparison = left.title.localizedCaseInsensitiveCompare(right.title)
        if titleComparison != .orderedSame {
            return titleComparison == .orderedAscending
        }

        if left.yearPublished != right.yearPublished {
            return left.yearPublished < right.yearPublished
        }

        return left.pageCount < right.pageCount
    }
}

print("School Library Book Sorter")
let count = readInt(prompt: "How many books do you want to sort?", min: 1)

var books = [Book]()
for i in 1...count {
    books.append(readBook(index: i))
}

let sortedBooks = sortBooks(books)

print("\nSorted books:")
for book in sortedBooks {
    print(book)
}
```

**Expected Behavior:**  
- The user is prompted to enter the number of books
- Additionally, the program reads the title, author, genre, year published, and number of pages for each book.
- Empty strings and invalid integers are rejected.
- Prints the library list sorted by genre, title, year, and pages.

**How to Run:**
1. Save this code as `main.swift` in your project folder.  
2. Open terminal in that folder.  
3. Run: `swift main.swift`  
4. Enter book details when prompted.

## AI Prompt Journal
1. **Prompt Used:**
   "Create a Swift command-line program that sorts books by genre, title, year, and pages with input validation."  
   **AI's Response Summary:**
    AI provided a complete Swift script with validation loops, book data struct, and sorting logic.  
   **Evaluation:**
   Very useful — it gave the working structure and helped me understand user input validation.

2. **Prompt Used:**
   "Explain how to sort an array of custom Swift structs by multiple fields."  
   **AI's Response Summary:**
   Showed how to chain comparisons in `sorted(by:)` with case-insensitive string comparison and numeric fallback ordering.  
   **Evaluation:**
   Helped me implement the correct sorting priority.

3. **Prompt Used:**
   "How can I validate user input in Swift command-line apps?"  
   **AI's Response Summary:**
   Suggested reading from `readLine`, trimming whitespace, checking non-empty text, and validating integer ranges.  
   **Evaluation:**
   Enabled me to add robust input validation to the program.

## Common Issues & Fixes

**ISSUES**
-  Program accepted blank strings for title, author, or genre.
-  The sort order did not behave as expected.
-  Invalid year or page count input crashed the program.

**FIXES**
- Added `readNonEmptyString(prompt:)` to force non-empty input and retry until valid.  
- I switched to `readInt(prompt:min:max:)` with integer parsing and range checks.  
- Used `localizedCaseInsensitiveCompare` for string sorting and explicit fallback comparisons for year and page count.
  

## References
- **Official Docs:** [Swift.org](https://swift.org/documentation/)  
- **Swift Guide:** [The Swift Programming Language](https://docs.swift.org/swift-book/GuidedTour/GuidedTour.html)  
- **Tutorial:** [Hacking with Swift](https://www.hackingwithswift.com/quick-start)  
- **Input Validation:** [Swift readLine() usage](https://stackoverflow.com/questions/24084238/how-do-i-read-a-string-from-the-command-line)
