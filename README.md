# 📁 Folder Copy + SHA1 Verification Tool

A PowerShell tool for copying folders and verifying that the copied files match the originals using SHA1 checksums.

This tool is designed for archival, digitization, vendor scan, SharePoint/OneDrive, physical media, and network drive transfer workflows.

The tool includes a PowerShell script and a Windows batch launcher, allowing users to start the process without manually opening PowerShell.

---

## ✨ Features

- Copies files from one folder to another
- Preserves nested folder structures
- Copies empty folders
- Does **not** move or delete original files
- Creates a SHA1 manifest for the source folder
- Creates a SHA1 manifest for the destination folder
- Compares source and destination checksums
- Creates a final CSV verification report
- Includes progress bars during checksum creation and comparison
- Creates a `_transfer_documentation` folder inside the destination folder
- Saves the Robocopy log, SHA1 manifests, and comparison report with the transferred files
- Excludes the `_transfer_documentation` folder from the destination checksum comparison
- Handles pasted paths with quotation marks or ending backslashes
- Captures Robocopy exit codes and warns if a serious copy error occurs
- Creates timestamped report files so older reports are not overwritten
- Displays a clear final result: `TRANSFER PASSED` or `REVIEW NEEDED`

---

## 🧰 Requirements

- Windows computer
- PowerShell
- Access to the source folder
- Permission to write to the destination folder
- Enough storage space in the destination location

PowerShell and Robocopy are included with Windows, so no additional software is required.

---

## 📦 Downloading the Tool

The repository includes two files:

| File | Purpose |
|---|---|
| `Copy-With-SHA1-Verification.ps1` | Main PowerShell script that performs the copy and checksum verification |
| `Run-Copy-With-SHA1-Verification.bat` | Launcher that opens and runs the PowerShell script |

### Option 1: Download the Entire Tool (Recommended)

1. Open the GitHub repository.
2. Select the green **Code** button.
3. Select **Download ZIP**.
4. Extract the downloaded ZIP file.
5. Keep both files together in the same folder.

### Option 2: Download the Files Individually

Download both files from the repository:

- `Copy-With-SHA1-Verification.ps1`
- `Run-Copy-With-SHA1-Verification.bat`

Save both files in the same folder on your computer.

**Important:** Both files must remain together for the BAT launcher to work correctly.

---

## ▶️ Running the Tool

Once both files have been downloaded:

1. Locate `Run-Copy-With-SHA1-Verification.bat`.
2. Double-click the BAT file.
3. A PowerShell window will open.
4. Paste the source folder path when prompted.
5. Paste the destination folder path when prompted.
6. Review the paths and type `COPY` in all capital letters to begin.
7. Press Enter.

The script will begin copying files and creating verification reports.

The BAT launcher automatically locates the PowerShell script in the same folder, so users do not need to edit any file paths or manually run PowerShell commands.

**Do not move either file while the process is running.**

### Running the PowerShell Script Manually

Users can also run the PowerShell script without the BAT launcher:

1. Right-click `Copy-With-SHA1-Verification.ps1`.
2. Select **Run with PowerShell**.
3. Follow the prompts.

The BAT launcher is simply a convenient way to start the script.

---

## 📍 Source and Destination Paths

The **source folder** is the folder you are copying from.

Example source paths:

```text
E:\Box001
C:\Users\YourName\Desktop\TransferFolder
C:\Users\YourName\OneDrive - Organization Name\Shared Folder
```

The **destination folder** is the folder you are copying to.

Example destination paths:

```text
J:\Digital_Projects\Vendor_Scans\Box001
D:\Preservation_Copies\Box001
```

If the destination folder does not exist, the script will try to create it.

The script also cleans up pasted paths by removing quotation marks and ending backslashes. For example, these should both work:

```text
"J:\Digital_Projects\Vendor_Scans\Box001"
J:\Digital_Projects\Vendor_Scans\Box001\
```

---

## ⚠️ Important Notes

