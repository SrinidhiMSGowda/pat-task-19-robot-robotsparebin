# Task 19: Robot Framework intro (RobotSpareBin)
Doc: https://docs.google.com/document/d/1bf-x5NBLrXNFGKDUwLwbOa6hN9doZrwE7e6n_0-6540/edit
Site: https://robotsparebinindustries.com

- Set up a Robot Framework project in PyCharm or VS Code, with SeleniumLibrary and BuiltIn.
- Keyword-driven design: write reusable keywords such as Open Browser, Login, Verify Login and Logout.
- Test case: open the site, log in with valid credentials, confirm the login by checking for an element on the landing page, then log out.
- Comment what each keyword does. Push the whole project to a **public** repo.

## Setup & run
```bash
python3 -m venv .venv && source .venv/bin/activate
pip install -r requirements.txt
robot -d results tests/
```

## Rules (from the task doc)
- [ ] Comments on every keyword
- [ ] Whole project pushed, repo set to **Public** (private = no marks)
- [ ] Repo URL submitted on Zen
