[TR]
# 📊 Parch & Posey SQL Analizleri (PostgreSQL)

Bu repo, **Parch & Posey** şirketine ait örnek veri seti üzerinde yapılmış SQL sorgularını içerir.  
Amaç; müşteri hesapları, siparişler, satış temsilcileri, bölgeler ve web etkinlikleri üzerine analizler yapmaktır.  

---

## 📂 İçerik
- `project01.sql` → Tüm SQL sorguları.

---

## 🔍 Analiz Başlıkları

### 🧑‍💼 İletişim Analizi
- Birincil iletişim kişisinin kaç farklı şirkette görevli olduğu.

### 📦 Sipariş ve Satış Analizi
- Şirket bazında toplam sipariş sayısı ve satış tutarı.  
- Ürün kategorilerine (standart, parlak, poster) göre satış dağılımı.  
- Aylık satış trendleri ve son ay satışları.

### 👔 Satış Temsilcileri & Bölgeler
- Satış temsilcilerinin sorumlu olduğu bölgeler.  
- Bölge bazında toplam satışlar.  
- Hangi bölgenin hangi ürün kategorisinde daha güçlü olduğu.  
- En çok satış yapan temsilciler.

### 📈 Müşteri Davranışları
- Web etkinliği yüksek firmaların satış performansları.  
- Siparişlerin kümülatif satış analizi.  
- Siparişlerin firma içi büyüklük sıralaması ve yüzdelik dağılımı.  
- En son sipariş ve site giriş tarihleri.  
- En yoğun 3 web giriş günü.

---

## ⚙️ Kullanım
1. PostgreSQL ortamında veritabanınızı hazırlayın.  
2. `project01.sql` dosyasındaki sorguları çalıştırın.  
3. Her sorgunun yanında açıklayıcı yorum satırları bulunmaktadır.  

---

## 🎯 Amaç
- SQL pratiği yapmak  
- Gerçek bir şirket senaryosu üzerinde veri analizi örnekleri oluşturmak  
- Satış & müşteri davranışlarını verilerle anlamak  

[EN]
# 📊 Parch & Posey SQL Analysis (PostgreSQL)

This repository contains SQL queries built on the **Parch & Posey** sample dataset.  
The goal is to analyze customer accounts, orders, sales representatives, regions, and web activities.  

---

## 📂 Contents
- `project01.sql` → All SQL queries

---

## 🔍 Analysis Topics

### 🧑‍💼 Contact Analysis
- How many different companies each primary contact person is responsible for

### 📦 Orders & Sales Analysis
- Total number of orders and total sales per company  
- Sales breakdown by product categories (standard, gloss, poster)  
- Monthly sales trends  
- Most recent monthly sales

### 👔 Sales Representatives & Regions
- Regions covered by sales representatives  
- Total sales by region  
- Which product category performs best in each region  
- Top-performing sales representatives

### 📈 Customer Behavior
- Do companies with higher web activity also have higher sales?  
- Cumulative sales per company over time  
- Order ranking and percentile within each company  
- Last order date and last website login per company  
- Top 3 busiest web login days per company  

---

## ⚙️ Usage
1. Set up a PostgreSQL environment  
2. Run the queries from `project01.sql`  
3. Each query includes explanatory comments  

---

## 🎯 Purpose
- Practice SQL  
- Build real-world style business analysis examples  
- Understand sales & customer behavior through data  
