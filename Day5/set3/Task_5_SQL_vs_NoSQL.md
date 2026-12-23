# Task 5 – SQL vs NoSQL for Hospital Patient Records

| Aspect | SQL Database | NoSQL Database |
|---|---|---|
| Structure | Stores data in related tables with rows, columns, primary keys and foreign keys. | Stores data in flexible formats such as documents, key-value pairs, graphs or wide-column records. |
| Consistency | Commonly supports strong consistency and ACID transactions, useful for billing and patient records. | Depends on the NoSQL database; many support flexible consistency models, while some also provide ACID transactions. |
| Scalability | Commonly scales vertically; horizontal scaling is possible but may require more planning. | Often designed for horizontal scaling across multiple servers. |
| Typical use | Structured hospital data, billing, appointments and transactions with relationships. | Large-scale logs, rapidly changing data, sensor data and flexible patient-app activity records. |

## Conclusion
A relational SQL database such as MySQL is a suitable choice for the core hospital
patient-record system because patients, doctors, departments, visits and billing
have clear relationships and require reliable transactions. NoSQL can complement
the system for large volumes of semi-structured data, such as application logs
or device-generated data. The choice depends on the application's requirements.
