# LogSeq-start-and-sync
LogSeq start command to sync files to iCloud drive for Windows.
It ensures that:

- iCloud → Local sync runs **before** Logseq starts  
- Local → iCloud sync runs **after** Logseq fully exits  
- All sync operations run **silently in the background**  
- Errors are logged and displayed via a Windows message box  
- All paths and settings are centralized in `config.bat`

This setup is designed for users who want a reliable, zero‑interaction sync workflow between Windows Logseq and iCloud (e.g., for iPhone/iPad access).

Why I made this:
Logseq on Windows occasionally cleared my notes while I was editing, especially when the graph was stored directly in iCloud Drive. To prevent data loss, I moved my Logseq files to a local folder. However, I still needed a reliable way to sync the graph with my iPhone/iPad. This automation provides a safe, invisible, and consistent sync workflow.

---

## 🚀 Features

### ✔ Fully silent execution  
Logseq is launched through a hidden PowerShell wrapper.  
No command windows appear during operation.

### ✔ Reliable process‑based shutdown detection  
Logseq uses a launcher process that exits immediately.  
This system waits for the **actual Logseq process** to exit before syncing.

### ✔ Two‑way sync  
- **Startup:** iCloud → Local  
- **Shutdown:** Local → iCloud  

### ✔ Error handling  
If a sync operation fails:

- An entry is written to `sync_error.log`
- A Windows message box appears with the error code

### ✔ Centralized configuration  
All paths are stored in `config.bat`.

---

## 📁 File Structure

```
├── config.bat               # Centralized settings (paths, executable)
├── start_logseq.bat         # Main launcher (sync + process monitoring)
├── start_logseq_hidden.bat  # Fully hidden launcher (recommended)
├── sync_from_icloud.bat     # Startup sync (iCloud → Local)
├── sync_to_icloud.bat       # Shutdown sync (Local → iCloud)
└── sync_error.log           # Error log (created automatically)
```


---

## ⚙️ How It Works

1. You run: start_logseq_hidden.bat
The wrapper launches `start_logseq.bat` **hidden**.
2. `start_logseq.bat`:
  1. Loads configuration  
  2. Runs `sync_from_icloud.bat`  
  3. Starts Logseq  
  4. Waits until all `Logseq.exe` processes exit  
  5. Runs `sync_to_icloud.bat`

---

## ⚠️ Notes

- iCloud for Windows may take time to upload files; this script does not force iCloud to sync instantly.
- If you open Logseq on iPhone immediately after closing it on Windows, iCloud may not have finished uploading yet.
- This workflow is optimized for reliability, not speed.
