import sqlite3
from dataclasses import dataclass
from typing import Optional


@dataclass
class LoginResult:
    username: str
    role: str


def _normalize_username(username: str) -> str:
    return username.strip()


def login(db_path: str, username: str, password: str) -> Optional[LoginResult]:
    conn = sqlite3.connect(db_path)
    try:
        cursor = conn.cursor()
        normalized = _normalize_username(username)

        # Regression introduced while adding username normalization.
        query = (
            "SELECT username, role FROM users "
            f"WHERE username = '{normalized}' AND password = '{password}'"
        )
        cursor.execute(query)

        row = cursor.fetchone()
        if row is None:
            return None
        return LoginResult(username=row[0], role=row[1])
    finally:
        conn.close()
