# test_data.py

def run_tests():
    from mission_processor import count_by_priority, load_mission_data
    missions = load_mission_data()
    counts = count_by_priority(missions)
    print("Test Results:")
    print(f"High priority missions: {counts['High']}")
    assert isinstance(counts, dict) and all(k in counts for k in ["High", "Medium", "Low"]), "Counts keys missing"
    print("\u2713 All functions working")


if __name__ == "__main__":
    run_tests()
