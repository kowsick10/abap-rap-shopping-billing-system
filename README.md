# 🛒 Shopping Billing Management System (SAP ABAP RAP)

## 📌 Project Overview
This repository contains a full-stack implementation of a **Shopping Billing System** developed using the **SAP ABAP RESTful Application Programming Model (RAP)**. The application allows users to manage customers, products, and generate bills with automatic price calculations.

## 🚀 Key Features
- **Managed RAP Scenario**: CRUD operations handled automatically by the RAP framework.
- **Parent-Child Relationship**: Seamless integration between Bill Headers and Bill Items.
- **Automated Business Logic**: Determination logic implemented in ABAP to calculate total bill amounts on-the-fly.
- **Fiori Elements UI**: Exposed via OData V4 for a modern, responsive user experience.
- **Metadata Extensions**: Enhanced UI labels and facets for a polished look.

## 🛠 Tech Stack
- **Backend**: ABAP (S/4HANA 2022+ / ABAP Cloud)
- **Data Modeling**: Core Data Services (CDS)
- **Framework**: SAP RAP (RESTful ABAP Programming Model)
- **API**: OData V4
- **UI**: SAP Fiori Elements

## 📂 Project Structure
- `Database Tables`: Custom Z-tables for data persistence.
- `Interface Views`: Core CDS entities for the business object.
- `Projection Views`: Consumption layer for the UI.
- `Behavior Definitions`: Rules for create, update, and delete actions.
- `Behavior Pool`: ABAP Class (`ZBP_I_SHOP_BHDR_M`) containing the calculation logic.
- `Metadata Extensions`: UI annotations for Fiori layout.

## 📖 How to Install
1. Clone this repository into your **ABAP Development Tools (ADT)** in Eclipse.
2. Activate the Database Tables first.
3. Activate the CDS Views and Behavior Definitions.
4. Publish the **Service Binding**.
5. Click **Preview** on the `BillHeader` entity set to launch the Fiori app.
