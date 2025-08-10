# Intel Data Processor

A team exercise that combines **Trello** project management and **Git/GitHub** collaboration while building a small Python CLI that processes mission and personnel data and generates reports.

---

## 📋 Phase 1: Setup

### Trello (Team Leader – Student A)
Create a board named **Intel Data Processor** with lists:
- **Backlog**
- **In Progress**
- **Code Review**
- **Done**

Create cards:
- Setup mission data processing
- Create personnel record analyzer
- Build report generator
- Add data filters and search
- Create main interface
- Write README documentation

Assign cards & due dates to teammates.

### GitHub (Team Leader – Student A)
1. Create a repo named **intel-data-processor** initialized with `README.md`.
2. Add collaborators (Student B, Student C).
3. Copy this `.gitignore` to the repo.

### Local Setup (All Students)
```bash
git clone https://github.com/<username>/intel-data-processor.git
cd intel-data-processor
git remote -v  # verify origin (remote) vs your working copy (local)
```

---

## 🧑‍💻 Phase 2: Individual Development

### Student A – Mission Data (branch: `feature-mission-data`)
```bash
git checkout -b feature-mission-data
```
Implement functions in `mission_processor.py`, commit, and push.
```bash
git add mission_processor.py
git commit -m "Add: Mission data processing functions"
git push origin feature-mission-data
```

### Student B – Personnel Analyzer (branch: `feature-personnel`)
```bash
git checkout -b feature-personnel
```
Implement `personnel_analyzer.py`, commit, and push.
```bash
git add personnel_analyzer.py
git commit -m "Add: Personnel data analysis functions"
git push origin feature-personnel
```

### Student C – Report Generator (branch: `feature-reports`)
```bash
git checkout -b feature-reports
```
Implement `report_generator.py`, commit, and push.
```bash
git add report_generator.py
git commit -m "Add: Intelligence report generation"
git push origin feature-reports
```

---

## 🔀 Phase 3: PRs & Conflicts

Each student opens a **Pull Request** from their feature branch → `main`, moves their Trello card to **Code Review**, and requests reviews.

To create a small, intentional conflict:
```bash
# Student A
git checkout main
git checkout -b feature-main-app
# add main.py (basic version), then:
git add main.py
git commit -m "Add: Basic main program"
git push origin feature-main-app
```

**Resolve conflicts** (example flow for Student B):
```bash
git checkout main
git pull origin main
git checkout feature-personnel
git merge main
# Fix file conflicts, run the app/tests
git add .
git commit -m "Resolve: Merge conflicts"
git push origin feature-personnel
```

---

## 🧩 Phase 4: Final Integration

After reviews are approved and merged, ensure `main.py` (integrated version) runs:
```bash
python main.py
```

---

## 🛠️ Phase 5: Advanced Git

**Revert a bad commit**:
```bash
git add main.py
git commit -m "Debug: Add test output"
git revert HEAD
```

---

## ✅ Phase 6: Final Review

- Run a quick test:
```bash
python test_data.py
```
- Inspect history:
```bash
git log --oneline --graph --decorate --all
```
- Ensure all Trello cards are **Done**.

---

## 🧪 Quick Start (Local)

```bash
python main.py
# Try options 1–4, then 5 to exit.
```

## 📦 Requirements
- Python 3.9+ (no external dependencies)

## 🧭 Repo Map
```
intel-data-processor/
├── main.py
├── mission_processor.py
├── personnel_analyzer.py
├── report_generator.py
├── test_data.py
├── README.md
├── .gitignore
├── .github/
│   └── pull_request_template.md
├── scripts/
│   ├── setup_branches.ps1
│   └── setup_branches.sh
└── data/ (empty for now)
```
