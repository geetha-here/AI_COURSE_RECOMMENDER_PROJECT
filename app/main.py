import sys, os
sys.path.append(os.path.abspath(os.path.join(os.path.dirname(__file__), '..')))

import streamlit as st
import pandas as pd
import plotly.express as px
from utils.parser import extract_text_from_pdf, extract_skills
from utils.recommender import recommend_courses, recommend_fields, skill_coverage

st.set_page_config(page_title="🎓 AI Resume Recommender", layout="wide")
st.title("📄 Resume-based AI Course & Career Recommender")

uploaded_file = st.file_uploader("Upload your resume (PDF only)", type="pdf")

if uploaded_file:
    file_path = os.path.join("resumes", uploaded_file.name)
    with open(file_path, "wb") as f:
        f.write(uploaded_file.getbuffer())

    st.success("✅ Resume uploaded. Extracting skills...")

    resume_text = extract_text_from_pdf(file_path)
    extracted_skills = extract_skills(resume_text)

    st.subheader("🧠 Skills Found in Resume")
    if extracted_skills:
        st.write(", ".join(extracted_skills))
    else:
        st.warning("No matching known skills found.")

    st.subheader("📊 Skill Match Coverage")
    df = skill_coverage(extracted_skills)
    fig = px.bar(df, x='Skill', y='Present', color='Present', 
                 labels={'Present': 'Skill Present'}, height=300)
    st.plotly_chart(fig, use_container_width=True)

    st.subheader("📚 Recommended Courses to Fill Gaps")
    recommended_courses = recommend_courses(extracted_skills)
    if recommended_courses:
        for course_id, title in recommended_courses:
            st.markdown(f"- **{title}**")
    else:
        st.info("🎉 No missing skills detected! You're aligned with current curriculum.")

    st.subheader("💼 Suggested Career Fields")
    suggested_fields = recommend_fields(extracted_skills)
    for field in suggested_fields:
        st.markdown(f"- {field}")

    st.download_button(
        label="📥 Download Skill Report",
        data=pd.DataFrame({"Extracted Skills": extracted_skills}).to_csv(index=False),
        file_name="resume_skill_report.csv",
        mime="text/csv"
    )
