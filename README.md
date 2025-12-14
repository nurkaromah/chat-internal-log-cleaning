# Chat Internal Log Cleaning with Sed

## Description
This project simulates a real-world log cleaning workflow using
Linux command-line tools, with a focus on `sed` and shell pipelines.

The goal is to transform raw chat logs into a clean, normalized,
and analysis-ready format.

---

## What is Raw Log?
A raw log is original data collected directly from a system before
any cleaning or transformation is applied.

In this project, `raw_chat_internal.log` represents unprocessed logs
that may contain:

- Mixed letter cases
- Inconsistent date formats
- Special characters and accents
- Noise and unnecessary symbols
- Error messages mixed with normal events

---

## Problem
The raw chat log contains:

- Mixed uppercase and lowercase letters
- Inconsistent date separators
- Non-ASCII characters (accented letters)
- Noisy symbols
- Error messages mixed with normal activity logs

These issues make the data difficult to analyze or process further.

---

## Solution
A `sed`-based pipeline is used to clean and normalize the data by:

- Standardizing date formats (`YYYY-MM-DD`)
- Converting all text to lowercase
- Normalizing accented characters
- Whitelisting allowed characters
- Normalizing username delimiters
- Flagging error messages
- Separating clean logs from error logs

---

## Output
The pipeline produces two outputs:

### `cleaned_chat_internal.log`
Contains clean, normalized, non-error log entries.

### `error_chat_internal.log`
Contains error log entries flagged with `CHECK!!` for further inspection.

---

## Tools Used
- Bash
- `sed` (stream editor)
- Linux shell pipeline

---

## How to Run
Make the script executable:

```bash
chmod +x pipeline_sed.sh
./pipeline_sed.sh
