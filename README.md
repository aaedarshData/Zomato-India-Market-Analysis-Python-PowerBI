# Zomato India Restaurant & Market Performance Analysis

An analysis of restaurants in India using Python (pandas) for data cleaning and Power BI for the dashboard.

## Questions
- Which cuisines receive the most customer votes?
- Which types of establishment are most common?
- How do ratings differ across price tiers?
- How many restaurants offer delivery?

## Data cleaning
- Started with 211,944 rows and removed duplicate restaurant IDs, leaving 55,568 unique restaurants
- Treated zero cost values and out-of-range coordinates as missing
- Created rating status, primary cuisine and delivery fields

## Key findings
- North Indian is the leading primary cuisine by votes (about 3.1M of 12M)
- Quick Bites (about 14,000) and Casual Dining (about 12,300) are the most common establishment types
- Average rating rises from 3.51 in price tier 1 to 3.92 in tier 4
- 32% of restaurants offer delivery

## Dashboard
![All India view](Screenshot%202026-12-21%20173110.png)
![Indore view](Screenshot%202026-12-21%20173155.png)

## Files
- `Zomato_Restaurent_analysis.ipynb`: data cleaning
- `Zomato India Restaurant & Market Performance Analysis.pbix`: Power BI dashboard
