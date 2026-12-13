# 📊 Customer Complaint Intelligence & Analytics

## 📌 Overview

This project follows an end-to-end analytics workflow, from data preparation and exploratory analysis to SQL based investigation and interactive dashboard development. It also incorporates an AI powered assistant that allows users to explore the findings through natural language questions, bringing together traditional data analytics and practical AI integration.

## 🎯 Business Problem

Financial institutions receive a large volume of customer complaints across different products, companies, and service categories. Without structured analysis, it can be difficult to identify recurring issues, understand company-level complaint patterns, evaluate response performance, and recognise areas that may require attention.

This project addresses the need to transform raw complaint data into meaningful business insights by:

- Identifying products and issues generating the highest complaint volumes.
- Comparing complaint patterns across companies and regions.
- Evaluating company response outcomes and timely response performance.
- Examining forwarding delays to understand operational efficiency.
- Developing an AI powered assistant that makes analytical findings accessible through natural-language questions.

The goal is to support informed decision-making through data analysis, interactive reporting, and AI-assisted insights.

## 🎯 Project Objectives

- Clean and prepare raw customer complaint data for analysis.
- Perform exploratory data analysis to uncover complaint trends and patterns.
- Use SQL to investigate business questions and identify key performance indicators.
- Build an interactive Power BI dashboard to communicate findings.
- Integrate an AI assistant to answer questions using verified analytical statistics.
- Present findings and recommendations in a structured project report.

## 🛠️ Tools & Technologies

| Tool | Purpose |
|---|---|
| Python | Data cleaning, EDA, and AI integration |
| Pandas & NumPy | Data manipulation and preparation |
| Matplotlib & Seaborn | Data visualisation |
| PostgreSQL | SQL-based analysis |
| Power BI | Interactive dashboard development |
| OpenRouter API | AI assistant integration |
| Jupyter Notebook | Analysis and experimentation |


## 📂 Dataset Overview

The project uses a customer complaints dataset containing **115,000 complaint records**, covering the period from **January 2024 to October 2026**.

The cleaned dataset contains 21 columns, including:

- Complaint dates and product categories
- Issues and sub-issues
- Company and geographical information
- Submission channels
- Company response outcomes
- Timely response indicators
- Complaint forwarding intervals

**Data preparation included:**
- Handling missing values and inconsistent entries.
- Converting date fields into appropriate formats.
- Creating additional time-based features.
- Calculating the number of days between complaint receipt and forwarding to the company.
- Categorising forwarding delays for further analysis.

## 🔍 Analysis & Key Findings

The analysis focused on complaint distribution, recurring issues, company performance, and response efficiency.

| Area | Key Finding |
|---|---|
| Complaint Volume | 115,000 complaints analysed |
| Product Concentration | Credit reporting accounted for 96,977 complaints (84.33%) |
| Company Concentration | Equifax, TransUnion, and Experian together accounted for 80.92% of complaints |
| Timely Responses | 113,661 complaints (98.84%) were marked as timely |
| Untimely Responses | Student loans had the highest untimely response rate at 32.03% |
| Forwarding Efficiency | Average forwarding interval was 1.34 days |
| Monetary Relief | Prepaid products had the highest monetary relief rate at 19.11% |

*Note: The forwarding interval measures the time between complaint receipt and forwarding to the company. It does not represent complaint resolution time.*

## 📊 Power BI Dashboard

The interactive dashboard is organised into four pages:

**1. Executive Overview**
- Overall complaint volume and key performance indicators.
- Complaint distribution across major product categories.
- High-level business insights.

**2. Product & Issue Analysis**
- Complaint distribution by product.
- Most frequently reported complaint issues.
- Product and issue-level patterns.

**3. Company Analysis**
- Company-level complaint comparisons.
- Complaint concentration among major companies.
- Company response outcome patterns.

**4. Response & Forwarding Performance**
- Timely versus untimely response performance.
- Forwarding delay distribution.
- Response performance across product categories.

## 🤖 AI-Powered Complaint Intelligence Assistant

An AI assistant was integrated using the OpenRouter API to make the project's analytical findings accessible through natural language questions.

**Key Features**
- Answers questions about complaint trends and company performance.
- Retrieves insights from pre-calculated analytical statistics.
- Supports conversational queries without requiring users to write SQL.
- Includes basic input validation and error handling.

The assistant uses a structured JSON file containing verified statistics from the analysis. This keeps responses grounded in the project's calculated findings rather than allowing the model to independently invent figures or claim access to the complete dataset.

## 📁 Project Structure

```text
AI-Powered-Customer-Complaints-Analysis/
│
├── data/
│   ├── business_statistics.json
│   └── complaints_cleaned.zip
│
├── notebooks/
│   ├── customer_complaints.ipynb
│   └── ai_integration.ipynb
│
├── sql/
│   └── customer_complaints_analysis.sql
│
├── src/
│   ├── .env.example
│   ├── assistant.py
│   ├── config.py
│   ├── main.py
│   └── requirements.txt
│
├── visualizations/
│   ├── 01_top_10_products.png
│   ├── 02_top_10_issues.png
│   ├── 03_monthly_complaint_trend.png
│   ├── 04_company_response_outcomes.png
│   ├── 05_timely_vs_untimely.png
│   ├── 06_top_10_states.png
│   ├── 07_top_10_companies.png
│   ├── 08_forwarding_delay_distribution.png
│   └── 09_response_by_product.png
│
├── powerbi/
│   ├── Customer_Complaints_Analysis_Dashboard.pbix
│   ├── Customer_Complaints_Analysis_Dashboard_Page_1.png
│   ├── Customer_Complaints_Analysis_Dashboard_Page_2.png
│   ├── Customer_Complaints_Analysis_Dashboard_Page_3.png
│   └── Customer_Complaints_Analysis_Dashboard_Page_4.png
│
├── report/
│   └── Customer Complaints Analysis Final Project Report.pdf
│
└── .gitignore
```

## 🚀 Getting Started

### 1. Clone the Repository

```bash
git clone https://github.com/prenikaa04/Customer-Complaint-Intelligence-and-Analytics.git
cd Customer-Complaint-Intelligence-and-Analytics

```

### 2. Install Dependencies

```bash
pip install -r src/requirements.txt
```

### 3. Configure the API Key

Create a `.env` file in the project root directory and add your OpenRouter API key:

```env
OPENROUTER_API_KEY=your_api_key_here
```

The repository includes a `.env.example` file as a template. Never upload your actual API key.

### 4. Run the AI Assistant

```bash
python src/main.py
```

Follow the prompts to ask questions about the complaint analysis. Type `exit` to close the assistant.

## ⚠️ Limitations

- The analysis is based on the available 115,000-record dataset and should not be interpreted as representing the entire population of customer complaints.
- The AI assistant responds using pre-calculated statistics stored in a JSON file; it does not independently query the full dataset.
- The forwarding interval measures the time taken to send complaints to companies, not the time taken to resolve them.
- Findings describe patterns in the available data and do not establish causation.

## 📄 Project Report

The final project report is available in the `report/` folder and provides further details on the methodology, analysis, dashboard findings, and conclusions.

---

