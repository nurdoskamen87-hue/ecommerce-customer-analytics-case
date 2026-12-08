# E-Commerce Customer Analytics — Case 10

Клиенттердің сатып алу мінез-құлқын зерттеу және e-commerce бизнесіне арналған SQL аналитика.

## Құрылымы
```text
ecommerce-customer-analytics/
├── README.md
├── database/ (01_create_tables.sql, 02_insert_data.sql, 03_constraints.sql)
├── queries/ (01_basic_queries.sql ... 06_business_analysis.sql)
├── docs/ (project_brief.md, database_documentation.md, erd.png, final_report.pdf)
├── results/ (query_results/, analysis_summary.md)
└── presentation/ (final_presentation.pdf, final_presentation.pptx)
```

## Іске қосу
1. PostgreSQL-де `CREATE DATABASE ecommerce_analytics;` орындаңыз.
2. `database/01_create_tables.sql`, кейін `02_insert_data.sql`, соңында `03_constraints.sql` орындаңыз.
3. `queries/` ішіндегі SQL файлдарын іске қосыңыз.

## Негізгі аналитика
RFM, VIP, repeat purchase, CLV proxy, average check, churn proxy және coupon performance.

Барлық тест деректері синтетикалық.
