


gh_user <- "isaacisiko12"

# helper: write a text block to a file 
put <- function(file, text) writeLines(sub("^\n", "", text), file)

# folders 
dir.create("images",   showWarnings = FALSE)
dir.create("papers",   showWarnings = FALSE)
dir.create("projects", showWarnings = FALSE)

# remove old default page 
if (file.exists("about.qmd")) file.remove("about.qmd")

# PHOTO 
if (!file.exists("images/profile.jpg")) {
  photo <- file.choose()          # a window opens: pick your photo (jpg/png)
  file.copy(photo, "images/profile.jpg", overwrite = TRUE)
}
stopifnot(file.exists("images/profile.jpg"))

#  FAVICON 
png("images/favicon.png", width = 256, height = 256, bg = "#2C3E50")
par(mar = c(0, 0, 0, 0)); plot.new()
text(0.5, 0.5, "II", col = "white", cex = 12, font = 2)
dev.off()

# styles.css 
put("styles.css", r"---(
.callout { margin-top: 1.2rem; margin-bottom: 1.2rem; }
table { font-size: 0.95rem; }
h2 { margin-top: 2rem; }
)---")


# _quarto.yml  (navbar with TWO drop-down menus, theme, favicon, footer)

put("_quarto.yml", paste0(r"---(
project:
  type: website
  output-dir: docs

website:
  title: "Isaac Isiko"
  favicon: images/favicon.png
  back-to-top-navigation: true
  page-footer:
    left: "Isaac Isiko | Public Health Researcher and Health Data Scientist"
    right: "Built with Quarto"
  navbar:
    left:
      - href: index.qmd
        text: Home
      - text: "About"
        menu:
          - href: about.qmd
            text: "Background"
          - href: education.qmd
            text: "Education and Awards"
          - href: service.qmd
            text: "Teaching and Leadership"
      - text: "Work"
        menu:
          - href: experience.qmd
            text: "Experience"
          - href: skills.qmd
            text: "Skills"
          - href: projects.qmd
            text: "Projects"
      - text: "Research"
        menu:
          - href: publichealth.qmd
            text: "Public Health Focus Areas"
          - href: publications.qmd
            text: "Publications"
      - href: contact.qmd
        text: Contact
    right:
      - icon: linkedin
        href: https://www.linkedin.com/in/isikoisaac/
      - icon: github
        href: https://github.com/)---", gh_user, r"---(

format:
  html:
    theme: flatly
    css: styles.css
    toc: false
)---"))


# index.qmd  -  HOME (about template + photo + callout + table)

put("index.qmd", r"---(
---
title: "Isaac Isiko"
subtitle: "Public Health Researcher | Epidemiology and Biostatistics | Health Data Scientist | MSc Candidate, University of British Columbia"
image: images/profile.jpg
about:
  template: trestles
  image-width: 14em
  image-shape: round
  links:
    - icon: linkedin
      text: LinkedIn
      href: https://www.linkedin.com/in/isikoisaac/
    - icon: mortarboard
      text: Google Scholar
      href: https://scholar.google.com/citations?hl=en&user=UCn8lcYAAAAJ
    - icon: github
      text: GitHub
      href: https://github.com/isaacisiko12
    - icon: envelope
      text: Email
      href: mailto:isaacisiko12@gmail.com
---

# About me

I am a public health researcher and Health Data Scientist with a clinical and public health foundation spanning Medicine, Public Health, Epidemiology, Biostatistics, and Computer Engineering, and 3+ years of applied experience in research, statistical modelling, machine learning, ETL pipelines, and dashboard development. I am a published researcher and an MSc candidate in Population and Public Health at the University of British Columbia in Vancouver, Canada.

::: {.callout-note}
# Welcome
Use the **About**, **Work**, **Research** and **Contact** links in the menu above to explore my background, experience, skills, projects, public health focus areas and publications.
:::

# What I do

- **Public health research and epidemiology:** community-based, survey-based and qualitative studies on HIV, reproductive and adolescent health, cancer screening, non-communicable diseases and violence against women.
- **Health programs and evaluation:** monitoring and evaluation, program reporting, partnership tracking and evidence-based planning.
- **Biostatistics and health data science:** statistical modelling, survey analysis, predictive models and reproducible workflows in R and Python.
- **Global health teaching and mentoring:** teaching assistant for Working in Global Health, and mentor to 30+ analysts.
- **Machine learning and AI:** churn prediction, fraud detection, recommendation engines, NLP and AI model evaluation.

# Selected results

| Area | Result | Where |
|:-----|:-------|:------|
| Published research | Selected publications on HIV, reproductive and adolescent health, cancer screening, non-communicable diseases and violence against women | Publications page |
| Survey analysis | 2,500+ records analysed; recommendations adopted by leadership | NIMS Hospital |
| Training and mentoring | 30+ analysts trained in R and Python | PHIGA |
| Churn prediction | Improved by 35% | AMDARI |
| Fraud detection | 28% fewer fraudulent transactions | AMDARI |
| Cross-sell and up-sell | Increased by 20% | AMDARI |
| Customer satisfaction | 30% increase using NLP | AMDARI |

# Current roles

- Data Research Analyst / Research Assistant, UBC School of Population and Public Health
- Senior Data Analyst, Biostatistics Lead, Public Health Interest Group Africa (PHIGA)
- Monitoring, Evaluation and Reporting Analyst, SafeMom Uganda
- Founder and Data Operations Lead, Beacon Child Africa and SafeMom Uganda
- Program Data Coordinator, BCCESS
- Data Scientist, AMDARI
- AI Model Evaluation and Data Quality Independent Contractor, Mercor
)---")


# about.qmd  -  BACKGROUND

put("about.qmd", r"---(
---
title: "Background"
toc: true
---

# My path

My work sits at the intersection of public health, clinical research and data science. I hold an MSc in Public Health from NIMS University in Jaipur, India, a BTech in Computer Engineering from Marwadi University, and a Master of Arts in Clinical Psychology from Indira Gandhi National Open University. I am now an MSc candidate in Population and Public Health at the University of British Columbia in Vancouver, building on a foundation that spans Medicine, Public Health, Epidemiology, Biostatistics, and Computer Engineering.

# Public health and research

I have worked in a hospital Department of Community Medicine, a university School of Population and Public Health, a public health interest group and nonprofit organisations. My research covers HIV, reproductive and adolescent health, cancer screening, non-communicable diseases and violence against women, using cross-sectional, survey-based and qualitative designs. See the [Public Health Focus Areas](publichealth.qmd) page and my [Publications](publications.qmd).

# Health programs and evaluation

I also work on the program side of health: monitoring and evaluation, results tracking, program reporting, partnership tracking and evidence-based planning. These roles help organisations understand what their programs deliver and plan what to do next.

# How I work

- I start from the question and the study design, then choose the methods.
- I build **reproducible workflows** in R and Python, from data collection and cleaning to stakeholder reporting.
- I use both **quantitative and qualitative** approaches.
- I turn results into **reports, presentations, dashboards and manuscripts**.
- I **teach and mentor** other analysts and students.

# Where I have worked

My work spans Canada, Uganda and India, with remote teams elsewhere, across hospitals, universities, policy research, nonprofit organisations and industry. Details are on the [Experience](experience.qmd) and [Projects](projects.qmd) pages.

::: {.callout-tip}
# In short
I combine clinical and public health training with analytical skills, so I can move from study design and community data to models, reports and recommendations.
:::

# Awards and recognition

- E-VAB Full Scholarship
- Prestigious Impact Scholarship
- Study in India Full Scholarship
- Aspire Institute 2024 Cohort 2 Leadership Programme

# Languages

English (Full Professional)
)---")


# education.qmd  -  tables + callout

put("education.qmd", r"---(
---
title: "Education and Awards"
toc: true
---

# Education

| Degree | Institution | Location |
|:-------|:------------|:---------|
| MSc Candidate, Population and Public Health | The University of British Columbia | Vancouver, Canada |
| MSc, Public Health | NIMS University | Jaipur, India |
| BTech, Computer Engineering | Marwadi University | India |
| Master of Arts, Clinical Psychology | Indira Gandhi National Open University (IGNOU) | Delhi, India |

# Certifications

| Certification | Focus |
|:--------------|:------|
| Data Science and Machine Learning with R | Data science |
| SPSS Masterclass: From Beginner to Advanced | Statistics |
| The STATA Omnibus: Regression and Modelling with STATA | Statistics |
| Bioinformatics for Biologists: An Introduction to Linux, Bash Scripting, and R | Bioinformatics |
| Making Sense of Genomic Data: COVID-19 Web-Based Bioinformatics | Genomics |
| From Swab to Server: Testing, Sequencing, and Sharing During a Pandemic | Genomics |
| A Practical Guide for SARS-CoV-2 Whole Genome Sequencing | Genomics |
| Basic Course in Biomedical Research | Research methods |
| Research Methods Program 2022 | Research methods |

# Awards and honors

::: {.callout-important}
# Scholarships and leadership
E-VAB Full Scholarship, Prestigious Impact Scholarship, Study in India Full Scholarship, and the Aspire Institute 2024 Cohort 2 Leadership Programme.
:::

# Languages

English (Full Professional)
)---")


# service.qmd  -  TEACHING AND LEADERSHIP

put("service.qmd", r"---(
---
title: "Teaching and Leadership"
toc: true
---

# University of British Columbia

| Role | Unit | Period |
|:-----|:-----|:-------|
| Teaching Assistant, SPPH 300: Working in Global Health | UBC | Jan 2026 - Apr 2026 |
| Exam Assistant / Undergraduate Academic Assistant | UBC Centre for Accessibility | Dec 2025 - Apr 2026 |
| Internal Communications Manager | UBC Black Students Network | Apr 2026 - Present |
| Exam Invigilator | Sauder School of Business | Sep 2026 - Present |

# Mentoring and training

As Biostatistics Lead at Public Health Interest Group Africa (PHIGA), I trained and mentored 30+ analysts in statistical modelling and data analysis using R and Python, and built analytical frameworks later adopted organisation-wide.

# Community and nonprofit work

- Founder and Data Operations Lead of **Beacon Child Africa** and **SafeMom Uganda**, building structured data operations and reporting for partners.
- Program Data Coordinator at **BCCESS** in British Columbia, supporting mentorship program planning, partnership tracking and reporting.

::: {.callout-note}
# Learn more
Beacon Child Africa: <https://beaconchildrenafrica.org/>  
SafeMom Uganda: <https://safemomug.org/>
:::
)---")


# experience.qmd  -  TABLE + TIMELINE + DETAILED ROLES + callout

put("experience.qmd", r"---(
---
title: "Experience"
toc: true
---

# Summary table

```{r}
#| echo: false
exp <- data.frame(
  Role = c("Data Research Analyst / Research Assistant",
           "Senior Data Analyst, Biostatistics Lead",
           "Data Research Analyst / Clinical Data Analyst",
           "Monitoring, Evaluation and Reporting Analyst",
           "Founder and Data Operations Lead",
           "Program Data Coordinator",
           "Data Scientist",
           "Data Scientist",
           "AI Model Evaluation and Data Quality Contractor",
           "Data Science Intern"),
  Organisation = c("UBC School of Population and Public Health",
                   "Public Health Interest Group Africa (PHIGA)",
                   "NIMS University and NIMS Hospital",
                   "SafeMom Uganda",
                   "Beacon Child Africa / SafeMom Uganda",
                   "BCCESS",
                   "MEPER Limited",
                   "AMDARI",
                   "Mercor",
                   "MentorHub Technologies"),
  Domain = c("Public health research",
             "Biostatistics and public health research",
             "Epidemiology and clinical research",
             "Monitoring and evaluation",
             "Nonprofit and program data",
             "Program data and partnerships",
             "Policy evaluation and analytics",
             "Data science",
             "AI evaluation",
             "Data science"),
  Period = c("Sep 2025 - Present",
             "Jan 2024 - Present",
             "Jun 2023 - Apr 2025",
             "2024 - Present",
             "Sep 2024 - Present",
             "Oct 2025 - Present",
             "Apr 2023 - 2025",
             "Aug 2024 - Present",
             "Jan 2026 - Present",
             "Jan 2023 - Apr 2023")
)
knitr::kable(exp, caption = "Summary of professional experience")
```

# Timeline

```{r}
#| echo: false
#| fig-height: 5
#| fig-cap: "Timeline of roles. Start and end dates are approximate where the CV gives only a year."
roles <- data.frame(
  role  = c("Data Scientist (AMDARI)",
            "Research Assistant (UBC SPPH)",
            "AI Model Evaluation (Mercor)",
            "Biostatistics Lead (PHIGA)",
            "Data Scientist (MEPER)",
            "Clinical Data Analyst (NIMS)",
            "M&E Analyst (SafeMom Uganda)",
            "Founder (Beacon Child Africa)",
            "Program Data Coordinator (BCCESS)",
            "Data Science Intern (MentorHub)"),
  start = c(2024.58, 2025.67, 2026.00, 2024.00, 2023.25,
            2023.42, 2024.00, 2024.67, 2025.75, 2023.00),
  end   = c(2026.95, 2026.95, 2026.95, 2026.95, 2025.00,
            2025.25, 2026.95, 2026.95, 2026.95, 2023.25)
)
roles <- roles[order(roles$start, decreasing = TRUE), ]
n <- nrow(roles)
par(mar = c(4, 17, 1, 1))
plot(NA, xlim = c(2023, 2027), ylim = c(0.5, n + 0.5), yaxt = "n",
     xlab = "Year", ylab = "", bty = "n")
abline(v = 2023:2027, col = "grey85", lty = 3)
segments(roles$start, seq_len(n), roles$end, seq_len(n),
         lwd = 9, col = "#2C3E50", lend = 1)
axis(2, at = seq_len(n), labels = roles$role, las = 1,
     tick = FALSE, cex.axis = 0.8)
```

::: {.callout-tip}
# Highlights
- Contributed to a peer-reviewed publication, hospital reports and a research thesis from clinical and community-based studies
- Analysed 2,500+ survey records, producing recommendations adopted by leadership
- Trained and mentored 30+ analysts in statistical modelling with R and Python
- Built machine learning models that improved churn prediction by 35% and reduced fraudulent transactions by 28%
:::

# Public health, epidemiology and research

# Data Research Analyst / Research Assistant, UBC School of Population and Public Health (Sep 2025 - Present)

- Build predictive models and statistical pipelines in R and Python to analyse large-scale public health datasets
- Perform data cleaning, exploratory data analysis, and dashboard and report development for research stakeholders
- Manage structured datasets end-to-end, from ingestion through analysis to stakeholder reporting
- Support study design, evidence synthesis, and production of technical reports, presentations, and manuscripts
- Maintain reproducible analytical workflows used in public health reporting and academic dissemination

# Senior Data Analyst, Biostatistics Lead, PHIGA (Jan 2024 - Present)

- Led the Biostatistics group, directing analytical methodology and data quality standards across research projects
- Trained and mentored 30+ analysts in statistical modelling and data analysis techniques using R and Python
- Built analytical frameworks later adopted organisation-wide for research design and reporting
- Developed annual analytical work plans, coordinated subgroup research activities, and supported publication-focused outputs
- Presented findings to partner organisations

# Data Research Analyst / Clinical Data Analyst, NIMS University and NIMS Hospital, Department of Community Medicine (Jun 2023 - Apr 2025)

- Applied machine learning and statistical modelling in R and Python to datasets of 1,000 to 5,000+ records
- Built predictive models that identified statistically significant patterns, contributing to a peer-reviewed publication
- Conducted large-scale survey data analysis (2,500+ records), producing recommendations adopted by leadership
- Managed data collection, cleaning, and quality control for clinical and community-based studies using STATA and SPSS
- Outputs: peer-reviewed publication, hospital reports, and a research thesis

# Health programs, policy and evaluation

## Founder and Data Operations Lead, Beacon Child Africa and SafeMom Uganda (Sep 2024 - Present)

- Founded and lead a nonprofit, building structured data operations from an unorganised environment
- Organise stakeholder and beneficiary data and standardise how service activity is tracked and communicated across partners
- Build digital reporting structures and maintain web-facing content that communicates program activity and impact

# Monitoring, Evaluation and Reporting Analyst, SafeMom Uganda (2024 - Present)

- Own program monitoring and evaluation data, building tracking spreadsheets and reporting templates that work as lightweight dashboards for outreach and program performance
- Manage partner reporting workflows and coordinate the data-informed planning cycle
- Established recurring data collection templates and summary tracking sheets supporting stakeholder communication

# Program Data Coordinator, BCCESS (Oct 2025 - Present)

- Support mentorship program execution through data-informed planning workflows, partnership tracking, and program reporting
- Helped build partnership tracking pipelines and process documentation that give leadership operational visibility for expansion planning

# Data Scientist, MEPER Limited (Apr 2023 - 2025)

- Designed and deployed machine learning and statistical models to support institutional research and policy analytics
- Conducted quantitative and qualitative analyses using econometric and statistical methods to generate policy insights
- Supported monitoring and evaluation frameworks, results tracking, and evidence-based planning
- Built automated data pipelines and ETL workflows for recurring reporting cycles
- Developed interactive dashboards and analytical reports for management and external stakeholders
- Participated in client meetings and stakeholder workshops alongside senior management and external partners

# Data science and AI

# Data Scientist, AMDARI (Aug 2024 - Present)

- Built and deployed machine learning models that improved churn prediction by 35%
- Created a fraud detection algorithm in Python (Scikit-learn, TensorFlow) that reduced fraudulent transactions by 28%
- Performed ETL on client data sources and used SQL to identify trends and operational improvement opportunities
- Designed a customer recommendation engine that increased cross-sell and up-sell rates by 20%
- Implemented NLP models to analyse customer feedback, contributing to a 30% increase in customer satisfaction

# AI Model Evaluation and Data Quality Contractor, Mercor (Jan 2026 - Present)

- Deliver citation-backed, comparative evaluations of AI model outputs to support quality ranking across model versions
- Identify critical technical failures through direct file-level inspection
- Apply domain expertise in data science, statistics, and health research to judge technical correctness and reasoning quality

# Data Science Intern, MentorHub Technologies (Jan 2023 - Apr 2023)

- Built and evaluated machine learning models generating predictive insights across multiple projects
- Developed interactive dashboards in Python, R, and ggplot2
- Delivered full data pipelines covering cleaning, EDA, and model validation

# Teaching and service

My teaching assistant role in SPPH 300: Working in Global Health, and my other UBC roles, are on the [Teaching and Leadership](service.qmd) page.
)---")


# skills.qmd  -  TABLES

put("skills.qmd", r"---(
---
title: "Skills"
toc: true
---

# Public health and research skills

| Skill | How it shows up in my work |
|:------|:---------------------------|
| Epidemiology | Community-based, survey-based and clinical studies on HIV, reproductive health, cancer screening and non-communicable diseases |
| Biostatistics | Statistical modelling, regression, and predictive modelling in R, Python, STATA and SPSS |
| Study design and evidence synthesis | Supporting study design and evidence synthesis for research stakeholders |
| Survey and clinical data analysis | Survey datasets of 2,500+ records; clinical datasets of 1,000 to 5,000+ records |
| Qualitative and quantitative methods | Mixed analyses for policy insights; a qualitative study on young people living with HIV |
| Monitoring and evaluation | Results tracking, evaluation frameworks and program reporting |
| Data collection and quality control | Collection, cleaning and quality control for clinical and community-based studies |
| Scientific communication | Technical reports, presentations, hospital reports, a research thesis and manuscripts |
| Teaching and mentoring | Teaching assistant in global health; mentor to 30+ analysts |

# Technical skills by area

```{r}
#| echo: false
skills <- data.frame(
  Area = c("Programming and Analysis",
           "Machine Learning and AI",
           "Data Libraries",
           "Databases",
           "BI and Visualisation",
           "Tools and Platforms"),
  Tools = c("Python, R, SQL, STATA, SPSS",
            "Scikit-Learn, TensorFlow, PyTorch, Keras, NLP, OpenCV, MediaPipe",
            "Pandas, NumPy, Matplotlib, Seaborn, ggplot2",
            "Microsoft SQL Server, MySQL, PostgreSQL",
            "Tableau, Microsoft Power BI, DAX, Excel",
            "Git/version control, Linux, Bash, cloud computing, Microsoft Office, Google Workspace")
)
knitr::kable(skills, caption = "Technical skills")
```

# Tools by task

| Task | Tools I use |
|:-----|:------------|
| Statistical modelling and biostatistics | R, Python, STATA, SPSS |
| Machine learning | Scikit-Learn, TensorFlow, PyTorch, Keras |
| Natural language processing and computer vision | NLP, OpenCV, MediaPipe |
| Data pipelines and ETL | SQL, Python, R, SQL Server, MySQL, PostgreSQL |
| Dashboards and reporting | Power BI, Tableau, DAX, Excel, ggplot2 |
| Reproducibility and collaboration | Git, Linux, Bash, Google Workspace |

::: {.callout-note}
# Looking for examples?
See how I have used these skills on the [Projects](projects.qmd) and [Public Health Focus Areas](publichealth.qmd) pages.
:::

# Domain expertise

- Public health and epidemiology
- Biostatistics
- Health data science
- Monitoring, evaluation and policy analytics
- Global health
- AI model evaluation and data quality
)---")


# projects.qmd  -  LISTING PAGE (table listing with filters)

put("projects.qmd", r"---(
---
title: "Projects"
listing:
  contents: projects
  type: table
  sort: "title"
  categories: true
  sort-ui: [title, categories]
  filter-ui: true
  fields: [title, description, categories]
---

Selected projects and work highlights. Use the search box or the category tags to filter the list.
)---")

make_project <- function(file, title, desc, cats, org, period, did, outcome) {
  writeLines(c("---",
               paste0('title: "', title, '"'),
               paste0('description: "', desc, '"'),
               paste0("categories: [", paste(cats, collapse = ", "), "]"),
               "---", "",
               "# Context", "",
               paste0("**Organisation:** ", org, "  "),
               paste0("**Period:** ", period), "",
               "# What I did", "",
               paste0("- ", did), "",
               "# Outcome", "",
               outcome),
             file.path("projects", file))
}

make_project("churn-prediction.qmd",
             "Customer Churn Prediction",
             "Machine learning models for proactive customer retention.",
             c("Machine-learning", "Industry"),
             "AMDARI", "Aug 2024 - Present",
             c("Built and deployed machine learning models to predict customer churn",
               "Worked with a cross-functional team of senior data scientists and analysts"),
             "Improved churn prediction by 35%, enabling proactive customer retention strategies.")

make_project("fraud-detection.qmd",
             "Fraud Detection Algorithm",
             "A Python fraud detection model using Scikit-learn and TensorFlow.",
             c("Machine-learning", "Industry"),
             "AMDARI", "Aug 2024 - Present",
             c("Created a fraud detection algorithm in Python",
               "Used Scikit-learn and TensorFlow"),
             "Reduced fraudulent transactions by 28%.")

make_project("recommendation-engine.qmd",
             "Customer Recommendation Engine",
             "A recommendation engine to grow cross-sell and up-sell.",
             c("Machine-learning", "Industry"),
             "AMDARI", "Aug 2024 - Present",
             c("Designed a customer recommendation engine"),
             "Increased cross-sell and up-sell rates by 20%.")

make_project("customer-feedback-nlp.qmd",
             "Customer Feedback NLP",
             "NLP models that analyse customer feedback.",
             c("Machine-learning", "NLP"),
             "AMDARI", "Aug 2024 - Present",
             c("Implemented NLP models to analyse customer feedback"),
             "Contributed to a 30% increase in customer satisfaction.")

make_project("etl-and-sql-analytics.qmd",
             "ETL and SQL Analytics",
             "ETL on client data sources with SQL trend analysis.",
             c("Data-engineering", "Industry"),
             "AMDARI", "Aug 2024 - Present",
             c("Performed ETL on client data sources",
               "Used SQL to identify trends and operational improvement opportunities"),
             "Surfaced operational improvement opportunities for clients.")

make_project("policy-analytics-pipelines.qmd",
             "Policy Analytics Pipelines and Dashboards",
             "Automated pipelines, models and dashboards for policy research.",
             c("Data-engineering", "Policy"),
             "Mutual Economic and Policy Evaluation Research (MEPER) Limited", "Apr 2023 - 2025",
             c("Designed and deployed machine learning and statistical models for institutional research",
               "Built automated data pipelines and ETL workflows for recurring reporting cycles",
               "Conducted quantitative and qualitative analyses using econometric and statistical methods",
               "Developed interactive dashboards and analytical reports for management and external stakeholders",
               "Supported monitoring and evaluation frameworks and results tracking"),
             "Improved consistency of data preparation, modelling and reporting across projects.")

make_project("public-health-predictive-modelling.qmd",
             "Public Health Predictive Modelling",
             "Reproducible predictive models and pipelines in R and Python.",
             c("Public-health", "Research"),
             "UBC School of Population and Public Health", "Sep 2025 - Present",
             c("Build predictive models and statistical pipelines in R and Python",
               "Clean data, run exploratory analysis and develop dashboards and reports",
               "Manage structured datasets from ingestion to stakeholder reporting",
               "Maintain reproducible analytical workflows"),
             "Workflows used in public health reporting and academic dissemination.")

make_project("clinical-survey-analysis.qmd",
             "Clinical and Survey Data Analysis",
             "Statistical modelling of clinical and community survey data.",
             c("Public-health", "Epidemiology", "Research"),
             "NIMS University and NIMS Hospital, Department of Community Medicine", "Jun 2023 - Apr 2025",
             c("Applied machine learning and statistical modelling in R and Python to datasets of 1,000 to 5,000+ records",
               "Analysed large-scale survey data (2,500+ records)",
               "Managed data collection, cleaning and quality control using STATA and SPSS"),
             "Contributed to a peer-reviewed publication, hospital reports and a research thesis; recommendations were adopted by leadership.")

make_project("biostatistics-training.qmd",
             "Biostatistics Leadership and Training",
             "Leading a biostatistics group and mentoring analysts.",
             c("Training", "Public-health"),
             "Public Health Interest Group Africa (PHIGA)", "Jan 2024 - Present",
             c("Led the Biostatistics group and set analytical methodology and data quality standards",
               "Trained and mentored 30+ analysts in R and Python",
               "Developed annual analytical work plans and coordinated subgroup research"),
             "Analytical frameworks adopted organisation-wide for research design and reporting.")

make_project("ai-model-evaluation.qmd",
             "AI Model Evaluation",
             "Citation-backed comparison of AI model outputs.",
             c("Evaluation", "AI"),
             "Mercor", "Jan 2026 - Present",
             c("Delivered comparative evaluations of AI model outputs to support quality ranking across model versions",
               "Identified technical failures through direct file-level inspection",
               "Re-verified findings and corrected assessments before finalising scores"),
             "Quality rankings grounded in data science, statistics and health research expertise.")

make_project("nonprofit-data-operations.qmd",
             "Nonprofit Data Operations and Reporting",
             "Structured data, M&E templates and reporting for nonprofits.",
             c("Nonprofit", "Data-engineering"),
             "Beacon Child Africa and SafeMom Uganda", "2024 - Present",
             c("Built structured data operations from an unorganised environment",
               "Standardised how service activity is tracked and communicated across partners",
               "Built tracking spreadsheets and reporting templates that work as lightweight dashboards",
               "Maintained web-facing content that communicates program activity and impact"),
             "More consistent partner reporting and clearer communication of program impact.")

make_project("program-monitoring-evaluation.qmd",
             "Program Monitoring and Evaluation",
             "Tracking, reporting and planning for a health-focused nonprofit.",
             c("Monitoring-evaluation", "Health-systems", "Nonprofit"),
             "SafeMom Uganda", "2024 - Present",
             c("Own program monitoring and evaluation data",
               "Built tracking spreadsheets and reporting templates that work as lightweight dashboards for outreach and program performance",
               "Manage partner reporting workflows and coordinate the data-informed planning cycle",
               "Established recurring data collection templates and summary tracking sheets"),
             "Supports stakeholder communication and outreach performance tracking.")

make_project("mentorship-program-data.qmd",
             "Mentorship Program Planning and Partnership Tracking",
             "Data-informed planning and partnership tracking for a mentorship program.",
             c("Monitoring-evaluation", "Nonprofit"),
             "BCCESS", "Oct 2025 - Present",
             c("Support mentorship program execution through data-informed planning workflows",
               "Helped build partnership tracking pipelines and process documentation",
               "Maintain program reporting structures"),
             "Gives leadership operational visibility for expansion planning.")

make_project("study-design-evidence-synthesis.qmd",
             "Study Design and Evidence Synthesis Support",
             "Supporting research design, evidence synthesis and manuscripts.",
             c("Research", "Epidemiology", "Public-health"),
             "UBC School of Population and Public Health", "Sep 2025 - Present",
             c("Support study design and evidence synthesis",
               "Produce technical reports, presentations and manuscripts",
               "Develop dashboards and reports for research stakeholders"),
             "Research outputs prepared for stakeholders and academic dissemination.")


# publications.qmd  -  LISTING PAGE (cards)

put("publications.qmd", r"---(
---
title: "Publications"
listing:
  contents: papers
  type: default
  sort: "title"
  categories: true
  fields: [title, description, categories]
---

A selection of my published research on HIV, reproductive and adolescent health, cancer screening, non-communicable diseases and violence against women. The full list is on [Google Scholar](https://scholar.google.com/citations?hl=en&user=UCn8lcYAAAAJ).
)---")

make_paper <- function(file, title, desc, cats) {
  writeLines(c("---",
               paste0('title: "', title, '"'),
               paste0('description: "', desc, '"'),
               paste0("categories: [", paste(cats, collapse = ", "), "]"),
               "---", "",
               "# Citation", "",
               paste0("*", title, "*"), "",
               "# Where to find it", "",
               "See my [Google Scholar profile](https://scholar.google.com/citations?hl=en&user=UCn8lcYAAAAJ) for the full record and link."),
             file.path("papers", file))
}

make_paper("teenage-pregnancy.qmd",
           "Teenage Pregnancy and Its Associated Factors Among Girls Aged 13-19 Years in Apac District, Uganda",
           "A community-based cross-sectional study.",
           c("Uganda", "Adolescent-health", "Reproductive-health"))

make_paper("intimate-partner-violence.qmd",
           "Prevalence and Factors Influencing Intimate Partner Sexual Violence Against Women Aged 15-49 in Kenya",
           "Findings from the 2022 Kenya Demographic and Health Survey.",
           c("Kenya", "Violence-against-women", "Survey-analysis"))

make_paper("cervical-cancer-screening.qmd",
           "Comparative Assessment of Knowledge of Cervical Cancer Screening Practices Among HIV-Infected and Uninfected Women in Jos, Nigeria",
           "A study of women attending a tertiary hospital in Jos, Plateau State.",
           c("Nigeria", "HIV", "Cancer-screening"))

make_paper("ncd-risk-factors-hiv.qmd",
           "Predictors of Non-Communicable Disease Risk Factors Among People Living with HIV and HIV-Negative Patients in a Nigerian Tertiary Hospital",
           "Predictors of NCD risk factors in people living with HIV and HIV-negative patients.",
           c("Nigeria", "HIV", "Non-communicable-diseases"))

make_paper("adapting-to-hiv.qmd",
           "Adapting to HIV: The Paradoxes of Autonomy and Vulnerability Among Young People Living with HIV in Tororo District, Eastern Uganda",
           "A qualitative study.",
           c("Uganda", "HIV", "Qualitative-research"))


# publichealth.qmd  -  PUBLIC HEALTH FOCUS AREAS


put("publichealth.qmd", r"---(
---
title: "Public Health Focus Areas"
toc: true
---

My public health work covers epidemiology, health research, health programs and global health. This page links each area to my publications, roles and training.

# Areas at a glance

| Area | What I have done | Where |
|:-----|:-----------------|:------|
| Epidemiology and population health | Community-based and survey-based studies; statistical modelling of health data | NIMS Department of Community Medicine; UBC SPPH |
| HIV | Studies on non-communicable disease risk factors, cervical cancer screening knowledge, and lived experience of young people | Three publications |
| Reproductive and adolescent health | A community-based study of teenage pregnancy in Uganda | Publications |
| Violence against women | Prevalence and factors of intimate partner sexual violence in Kenya | Publications |
| Non-communicable diseases | Predictors of risk factors in a tertiary hospital in Nigeria | Publications |
| Cancer screening | Knowledge of cervical cancer screening practices in Jos, Nigeria | Publications |
| Health programs and evaluation | Monitoring and evaluation, program reporting, partnership tracking and planning | SafeMom Uganda; BCCESS; MEPER |
| Global health education | Teaching assistant for Working in Global Health | UBC |
| Genomics and bioinformatics | Training in SARS-CoV-2 sequencing and genomic data | Certifications |

# Epidemiology and population health

I analyse clinical and community data to find patterns that matter for health. At NIMS University and NIMS Hospital, in the Department of Community Medicine, I managed data collection, cleaning and quality control for clinical and community-based studies, analysed datasets of 1,000 to 5,000+ records, and analysed survey data with 2,500+ records. At UBC I build statistical pipelines for large-scale public health datasets.

# HIV and infectious disease

Three of my selected publications focus on HIV: a study of non-communicable disease risk factors among people living with HIV and HIV-negative patients, a comparison of cervical cancer screening knowledge among HIV-infected and uninfected women, and a qualitative study of autonomy and vulnerability among young people living with HIV in Tororo District, Uganda. I have also completed training in SARS-CoV-2 sequencing and related bioinformatics.

# Reproductive, maternal and adolescent health

My research includes a community-based cross-sectional study of teenage pregnancy and its associated factors among girls aged 13 to 19 in Apac District, Uganda, and a study of cervical cancer screening knowledge among women in Jos, Nigeria.

# Violence against women

I have analysed the prevalence of and factors influencing intimate partner sexual violence among women aged 15 to 49 in Kenya, using the 2022 Kenya Demographic and Health Survey.

# Non-communicable diseases and cancer screening

Beyond HIV, I have studied predictors of non-communicable disease risk factors in a Nigerian tertiary hospital, and knowledge of cervical cancer screening practices.

# Health programs, monitoring and evaluation

I work on how health and community programs collect data, report results and plan. This includes monitoring and evaluation frameworks and results tracking at MEPER, program monitoring and evaluation data at SafeMom Uganda, program planning and partnership tracking at BCCESS, and structured data operations at Beacon Child Africa.

::: {.callout-note}
## Health systems
My health systems experience is on the information and program side: data collection, quality control, monitoring and evaluation, reporting and evidence-based planning in hospital, university and nonprofit settings.
:::

# Global health education

I was a teaching assistant for SPPH 300: Working in Global Health at the University of British Columbia (January to April 2026), and I mentor analysts through PHIGA.

# Research methods and training

My training includes the Basic Course in Biomedical Research, the Research Methods Program 2022, bioinformatics with Linux, Bash and R, and genomic data courses, alongside certifications in STATA, SPSS and data science with R. See the [Education and Awards](education.qmd) page.

::: {.callout-tip}
# Read the research
Browse my papers on the [Publications](publications.qmd) page.
:::
)---")


# contact.qmd

put("contact.qmd", r"---(
---
title: "Contact"
---

# Get in touch

I am based in Vancouver, British Columbia, Canada, and I am happy to hear about research collaborations, data science projects and opportunities.

| Where | Link |
|:------|:-----|
| Email | [isaacisiko12@gmail.com](mailto:isaacisiko12@gmail.com) |
| LinkedIn | [linkedin.com/in/isikoisaac](https://www.linkedin.com/in/isikoisaac/) |
| Google Scholar | [My publications](https://scholar.google.com/citations?hl=en&user=UCn8lcYAAAAJ) |
| GitHub | [github.com/isaacisiko12](https://github.com/isaacisiko12) |

::: {.callout-note}
# Response time
The fastest way to reach me is by email.
:::

# Organisations I lead

- Beacon Child Africa: <https://beaconchildrenafrica.org/>
- SafeMom Uganda: <https://safemomug.org/>
)---")


# README.md

writeLines(c(
  "# Isaac Isiko - Personal Website",
  "",
  "## Purpose",
  "",
  "This website is my professional portfolio, built with Quarto for Assignment B4. It presents my background, experience, skills, projects, education, teaching and leadership, and selected research publications as a public health researcher and Health Data Scientist.",
  "",
  "## Website",
  "",
  paste0("https://", gh_user, ".github.io")
), "README.md")

message("DONE: all pages created. Next, run quarto render in the Terminal.")
