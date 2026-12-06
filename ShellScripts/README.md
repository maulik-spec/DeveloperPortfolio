# Shell scripts

Both scripts are written for Bash and include executable shebangs. Run on Linux/macOS or WSL:

```bash
chmod +x ShellScripts/sysinfo.sh ShellScripts/backup.sh
./ShellScripts/sysinfo.sh > ShellScripts/sysinfo_output.txt
./ShellScripts/backup.sh ./Linux
```

`backup.sh` validates its source directory, creates a timestamped gzip tarball under `$HOME/DeveloperPortfolio_Backups`, reports its size, and appends a log entry. The current author name is known; the roll number is intentionally left for the student to fill in.

The current Windows session has no Bash executable and WSL is not installed. Therefore execution and shellcheck results are not claimed. `sysinfo_output.txt` records this accurately. The scripts can be run and their output captured on a Bash host.
