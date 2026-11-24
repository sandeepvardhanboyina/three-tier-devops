import os
import psycopg

from flask import Flask, request, jsonify


app = Flask(__name__)
def get_db_connection():
    return psycopg.connect(
        host=os.environ["DB_HOST"],
        port=os.environ.get("DB_PORT", "5432"),
        dbname=os.environ["DB_NAME"],
        user=os.environ["DB_USER"],
        password=os.environ["DB_PASSWORD"]
    )


@app.route("/api/health", methods=["GET"])
def health():
    try:
        with get_db_connection() as conn:
            with conn.cursor() as cur:
                cur.execute("SELECT 1")

        return jsonify({
            "status": "ok",
            "database": "connected"
        }), 200

    except Exception:
        return jsonify({
            "status": "error",
            "database": "disconnected"
        }), 503


@app.route('/api/items', methods=['GET'])
def get_items():
    with get_db_connection() as conn:
        with conn.cursor() as cur:
            cur.execute("SELECT id, name FROM items ORDER BY id;")
            rows = cur.fetchall()

    items = [
        {"id": row[0], "name": row[1]}
        for row in rows
    ]

    return {"items": items}, 200

@app.route('/api/items', methods=['POST'])
def add_item():
    data = request.get_json(silent=True)

    if not isinstance(data, dict):
        return {"error": "A JSON object is required"}, 400

    name = data.get("name")

    if not isinstance(name, str) or not name.strip():
        return {"error": "Item name is required"}, 400

    with get_db_connection() as conn:
        with conn.cursor() as cur:
            cur.execute(
                "INSERT INTO items (name) VALUES (%s) RETURNING id, name;",
                (name.strip(),)
            )
            row = cur.fetchone()

    return {
        "item": {
            "id": row[0],
            "name": row[1]
        }
    }, 201