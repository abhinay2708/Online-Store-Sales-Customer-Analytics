# 📊 Online Store Sales & Customer Analytics (SQL Project)

## 📌 Project Overview

This project focuses on analyzing an **online store’s sales data** using **MySQL** to extract meaningful  **business insights** .

The goal is to demonstrate **real-world SQL skills** by solving  **business-driven analytical problems** , similar to what a Data Analyst does in an organization.

The project covers:

* Sales & revenue analysis
* Customer behavior analysis
* Product & category performance
* Payment method insights

---

## 🎯 Business Objectives

* Track **revenue trends** over time
* Identify **top customers and products**
* Understand **repeat vs one-time customers**
* Analyze **category-wise sales performance**
* Evaluate **payment method usage**
* Support **data-driven business decisions**

---

## 🛠️ Tools & Technologies

* **Database:** MySQL
* **Language:** SQL
* **Concepts Used:**
  * JOINs (INNER JOIN)
  * GROUP BY & HAVING
  * Subqueries
  * Window Functions
  * Date-based analysis

---

## 🗂️ Database Schema

The database consists of  **6 normalized tables** :

* **customers** – customer details & signup information
* **categories** – product categories
* **products** – product details and pricing
* **orders** – order-level transactions
* **order_items** – item-level order details
* **payments** – payment method and transaction data

### Key Relationships

* One customer → many orders
* One order → many order items
* One category → many products
* One order → one payment

---

## 📁 Project Structure

<pre class="overflow-visible! px-0!" data-start="1807" data-end="2137"><div class="contain-inline-size rounded-2xl corner-superellipse/1.1 relative bg-token-sidebar-surface-primary"><div class="sticky top-[calc(--spacing(9)+var(--header-height))] @w-xl/main:top-9"><div class="absolute end-0 bottom-0 flex h-9 items-center pe-2"><div class="bg-token-bg-elevated-secondary text-token-text-secondary flex items-center gap-4 rounded-sm px-2 font-sans text-xs"></div></div></div><div class="overflow-y-auto p-4" dir="ltr"><code class="whitespace-pre!"><span><span>SQL</span><span>-Online-Store-Analytics/
│
├── </span><span>schema</span><span>.</span><span>sql</span><span>              # </span><span>CREATE</span><span></span><span>TABLE</span><span> statements
├── analysis_queries.</span><span>sql</span><span>    # Business problem </span><span>SQL</span><span> queries
└── README.md               # Project documentation
</span></span></code></div></div></pre>

---

## 📊 Business Problems Solved

This project answers important business questions such as:

1. How is **monthly revenue** trending?
2. What is the  **average order value (AOV)** ?
3. Which **products and categories** generate the most revenue?
4. Who are the  **top customers by spending** ?
5. What percentage of customers are  **repeat buyers** ?
6. Which **cities** contribute the most to revenue?
7. Which **payment methods** are most frequently used?
8. Do **high-value orders** prefer specific payment methods?
9. Which products sell more but generate  **lower revenue** ?
10. What is the  **month-over-month revenue growth** ?

---

## 🧠 Sample Analysis (Highlights)

* A small percentage of customers contribute a large portion of revenue
* Electronics and Fashion are the top-performing categories
* Repeat customers generate significantly higher total sales
* UPI and Credit Cards dominate online payments
* Average order value shows a steady increase over time

---

## 📈 Key Business Insights

* Focus retention strategies on **repeat customers**
* Promote **high-performing categories** more aggressively
* Optimize pricing for **low-revenue high-volume products**
* Strengthen payment systems for the **most used payment methods**
* Target marketing efforts in **high-revenue cities**
