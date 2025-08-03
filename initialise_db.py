import sqlite3

conn = sqlite3.connect('./db/ai_course.db')
cursor = conn.cursor()

with open('./sql/schema.sql', 'r') as f:
    cursor.executescript(f.read())

with open('./sql/seed_data.sql', 'r') as f:
    cursor.executescript(f.read())

conn.commit()
conn.close()
print("✅ Database initialized successfully.")
