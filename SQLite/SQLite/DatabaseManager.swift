import SQLite3
import Foundation

class DatabaseManager {

    static let shared = DatabaseManager()

    var db: OpaquePointer?

    private init() {
        openDatabase()
        createTable()
    }

   
    func openDatabase() {

        let fileURL = try! FileManager.default
            .url(
                for: .documentDirectory,
                in: .userDomainMask,
                appropriateFor: nil,
                create: false
            )
            .appendingPathComponent("users.sqlite")

        if sqlite3_open(fileURL.path, &db) == SQLITE_OK {
            print("Database opened")
        } else {
            print("Unable to open database")
        }
    }

    
    func createTable() {

        let query = """
        CREATE TABLE IF NOT EXISTS users (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT,
            email TEXT UNIQUE,
            password TEXT
        );
        """

        sqlite3_exec(db, query, nil, nil, nil)
    }
    
    func login(email: String, password: String) -> Bool {

        let query = """
        SELECT id FROM users
        WHERE email = ? AND password = ?;
        """

        var statement: OpaquePointer?

        sqlite3_prepare_v2(
            db,
            query,
            -1,
            &statement,
            nil
        )

        sqlite3_bind_text(
            statement,
            1,
            email,
            -1,
            unsafeBitCast(-1, to: sqlite3_destructor_type.self)
        )

        sqlite3_bind_text(
            statement,
            2,
            password,
            -1,
            unsafeBitCast(-1, to: sqlite3_destructor_type.self)
        )

        if sqlite3_step(statement) == SQLITE_ROW {
            sqlite3_finalize(statement)
            return true
        }

        sqlite3_finalize(statement)
        return false
    }
    
    func signup(
        name: String,
        email: String,
        password: String
    ) -> Bool {

        let query = """
        INSERT INTO users (name, email, password)
        VALUES (?, ?, ?);
        """

        var statement: OpaquePointer?

        sqlite3_prepare_v2(
            db,
            query,
            -1,
            &statement,
            nil
        )

        sqlite3_bind_text(
            statement,
            1,
            name,
            -1,
            unsafeBitCast(-1, to: sqlite3_destructor_type.self)
        )

        sqlite3_bind_text(
            statement,
            2,
            email,
            -1,
            unsafeBitCast(-1, to: sqlite3_destructor_type.self)
        )

        sqlite3_bind_text(
            statement,
            3,
            password,
            -1,
            unsafeBitCast(-1, to: sqlite3_destructor_type.self)
        )

        if sqlite3_step(statement) == SQLITE_DONE {
            sqlite3_finalize(statement)
            return true
        }

        sqlite3_finalize(statement)
        return false
    }
}