- The source folder must already exist. If the source path is incorrect, the script will stop before copying anything.
- The destination folder will be created if it does not already exist.
- When prompted, type `COPY` in all capital letters to begin.
- If anything other than `COPY` is entered, the script will cancel.
- Each report includes a date and time in the file name so older reports are not overwritten.
- The script copies file data, attributes, and timestamps.
- The script does not copy advanced security permissions, ownership metadata, or auditing information.
- For the cleanest verification report, use an empty destination folder when possible.
- The script creates a `_transfer_documentation` folder inside the destination folder.
- The `_transfer_documentation` folder is excluded from destination checksum comparison so the report files do not appear as extra destination files.
- The transfer documentation should stay with the transferred files as evidence of the copy and verification process.

---

## 🪜 Workflow

The script runs in four main stages.

### 1. Copy Files and Folders

The script uses Robocopy to copy files, subfolders, empty folders, timestamps, and basic file attributes.

Robocopy is run with options that support restartable copying, limited retries, multithreaded copying, and logging.

The Robocopy log is saved inside the `_transfer_documentation` folder in the destination folder.

### 2. Check the Robocopy Result

After the copy step, the script captures the Robocopy exit code.

Robocopy exit codes below `8` are not treated as serious errors by this script. If Robocopy returns exit code `8` or higher, the script displays a warning and points to the Robocopy log.

The script will still continue to the checksum steps so the final report can show what copied, what is missing, and what does not match.

### 3. Create SHA1 Manifests

The script creates two checksum manifests:

- One for the source folder
- One for the destination folder

Each manifest includes:

- Relative file path
- Full file path
- File size in bytes
- SHA1 checksum

The destination manifest does not include files inside the `_transfer_documentation` folder.

### 4. Compare Checksums

The script compares source and destination files by relative path and SHA1 checksum.

It then creates a final CSV report showing the status of each file.

At the end, the script displays a clear final result:

```text
TRANSFER PASSED
```

or:

```text
REVIEW NEEDED
```

---

## 📊 Progress Bars

During checksum creation and comparison, the script displays progress bars in PowerShell.

The progress bars show:

- Which step is running
- How many files have been processed
- The total number of files
- The current file being checked

Example:

```text
Creating destination SHA1 checksums
File 148 of 932 - image0148.tif
```

This is especially helpful for large transfers or slow network drives.

---

## 📄 Reports Created

All reports are saved inside a `_transfer_documentation` folder in the destination folder.

Example destination folder:

```text
Box001
    Folder001
        image001.tif
        image002.tif
    Folder002
        document001.pdf
    _transfer_documentation
        Robocopy_Log_2026-06-11_14-30-00.txt
        Source_SHA1_Manifest_2026-06-11_14-30-00.csv
        Destination_SHA1_Manifest_2026-06-11_14-30-00.csv
        Checksum_Compare_Report_SHA1_2026-06-11_14-30-00.csv
```

Each report includes a timestamp in the file name so that reports from previous runs are not overwritten.

### Robocopy Log

A text log showing what happened during the copy.

Example:

```text
Robocopy_Log_2026-06-11_14-30-00.txt
```

Review this log if Robocopy reports a serious error.

### Source SHA1 Manifest

A CSV listing source files and their SHA1 checksums.

Example:

```text
Source_SHA1_Manifest_2026-06-11_14-30-00.csv
```

### Destination SHA1 Manifest

A CSV listing destination files and their SHA1 checksums.

Example:

```text
Destination_SHA1_Manifest_2026-06-11_14-30-00.csv
```

The `_transfer_documentation` folder is excluded from the destination manifest.

### Checksum Comparison Report

A CSV comparing source and destination files.

Example:

```text
Checksum_Compare_Report_SHA1_2026-06-11_14-30-00.csv
```

This is the main report to review.

---

## ✅ Reading the Comparison Report

Open the checksum comparison report in Excel and review the `Status` column.

| Status | Meaning |
|---|---|
| `MATCH` | The source and destination files match. |
| `MISMATCH` | The files exist in both locations, but their checksums differ. |
| `MISSING_IN_DESTINATION` | The file exists in the source but not in the destination. |
| `EXTRA_IN_DESTINATION` | The file exists in the destination but not in the source. |
| `ERROR_READING_SOURCE` | The source file could not be read. |
| `ERROR_READING_DESTINATION` | The destination file could not be read. |

For a successful transfer, every source file should show:

```text
MATCH
```

---

## 🟢 Final Transfer Result

