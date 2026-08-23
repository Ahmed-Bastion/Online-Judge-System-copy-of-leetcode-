# Online Judge System

A Codeforces-style online judge built from scratch in C++ — custom HTTP server, custom virtual file system, and a browser-based frontend. No STL containers were used for the core data structures; the custom classes (dynamic array, string, VFS) were built by hand as part of an Object-Oriented Programming course project.

![Architecture Diagram](architecture-diagram.png)

## Features

- User authentication (signup/login) via a custom `Auth` module
- Problem bank with test cases, and a `Judge` engine that compiles and runs submissions against them
- Contests and a live leaderboard
- A hand-rolled HTTP server (`HttpServer`, `Server`) — no external web framework
- A custom Virtual File System (`VFS`, `VFSNode`) used for on-disk storage of users, problems, submissions, and contests
- Custom `String` and `DynamicArray` classes in place of STL `std::string` / `std::vector`
- Browser-based frontend (`index.html`, `app.js`, `style.css`)

## Tech Stack

- **Backend:** C++ (custom HTTP server, POSIX sockets, `pthread`)
- **Frontend:** HTML, CSS, JavaScript
- **Storage:** Custom virtual file system (flat files on disk, no database)

## Project Structure

```
.
├── main.cpp              # Entry point — starts the HTTP server
├── HttpServer.*           # Low-level HTTP server (sockets, request parsing)
├── Server.*                # Application-level routing/handlers
├── Auth.*                   # User authentication
├── User.*                    # User model
├── Judge.*                    # Submission judging engine
├── Problem.*, ProblemBank.*    # Problem definitions and storage
├── TestCase.*                   # Test case model
├── Submission.*                  # Submission model
├── Contest.*                      # Contests
├── Leaderboard.*                   # Contest leaderboard
├── VFS.*, VFSNode.*, VFSObject.h    # Custom virtual file system
├── DynamicArray.h                    # Custom dynamic array (no STL)
├── string.*                           # Custom string class (no STL)
├── Serializable.h                      # Serialization interface for VFS objects
├── index.html, app.js, style.css        # Frontend
├── architecture-diagram.png/.pdf         # System architecture diagram
└── Makefile
```

## Building and Running

Requires `g++` and a POSIX-compatible OS (Linux/macOS/WSL).

```bash
# Build
make

# Run (starts the HTTP server on port 8080)
make run
```

Then open `index.html` in your browser, or navigate to `http://localhost:8080` depending on how the server serves the frontend.

To clean build artifacts:
```bash
make clean
```

## Architecture

See [`architecture-diagram.png`](architecture-diagram.png) (or the [PDF version](architecture-diagram.pdf)) for the full system design, including how the VFS, Judge, and HTTP layers interact.

## Team

Built as a semester project for the Object-Oriented Programming course at FAST-NUCES.

- Muhammad Ahmed Waseem ([@Ahmed-Bastion](https://github.com/Ahmed-Bastion)) — Group Lead
- Hassan
- Ezaan

## License

Licensed under the MIT License — see [LICENSE](LICENSE) for details.
