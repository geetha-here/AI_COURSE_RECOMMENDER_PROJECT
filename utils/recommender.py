# utils/recommender.py
import sqlite3
import pandas as pd

DB_PATH = './db/ai_course.db'

def recommend_courses(existing_skills):
    conn = sqlite3.connect(DB_PATH)
    cursor = conn.cursor()
    if not existing_skills:
        return []

    query = """
    SELECT DISTINCT c.course_id, c.title 
    FROM courses c
    JOIN course_skills cs ON c.course_id = cs.course_id
    JOIN skills s ON s.skill_id = cs.skill_id
    WHERE s.name NOT IN ({})
    """.format(",".join(["?"] * len(existing_skills)))

    cursor.execute(query, existing_skills)
    return cursor.fetchall()

def recommend_fields(skills):
    field_map = {
        "Python": "Software Developer",
        "SQL": "Data Analyst",
        "Machine Learning": "ML Engineer",
        "Deep Learning": "AI Researcher",
        "Generative AI": "AI Product Designer",
        "Prompt Engineering": "LLM Prompt Engineer",
        "Cloud Computing": "Cloud Engineer",
        "Data Visualization": "BI Analyst",
        "Tableau": "Data Visualization Specialist",
        "Power BI": "Dashboard Analyst",
        "Flask": "Web App Developer",
        "Streamlit": "AI App Builder",
    }
    return list({field_map[s] for s in skills if s in field_map})

def skill_coverage(user_skills):
    # All known curriculum skills (from DB)
    conn = sqlite3.connect(DB_PATH)
    df = pd.read_sql_query("SELECT name as Skill FROM skills", conn)
    df["Present"] = df["Skill"].apply(lambda x: 1 if x in user_skills else 0)
    return df