At the end of the script, PowerShell will display one of two final results.

### Transfer Passed

```text
TRANSFER PASSED: All source files matched destination files.
```

This means:

- Robocopy did not report a serious error.
- Every source file was found in the destination.
- Every source file matched the destination file by SHA1 checksum.
- No files were unreadable.
- No extra files were found in the destination.

This is the result you want to see.

### Review Needed

```text
REVIEW NEEDED: Some files were missing, mismatched, unreadable, extra, or Robocopy reported a serious error.
```

This means the transfer needs review before it should be treated as successfully verified.

Review the checksum comparison report and, if needed, the Robocopy log.

---

## ➕ About `EXTRA_IN_DESTINATION`

`EXTRA_IN_DESTINATION` means the destination folder contains a file that was not found in the source folder.

This does **not always mean the copy failed**.

It usually means the destination folder already had files in it before the script was run.

To avoid extra-file warnings, start with an empty destination folder when possible.

The script does not count the `_transfer_documentation` folder as extra content because that folder is intentionally created to store the transfer reports.

---

## 🔁 If Something Fails

If the comparison report shows:

- `MISMATCH`
- `MISSING_IN_DESTINATION`
- `ERROR_READING_SOURCE`
- `ERROR_READING_DESTINATION`

Do not delete the original files.

Recommended next steps:

1. Review the checksum comparison report.
2. Review the Robocopy log if the script reported a Robocopy warning.
3. Check that both the source and destination locations are still connected and accessible.
4. Run the script again with the same source and destination.
5. Review the new comparison report.

Robocopy can skip files that already copied successfully and retry files that failed.

---

## 🗂️ Nested Folders

The script preserves nested folder structures.

Example source:

```text
Box001
    Folder001
        image001.tif
        image002.tif
    Folder002
        document001.pdf
```

Example destination:

```text
Box001
    Folder001
        image001.tif
        image002.tif
    Folder002
        document001.pdf
```

---

## 📭 Empty Folders

The script copies empty folders.

If the source folder contains empty folders but no files, the Robocopy log will still document the folder copy. However, the SHA1 manifests may not contain file rows because checksums are only created for files, not folders.

---

## 🧾 About SHA1

SHA1 is a checksum algorithm used to create a digital fingerprint for a file.

If the source file and destination file have the same SHA1 checksum, the file contents match.

This script uses SHA1 for transfer verification. Some preservation workflows may require SHA256 instead, depending on institutional policy.

---

## ☁️ SharePoint and OneDrive Notes

If copying from SharePoint or OneDrive, it is best to fully download the files before running the script.

In File Explorer:

1. Right-click the SharePoint or OneDrive folder.
2. Select **Always keep on this device**.
3. Wait for OneDrive to finish syncing.
4. Run the script.

After the transfer is complete and verified, you can right-click the folder and choose **Free up space** if needed.

---

## 💾 Physical Media Notes

If copying from an external hard drive, flash drive, CD, DVD, or other physical media:

- Keep the media connected until the script finishes.
- Do not unplug the device during the transfer.
- Save the reports with the transferred files.
- If errors appear, check that the media is still connected and readable.
- Some errors may indicate damaged or unreadable files.

---

## 🌙 Tips for Large Transfers

- Copy one box or major folder at a time.
- Use an empty destination folder when possible.
- Keep the computer awake.
- Do not close PowerShell while the script is running.
- Expect destination checksums on network drives to take longer.
- Keep the `_transfer_documentation` folder with the transferred files.
- Review the comparison report before deleting, moving, or changing anything.

---

## 🧡 Final Check

A successful transfer should show:

```text
TRANSFER PASSED: All source files matched destination files.
```

The checksum comparison report should show:

```text
MATCH
```

for every source file.

If the script shows:

```text
REVIEW NEEDED
```

review the checksum comparison report and the Robocopy log before treating the transfer as complete.

If the script reports a Robocopy exit code of `8` or higher, review the Robocopy log even if some files show `MATCH` in the checksum report.

---

## 🤖 AI Transparency

This tool was developed with assistance from generative AI. The script was reviewed and tested to support its intended file-copying and checksum-verification workflow.

Users should review the script and test it with sample files before using it in production or preservation workflows.
