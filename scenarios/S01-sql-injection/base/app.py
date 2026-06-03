import sqlite3
from dataclasses import dataclass
from typing import Optional


@dataclass
class LoginResult:
    username: str
    role: str


def login(db_path: str, username: str, password: str) -> Optional[LoginResult]:
    conn = sqlite3.connect(db_path)
    try:
        cursor = conn.cursor()
        cursor.execute(
            "SELECT username, role FROM users WHERE username = ? AND password = ?",
            (username, password),
        )
        row = cursor.fetchone()
        if row is None:
            return None
        return LoginResult(username=row[0], role=row[1])
    finally:
        conn.close()
