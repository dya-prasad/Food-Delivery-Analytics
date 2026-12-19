import pandas as pd
import numpy as np
import matplotlib.pyplot as plt
import seaborn as sns
df = pd.read_csv("foods_delivery_fix.csv")
print(df.head())
print(df.shape)
print(df.info())
print(df.isnull().sum())
print(df.describe())

# Total Orders
print("Total Orders:", df['Order ID'].nunique())

# Total Revenue
print("Total Revenue:", df['Order Amount'].sum())

# Average Order Amount
print("Average Order Amount:", df['Order Amount'].mean())

# Average Delivery Time
print("Average Delivery Time:", df['Delivery Time (min)'].mean())

# Average Customer Rating
print("Average Customer Rating:", df['Customer Rating'].mean())

city_orders = df.groupby('City')['Order ID'].nunique().sort_values(ascending=False)

print(city_orders)

city_orders.plot(kind='bar', figsize=(10,5), title='Orders by City')
plt.xlabel('City')
plt.ylabel('Total Orders')
plt.xticks(rotation=45)
plt.savefig("Orders by City.png")
plt.show()
# Delivery Status Analysis
status = df['Delivery Status'].value_counts()

print(status)

status.plot(kind='pie', autopct='%1.1f%%',
            figsize=(6,6),
            title='Delivery Status Analysis')

plt.ylabel('')
plt.savefig("Delivery Status Analysis")
plt.show()

# Revenue by Food Category
category_revenue = df.groupby('Food Category')['Order Amount'].sum().sort_values(ascending=False)

print(category_revenue)

category_revenue.plot(kind='bar', figsize=(10,5),
                      title='Revenue by Food Category')

plt.xlabel('Food Category')
plt.ylabel('Total Revenue')
plt.xticks(rotation=45)
plt.savefig("Revenue by Food Category")
plt.show()

# Customer Rating Analysis
rating = df['Customer Rating'].value_counts().sort_index()

print(rating)

rating.plot(kind='bar', figsize=(8,5),
            title='Customer Rating Analysis')

plt.xlabel('Customer Rating')
plt.ylabel('Number of Orders')
plt.xticks(rotation=0)
plt.savefig("Customer Rating Analysis")
plt.show()

# Average Delivery Time by City
delivery_time = df.groupby('City')['Delivery Time (min)'].mean().sort_values()

print(delivery_time)

delivery_time.plot(kind='bar', figsize=(10,5),
                   title='Average Delivery Time by City')

plt.xlabel('City')
plt.ylabel('Average Delivery Time (Minutes)')
plt.xticks(rotation=45)
plt.savefig("Average Delivery Time by City")
plt.show()

# Monthly Orders Trend
df['Order Date'] = pd.to_datetime(df['Order Date'])

df['Month'] = df['Order Date'].dt.to_period('M').astype(str)

monthly_orders = df.groupby('Month')['Order ID'].nunique()

print(monthly_orders)

monthly_orders.plot(kind='line', marker='o',
                    figsize=(12,5),
                    title='Monthly Orders Trend')

plt.xlabel('Month')
plt.ylabel('Total Orders')
plt.xticks(rotation=45)
plt.grid()
plt.savefig("Monthly Orders Trend")
plt.show()



# Restaurant-wise Revenue Analysis
restaurant_revenue = df.groupby('Restaurant')['Order Amount'].sum().sort_values(ascending=False)

print(restaurant_revenue)

restaurant_revenue.plot(kind='bar', figsize=(12,5),
                        title='Restaurant-wise Revenue Analysis')

plt.xlabel('Restaurant')
plt.ylabel('Total Revenue')
plt.xticks(rotation=45)
plt.savefig("Restaurant-wise Revenue Analysis")
plt.show()

# Food Category-wise Customer Rating

category_rating = df.groupby('Food Category')['Customer Rating'].mean().sort_values(ascending=False)

print(category_rating)

category_rating.plot(kind='bar', figsize=(10,5),
                     title='Average Customer Rating by Food Category')

plt.xlabel('Food Category')
plt.ylabel('Average Customer Rating')
plt.xticks(rotation=45)
plt.savefig("Average Customer Rating by Food Category")
plt.show()
