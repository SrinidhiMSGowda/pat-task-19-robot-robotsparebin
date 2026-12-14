# Task 19: Robot Framework intro (RobotSpareBin)
Doc: https://docs.google.com/document/d/1bf-x5NBLrXNFGKDUwLwbOa6hN9doZrwE7e6n_0-6540/edit
Site: https://robotsparebinindustries.com

- Set up a Robot Framework project in PyCharm or VS Code, with SeleniumLibrary and BuiltIn.
- Keyword-driven design: write reusable keywords such as Open Browser, Login, Verify Login and Logout.
- Test case: open the site, log in with valid credentials, confirm the login by checking for an element on the landing page, then log out.
- Comment what each keyword does. Push the whole project to a **public** repo.

## Project structure
```
.gitignore
requirements.txt
resources/keywords.robot
resources/variables.robot
tests/login.robot
```

## Setup & run
```bash
python3 -m venv .venv && source .venv/bin/activate
pip install -r requirements.txt
robot -d results tests/            # results/report.html, results/log.html
```

## Notes
- Demo login `maria` / `thoushallnotpass` is printed on the site's own login page.
- Keywords live in `resources/keywords.robot`, variables in `resources/variables.robot`.
- Make the GitHub repo **Public**.
