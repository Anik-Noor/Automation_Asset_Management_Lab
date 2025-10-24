import socket
import psutil
import csv
import os

# Create results folder if missing
os.makedirs("../results", exist_ok=True)
csv_path = "../results/asset_inventory.csv"

def get_system_info():
    info = {
        "Hostname": socket.gethostname(),
        "IP": socket.gethostbyname(socket.gethostname()),
        "CPU_Cores": psutil.cpu_count(logical=True),
        "Memory_GB": round(psutil.virtual_memory().total / (1024 ** 3), 2),
        "Disk_GB": round(psutil.disk_usage('/').total / (1024 ** 3), 2)
    }
    return info

info = get_system_info()

# Write data to CSV
write_header = not os.path.exists(csv_path)
with open(csv_path, "a", newline="") as file:
    writer = csv.DictWriter(file, fieldnames=info.keys())
    if write_header:
        writer.writeheader()
    writer.writerow(info)

print(f"✅ Asset info for {info['Hostname']} saved to {csv_path}")
