# Fecom Analytics | Data Warehousing & Business Intelligence

**End-to-end data engineering, multidimensional analytics and interactive business reporting**

🏆 **Ranked 1st in the Batch — Project Evaluation**  
Individual undergraduate project | Sri Lanka Institute of Information Technology (SLIIT) | 2026

## Overview

Fecom Analytics transforms transactional e-commerce data into an integrated, analysis-ready data warehouse and interactive business intelligence reports. The project demonstrates the full data lifecycle: source preparation, multi-source extraction, staging, transformation, dimensional modelling, OLAP cube development and report creation.

The objective is to provide a consistent analytical foundation for exploring sales, seller performance, freight costs and delivery performance across time and geography.

## Project at a glance (P.S. : only few sections from the application displayed)

![Power BI report with cascading slicers and charts](assets/powerbi-slicers.png)

*Interactive reporting over the SSAS multidimensional model (Assignment 02, p. 13).* Explore the [engineering implementation](#engineering-implementation) and [report gallery](#report-gallery) below.

## Dataset

The project uses the fictional [Fecom Inc. e-commerce marketplace dataset](https://www.kaggle.com/datasets/cemeraan/fecom-inc-e-com-marketplace-orders-data-crm) from Kaggle, covering 2022–2024.

| Source dataset characteristic | Scale |
| --- | ---: |
| Orders | 99,441 |
| Sellers | 3,095 |
| Cities | 338 |
| Countries | 28 |

These figures describe the source dataset, not validated warehouse row counts. Five operational datasets were loaded into SQL Server, while product and geolocation data were retained as flat-file sources for the ETL workflow. Obtain the dataset from its original source and review its usage terms before redistribution.

## System architecture

```mermaid
flowchart TD
    A[Kaggle source data] --> B[Data preparation - Power Query and T-SQL]
    B --> C[SQL Server operational tables]
    B --> D[Flat-file sources]
    C --> E[SSIS extraction]
    D --> E
    E --> F[Staging database]
    F --> G[SSIS transformation and loading]
    G --> H[Dimensional data warehouse - Star schema]
    H --> I[SSAS multidimensional OLAP cube]
    I --> J[Excel PivotTables]
    I --> K[Power BI reports]
```

<details>
<summary>View the original system architecture diagram</summary>

![Original DWBI pipeline diagram](assets/system-architecture.png)

*Assignment 01, p. 11. The original artwork labels the cube layer “OLTP cubes”; the implemented analytical layer is OLAP, as shown in the Mermaid flow above and Assignment 02.*

</details>

## Engineering implementation

### 1. Data preparation and integration

- Prepared relational and flat-file sources using Power Query and T-SQL, addressing invalid keys, duplicate records, inconsistent text and data types.
- Developed SSIS extraction workflows using OLE DB and flat-file sources, with staging refreshes managed through pre-execution event handlers.

<details>
<summary>SSIS extraction control flow — seven source datasets</summary>

![SSIS staging extraction workflow](assets/ssis-extraction.png)

*Assignment 01, p. 19.*

</details>

### 2. Dimensional data warehouse and ETL

- Designed a star schema centered on `FactOrderItems` at order-item grain, with seven dimensions: Date, Customer, Seller, Product, Location, Order Status and Payment.
- Implemented SSIS data flows using lookups, derived columns, conditional splits, sorting and data conversion.
- Implemented Slowly Changing Dimension Type 2 (SCD Type 2) for customer history using effective dates and current-record indicators.
- Included a separate SSIS package for fact table completion.

![Conceptual dimensional warehouse schema](assets/star-schema.png)

*Original conceptual schema (Assignment 01, p. 14). The later implemented cube structure is shown below.*

<details>
<summary>SSIS transformation and historical data management screenshots</summary>

**Dimension-loading control flow**

![SSIS dimension-loading control flow](assets/ssis-transformation.png)

*Assignment 01, p. 29; design-time view.*

**Seller dimension data flow**

![Seller dimension transformations](assets/ssis-seller-dataflow.png)

*Assignment 01, p. 25: derived column, conditional split, sort, conversion and lookup.*

**Customer SCD Type 2**

![SSIS customer history handling](assets/ssis-scd-type2.png)

*Assignment 01, p. 28.*

</details>

### 3. Multidimensional analytics

- Developed and deployed an SSAS multidimensional cube with five business measures: sales amount, freight amount, item count, delivery days and estimated delivery days.
- Configured time, seller and location hierarchies and attribute relationships to support multidimensional exploration.
- Demonstrated five OLAP operations in Excel: roll-up, drill-down, slice, dice and pivot.

![SSAS multidimensional cube structure](assets/ssas-cube.png)

*Assignment 02, p. 4: fact measure group, dimension definitions and data source view.*

<details>
<summary>Excel OLAP exploration</summary>

![Excel PivotTable using the SSAS cube](assets/excel-olap.png)

*Assignment 02, p. 10: date hierarchy exploration.*

</details>

### 4. Business intelligence

Developed four reporting approaches in Power BI using the SSAS cube as the analytical source:

| Report | Functionality |
| --- | --- |
| Matrix | Grouped sales, item counts and freight amounts |
| Cascading slicers | Country/city filtering across charts |
| Drill-down | Year-to-quarter-to-month analysis |
| Drillthrough | Country summary to context-filtered seller details |

## Report gallery

The following are actual screenshots from the completed Assignment 02, not mock-ups. The original editable Power BI and Excel files are not included in the supplied project archive.

### Matrix reporting

![Power BI matrix report](assets/powerbi-matrix.png)

*Assignment 02, p. 12: sales amount, item count and freight amount across analytical dimensions.*

### Cascading slicers

[View the interactive filtering screenshot](assets/powerbi-slicers.png) shown in the project overview above (Assignment 02, p. 13).

### Hierarchical drill-down

![Power BI hierarchical drill-down](assets/powerbi-drilldown.png)

*Assignment 02, p. 13: date hierarchy drill-down.*

### Context-sensitive drillthrough

| Country-level summary | Seller-level detail |
| --- | --- |
| ![Country summary report](assets/powerbi-drillthrough-summary.png) | ![Filtered seller detail report](assets/powerbi-drillthrough.png) |

*Assignment 02, p. 14: the source summary and destination detail views. Select either image to inspect it at full size.*

[Visual evidence index and source pages](assets/README.md).

## Technology stack

| Layer | Technologies |
| --- | --- |
| Data preparation | Excel, Power Query |
| Database and modelling | SQL Server, T-SQL, SSMS |
| Data integration | SQL Server Integration Services (SSIS) |
| Analytical processing | SQL Server Analysis Services (SSAS), multidimensional mode |
| Development environment | Visual Studio, SQL Server Data Tools (SSDT) |
| Reporting | Microsoft Excel, Power BI Desktop |

## Repository guide

- `sql/` — operational database and data warehouse SQL scripts.
- `etl/DWBI_SLIIT_Assignment/` — SSIS solution and packages for extraction, transformation/loading and fact completion.
- `OLAP/DW_OrderAnalysisCube/` — SSAS solution, cube, data source view, dimensions and partitions.
- `docs/` — [Data Warehouse and ETL (Assignment 01)](docs/Assignment_01_Data_Warehouse.pdf) and [OLAP and BI (Assignment 02)](docs/Assignment_02_OLAP_and_BI.pdf).
- `reports/` — intended location for original Power BI and Excel files when available.
- [`assets/`](assets/) — original architecture diagrams and implementation/report screenshots, with a [source index](assets/README.md).

## Local setup and reproduction

This is a Windows-based academic implementation, not a one-command deployment. A compatible SQL Server instance, SSIS and SSAS multidimensional installations, Visual Studio with SSIS/SSAS project extensions, SSMS, Excel and Power BI Desktop are needed to reproduce the entire workflow.

1. Obtain the source dataset and perform the documented preprocessing. Reconfigure local file paths in `TableCreation.sql` and the SSIS connection managers.
2. Create the source, staging and warehouse databases expected by the projects. The original names include `Assignmnet_02_OLTP`, `Assignment_02_OLTP_staging` and `Assignmnet_02_OLTP_DW`; the original spelling is intentional here.
3. Review the SQL scripts and create the necessary tables. `DW_creation_codes.sql` includes both schema creation and initial test-load statements; use only the appropriate sections for your chosen loading workflow to avoid duplicate inserts. Recreate any required staging tables using the SSIS project and documentation.
4. Open the SSIS solution, configure connection managers and supply credentials locally. Review source file mappings and execute `Load_data_to_staging.dtsx`, then `Tranform_load_to_dw.dtsx`, then `Update_FactOrderItems_Completion.dtsx.dtsx` as appropriate. Validate row counts, keys and package results at each stage.
5. Open the SSAS solution, update the warehouse connection and deployment target, then deploy and process the cube. Validate dimensions, measures and hierarchies.
6. Connect Excel and Power BI Desktop to the deployed cube and reproduce the documented reporting workflows.

**Configuration note:** This repository copy has saved SSIS password entries and the project password verifier removed, and machine-specific host names replaced with `localhost`. Set your actual instance, authentication, source file paths and deployment target in Visual Studio before execution. Review the flat-file managers individually: the original extraction package points several managers at the same product text file. Confirm the correct product and geolocation source mappings. The source SQL scripts retain their original local import paths and need adjustment. The copied projects have not been opened, built or executed in SSDT after these edits.

The original project was developed against local SQL Server instances. Machine-specific settings need to be reconfigured; clean-machine reproducibility and production performance have not been benchmarked.

The original Excel workbook and Power BI `.pbix` are not included in the supplied archive. The report implementations are documented in Assignment 02, pages 9–14.

## Project outcome

The academic implementation demonstrates integration of transactional sources, ETL, dimensional storage, historical customer data, a multidimensional analytical model and interactive reports. The project was completed individually and ranked first in the batch project evaluation.

## Author

**Ashan** — individual project design, implementation and documentation.

Academic project in Data Warehousing and Business Intelligence, SLIIT (2026).
