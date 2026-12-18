<img width="1366" height="768" alt="image" src="https://github.com/user-attachments/assets/10da1e0c-bcc6-46a4-9419-e185e65ecc5e" /># BCS⚡ Smart City Energy Analytics Dashboard
A Power BI project for exploring smart-meter consumption, peak usage, power outages, meter health, and estimated billing revenue.
Dataset: SmartCityEnergy.csv · 500 rows · 9 columns · Reading period: 2025

📸 Dashboard Screenshot
<img width="1366" height="768" alt="image" src="https://github.com/user-attachments/assets/d0f5defe-4b40-44a7-9737-c9c9dea9e8b6" />

🎯 Project Objectives
- Monitor total and average electricity consumption.
- Compare energy usage across city zones and consumer categories.
- Track outage duration and identify zones needing attention.
- Monitor Active and Faulty smart meters.
- Estimate revenue using energy consumed multiplied by tariff rate.
📂 Dataset Overview
Column	Description
MeterID	Unique smart meter identifier
Zone	North, South, East, West, or Central
ConsumerType	Residential, Commercial, or Industrial
Date	Reading date
EnergyConsumed_kWh	Energy consumed in kWh
PeakUsage_kWh	Maximum hourly usage value recorded
OutageMinutes	Power outage duration in minutes
MeterStatus	Active or Faulty
TariffRate	Price per kWh
📊 KPI Summary
KPI	Dataset value
Total Energy Consumed	34,598.75 kWh
Total Smart Meters	500
Average Consumption per reading	69.20 kWh
Total Outage Duration	5,635 minutes
Faulty Meters	32 (6.4%)
Active Meters	468 (93.6%)
Estimated Revenue	₹245,589.44
🔎 Key Insights
- Energy by zone: North has the highest total consumption (9,896.64 kWh); East has the lowest (3,208.94 kWh).
- Outages: Central records the most outage minutes (1,480); West records the least (860).
- Consumer mix: Industrial consumers account for the largest share of total energy (17,130.59 kWh).
- Monthly pattern: June has the highest consumption and November the lowest in this sample.
- Meter health: 32 of 500 meters are marked Faulty; prioritize inspection and maintenance for these meters.
📈 Recommended Dashboard Visuals
Visual	Fields / purpose
KPI cards	Total Energy, Total Meters, Average Consumption, Outage Minutes, Faulty Meters, Estimated Revenue
Line chart	Date or Month vs Energy Consumed and Peak Usage
Clustered bar chart	Zone vs Total Energy Consumed
Donut chart	ConsumerType vs Total Energy Consumed
Donut chart	MeterStatus vs Meter Count
Column chart	Zone vs Total Outage Minutes
Column chart	ConsumerType vs Average Energy Consumed
Detail table	MeterID, Zone, ConsumerType, Date, Energy, Outage, Status, Tariff
🎛️ Interactivity
Add Power BI slicers for:
- Date
- Zone
- ConsumerType
- MeterStatus
Use Format → Edit interactions to check that slicer selections filter the relevant charts and KPI cards. Add report-page tooltips for extra meter details, and use drill-through to open a meter-level detail page.
🧮 DAX Measures
Create these measures using Modeling → New measure. The table name below assumes the imported table is named SmartCityEnergy.
Total Energy =
SUM(SmartCityEnergy[EnergyConsumed_kWh])

Total Meters =
DISTINCTCOUNT(SmartCityEnergy[MeterID])

Average Consumption =
AVERAGE(SmartCityEnergy[EnergyConsumed_kWh])

Total Outage Minutes =
SUM(SmartCityEnergy[OutageMinutes])

Faulty Meters =
CALCULATE(
    DISTINCTCOUNT(SmartCityEnergy[MeterID]),
    SmartCityEnergy[MeterStatus] = "Faulty"
)

Active Meters =
CALCULATE(
    DISTINCTCOUNT(SmartCityEnergy[MeterID]),
    SmartCityEnergy[MeterStatus] = "Active"
)

Estimated Revenue =
SUMX(
    SmartCityEnergy,
    SmartCityEnergy[EnergyConsumed_kWh] *
    SmartCityEnergy[TariffRate]
)
💡 Design Recommendations
- Use a dark navy / deep teal background with green accent colors.
- Keep KPI cards aligned and use consistent spacing.
- Use clear chart titles and readable data labels.
- Avoid 100% area charts for unrelated meter and outage measures.
- Format energy as kWh, outage as min, and revenue as currency.
- Add a visible Reset Filters button using a bookmark.
🛠️ Tools & Skills
- Microsoft Power BI Desktop
- Power Query
- DAX measures
- Data visualization
- Interactive slicers, filters, drill-through, and report tooltips
- Data storytelling
▶️ How to Use
1. Download or open SmartCityEnergy.csv in Power BI Desktop.
2. Select Home → Get data → Text/CSV and import the file.
3. Confirm the column data types, especially Date and numeric fields.
4. Create the DAX measures listed above.
5. Build the visuals and slicers.
6. Save the report as SmartCityEnergy.pbix.
⚠️ Notes
- The revenue measure is an estimate based on EnergyConsumed_kWh × TariffRate; it is not a verified billed amount.
- Average Consumption is the average per dataset row, not necessarily a per-customer daily average.
- KPI values and insights in this README are based on the generated 500-row CSV. Refresh them if the dataset is replaced or edited.
Smart City Energy Analytics — Smarter Energy. Greener Tomorrow.
