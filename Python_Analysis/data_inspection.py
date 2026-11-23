import pandas as pd

# Added encoding="latin1" in pd.read_csv() to fix
df = pd.read_csv(r"C:\Users\kk425\OneDrive\Retail_Sales_Customer_Intelligence_Analytics\Dataset\superstore_dataset2011-2015.csv",
                  encoding = "latin1")          

print(df.head())

print("Dataset Shape:", df.shape)
print("Total Rows:", df.shape[0])
print("Total Columns:", df.shape[1])

# Returns a list of all column names in the DataFrame
print("Column Names:", df.columns.tolist())

# Displays a table of Column names, Non-null content and DataType along with Memory usage
print(df.info())

print(df.isnull().sum())
print(df.duplicated().sum())