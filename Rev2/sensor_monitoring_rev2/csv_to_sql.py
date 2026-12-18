import csv

path: str = "/home/august/Dokumente/BAI/Semester_3/Rechnernetze/Projekt/2026_Studentenprojekt_IFI/Beispielmesswerte/BHMZ_Maestro_Zephyr/zephyr_data_2026-01.csv"

with open(path, "r") as csvfile:
    csvreader = csv.reader(csvfile)

    fields = next(csvreader)

    for row in csvreader:
        time = row[0].strip()
        print(f"insert into sensor_monitoring_rev2 (MesswertID, MessgroesseID, wert, Zeit, sensor_ID) value (0, 0, 0, {time}, 0);")
    
