import csv

input_file = "Dataset/Telco-Customer-Churn-Clean.csv"
output_file = "Dataset/Telco-Customer-Churn-Final.csv"

with open(input_file, "r", encoding="utf-8-sig", newline="") as infile:
    reader = csv.reader(infile)

    with open(output_file, "w", encoding="utf-8", newline="") as outfile:
        writer = csv.writer(outfile)

        for row in reader:
            if len(row) == 22 and row[-1] == "":
                row = row[:-1]

            writer.writerow(row)

print("Clean CSV created successfully!")