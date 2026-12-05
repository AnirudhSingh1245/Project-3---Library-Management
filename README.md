<div align="center">

# 📚 Library Manager

### Keep track of every book you lend, in one simple desktop app.

Just download, extract and double-click.

<br>

<a href="https://github.com/AnirudhSingh1245/Project-3---Library-Management/releases/latest/download/LibraryManager-Windows.zip">
  <img src="https://img.shields.io/badge/⬇%20Download%20for%20Windows-2ea44f?style=for-the-badge&logo=windows&logoColor=white" alt="Download for Windows">
</a>

<br><br>

![Platform](https://img.shields.io/badge/platform-Windows-0078D6?style=flat-square&logo=windows&logoColor=white)
![Java](https://img.shields.io/badge/built%20with-Java-ED8B00?style=flat-square&logo=openjdk&logoColor=white)
![Database](https://img.shields.io/badge/storage-SQLite-003B57?style=flat-square&logo=sqlite&logoColor=white)
![Latest release](https://img.shields.io/github/v/release/AnirudhSingh1245/Project-3---Library-Management?style=flat-square&color=blue)
![Downloads](https://img.shields.io/github/downloads/AnirudhSingh1245/Project-3---Library-Management/total?style=flat-square&color=brightgreen)

</div>

<!--
  Add a screenshot: save an image as docs/screenshot.png, then remove this comment markers
  and uncomment the line below.

  <p align="center"><img src="docs/screenshot.png" width="800" alt="Library Manager screenshot"></p>
-->

---

## 🚀 Get started in 30 seconds

| Step | What to do |
|:---:|---|
| **1** | Click the green **Download for Windows** button above. |
| **2** | Right-click the downloaded zip and choose **Extract All**. |
| **3** | Open the `LibraryManager` folder and double-click **`LibraryManager.exe`**. |

That's it. You don't need to install anything else.

> [!TIP]
> Always **extract the zip first**. The app won't run correctly from inside the zip.

> [!NOTE]
> **Windows says "protected your PC"?** The app isn't code-signed yet, so Windows shows this for new apps.
> Click **More info**, then **Run anyway**. It only appears the first time.

---

## ✨ What it can do

| | Feature |
|:---:|---|
| 📊 | **Dashboard** with total, active, due-today and overdue records at a glance |
| ➕ | **Issue books** by saving who borrowed what and when it's due |
| ✏️ | **Update or delete** records any time |
| 🔍 | **Search and sort** to find a record quickly |
| 🚦 | **Automatic status**: Active, Due today or Overdue |
| ✅ | **Input checks** for IDs, phone numbers, emails and dates, so bad data stays out |
| 💾 | **Auto-save** locally. Close the app and your records are still there. |

---

## 💾 Your data

Everything is stored on **your own computer**. Nothing is uploaded anywhere.

```
C:\Users\<your name>\.library-manager\library.db
```

- ✅ Kept when you close the app or update to a newer version
- 💼 **Backup:** copy `library.db` somewhere safe
- 🔄 **Start fresh:** close the app and delete `library.db`

---

## ❓ FAQ

<details>
<summary><b>Do I need to install Java?</b></summary>

No. The download already includes everything the app needs.
</details>

<details>
<summary><b>Does it work on Mac or Linux?</b></summary>

The ready-made download is for Windows only. Developers can build their own version from the source (see below).
</details>

<details>
<summary><b>The app doesn't open</b></summary>

Make sure you extracted the **whole zip** and that you're running `LibraryManager.exe` from the extracted folder, not from inside the zip. If Windows shows a blue warning, click **More info > Run anyway**.
</details>

<details>
<summary><b>I clicked "Download ZIP" on the green Code button and there's no .exe</b></summary>

That button gives you the **source code**, not the app. Use the **Download for Windows** button at the top of this page, or the [Releases page](https://github.com/AnirudhSingh1245/Project-3---Library-Management/releases).
</details>

<details>
<summary><b>Where are my records saved?</b></summary>

In `C:\Users\<your name>\.library-manager\library.db` on your computer. See the **Your data** section above.
</details>

<details>
<summary><b>Is it safe to run?</b></summary>

Yes, the full source code is in this repo. Windows warns about it only because the app isn't signed with a paid code-signing certificate.
</details>

---

## 🧑‍💻 For developers

<details>
<summary><b>Click to open build instructions</b></summary>

<br>

You only need this if you want to change the code. Regular users can skip it.

**Requirements:** JDK 17 or later (with `javac`, `jar` and `jpackage`).

### Project layout

```
Project-3---Library-Management/
├── Project3.java        # the whole application (package question.company)
├── build.bat            # builds the Windows app
├── lib/
│   └── sqlite-jdbc-3.41.2.2.jar
└── database/
    └── library.sql      # only needed for optional MySQL mode
```

### Build the Windows app

1. Open Command Prompt inside the project folder.
2. Make sure your JDK's `bin` folder is on the PATH, for example:
   ```
   set PATH=C:\path\to\your\jdk\bin;%PATH%
   ```
3. Run:
   ```
   build.bat
   ```
4. Your app is created at `dist\LibraryManager\LibraryManager.exe`. Zip the whole `LibraryManager` folder to share it.

### Run without building the app

```
mkdir out
javac -cp "lib/*" -d out Project3.java
java -cp "out;lib/*" question.company.Project3
```

On Mac or Linux, use `:` instead of `;` in the classpath.

### Run modes

| Flag | What it does |
|---|---|
| *(none)* | Normal mode. Saves to local SQLite. |
| `--demo` | Empty in-memory data. Nothing is saved. |
| `--mysql` | Uses MySQL instead of SQLite. |

### Optional: MySQL mode

1. Install MySQL and make sure it's running.
2. Import `database/library.sql`.
3. Download MySQL Connector/J and put its `.jar` in `lib/`.
4. In `Project3.java`, find `MySqlStore` and set your own MySQL user and password in the `DriverManager.getConnection(...)` line. Never commit your real password.
5. Compile and run with the flag:
   ```
   java -cp "out;lib/*" question.company.Project3 --mysql
   ```

### Troubleshooting

| Problem | Fix |
|---|---|
| `javac` or `jpackage` is not recognized | Install JDK 17+ and add its `bin` folder to the PATH. |
| `build.bat` is not recognized | Open Command Prompt inside the project folder first. |
| "No suitable driver found" | The JDBC `.jar` is missing from `lib/`. |

</details>

---

<div align="center">

Made with ☕ by [Anirudh Singh](https://github.com/AnirudhSingh1245)

If this helped you, consider giving the repo a ⭐

</div>
