# utils/parser.py
from PyPDF2 import PdfReader
import spacy

nlp = spacy.load("en_core_web_sm")

def extract_text_from_pdf(file_path):
    reader = PdfReader(file_path)
    text = ""
    for page in reader.pages:
        text += page.extract_text() + "\n"
    return text

def extract_skills(text):
    # Expandable list of known skills
    known_skills = [
        "Python", "SQL", "Machine Learning", "Deep Learning",
        "Data Visualization", "Generative AI", "Prompt Engineering",
        "Cloud Computing", "Flask", "Tableau", "Power BI", "Pandas",
        "NumPy", "Scikit-learn", "Streamlit"
    ]
    found_skills = []
    doc = nlp(text.lower())
    for skill in known_skills:
        if skill.lower() in text.lower():
            found_skills.append(skill)
    return list(set(found_skills))
