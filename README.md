# Mobile App Market & Company Analysis

## Project Overview

This project uses SQL to explore mobile application pricing, market categories, customer ratings, developer activity, and company funding.

The objective is to demonstrate how relational databases and SQL queries can be used to extract information that supports business analysis and decision-making.

## Tools and Techniques

- MySQL
- MySQL Workbench
- Relational Databases
- INNER JOIN and LEFT JOIN
- Aggregate Functions
- GROUP BY and HAVING
- CASE Statements
- Data Filtering and Sorting
- NULL Value Handling

## Database Structure

The analysis uses seven tables from the Apps and Crunchbase course database:

| Table | Description |
|---|---|
| apps | Mobile application information |
| app_reviews | Customer ratings and review counts |
| categories | Application category definitions |
| app_categories | Application category assignments |
| top300 | Ranked mobile applications |
| company | Company information |
| funding | Company funding records |

![Database Schema](visualizations/database_schema.png)

The diagram illustrates the logical relationships used in the SQL analysis rather than the complete physical database schema.

## Single-Table Analysis

Developed 12 SQL queries to explore:

- Application pricing and price distribution
- Average prices across application categories
- Developer activity across multiple categories
- Duplicate application names
- Application release dates
- Missing values and seller information
- Market category rankings

[View Single-Table SQL Queries](single_table_queries.sql)

## Multi-Table Analysis

Developed six SQL queries using relational joins to analyze:

- Application ratings and review counts
- Applications with and without review records
- Primary application category descriptions
- Application counts across multiple categories
- Ranked applications and customer ratings
- Total recorded company funding

[View Multi-Table SQL Queries](multi_table_queries.sql)

## Business Applications

The queries demonstrate how SQL can support:

- Market research and competitive analysis
- Product pricing comparisons
- Customer feedback analysis
- Developer and product portfolio evaluation
- Company funding analysis

## Data Source 

This project uses the Apps and Crunchbase relational database provided during graduate coursework.
