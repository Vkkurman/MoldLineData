import sys
import json
import csv
import os

# File paths (same folder as script)
CONFIG_PATH = os.path.join(os.path.dirname(os.path.abspath(__file__)), "structure.json")
TESTS_PATH = os.path.join(os.path.dirname(os.path.abspath(__file__)), "input.txt")

# Load JSON configuration
with open(CONFIG_PATH, "r") as file:
    config = json.load(file)


def run(mode: int, *args):

    if mode == 1:
        ProcessID = int(args[0])
        ProcessIDDesc = args[1]

        new_process = {
            "ProcessID": ProcessID,
            "ProcessIDDesc": ProcessIDDesc,
            "Tests": [],
            "Associations": "Aggregated via MAX(DataValue) filtered by TestID",
            "ML Cycled": "FALSE",
            "hasMoldCar": "FALSE"
        }

        config["processes"].append(new_process)

        print(f"Added ProcessID {ProcessID}: {ProcessIDDesc}")

    elif mode == 2:

        added = 0

        with open(TESTS_PATH, "r", newline="", encoding="utf-8") as file:
            reader = csv.DictReader(file, delimiter="\t")

            for row in reader:
                ProcessID = int(row["ProcessID"])
                TestID = int(row["TestID"])
                TestIDDesc = row["TestIDDesc"]

                process = next(
                    (p for p in config["processes"]
                     if p["ProcessID"] == ProcessID),
                    None
                )

                if process is None:
                    continue

                if any(t["TestID"] == TestID for t in process["Tests"]):
                    continue

                process["Tests"].append({
                    "TestID": TestID,
                    "TestIDDesc": TestIDDesc
                })

                added += 1

        print(f"Added {added} tests.")

    elif mode == 3:
        ProcessID = int(args[0])
        name = args[1]
        value = args[2]

        process = next(
            (p for p in config["processes"]
             if p["ProcessID"] == ProcessID),
            None
        )

        if process is None:
            raise ValueError(f"ProcessID {ProcessID} not found.")

        process[name] = value

        print(f"Updated {name} for ProcessID {ProcessID} to {value}")

    else:
        raise ValueError(f"Invalid mode: {mode}")

    # Save updated JSON
    with open(CONFIG_PATH, "w") as file:
        json.dump(config, file, indent=4)

if __name__ == "__main__":
    mode = int(sys.argv[1])
    args = sys.argv[2:]

    run(mode, *args)