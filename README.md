# 🔐 SHA256 Password Translator (Bash)

## 📌 Overview

This project is a simple Bash script that reads plaintext passwords from a file and converts them into SHA256 hashes.

Each password is paired with its corresponding hash and written into an output file.

---

## ⚙️ How It Works

The script:

1. Reads passwords from `passwords.txt`
2. Hashes each password using `sha256sum`
3. Writes the result into `results.txt`

Output format:

```
password : hash
```

---

## 📂 Project Structure

```
hash_password_sha/
├── sha_translator.sh   # Bash script
├── passwords.txt       # Input file
├── results.txt         # Output file
└── README.md
```

---

## 🚀 Usage

### 1. Make the script executable

```bash
chmod +x sha_translator.sh
```

### 2. Run the script

```bash
./sha_translator.sh
```

---

## 🧪 Example

### Input (`passwords.txt`)

```
hello
admin
123456
```

### Output (`results.txt`)

```
hello : 2cf24dba5fb0a30e26e83b2ac5b9e29e...
admin : 8c6976e5b5410415bde908bd4dee15df...
123456 : 8d969eef6ecad3c29a3a629280e686cf...
```

---

## 🧠 Script Details

```bash
cat passwords.txt | while read ligne; do
  sha=$(echo $ligne | sha256sum)
  echo "$ligne : $sha" >> results.txt
done
```

### Explanation

- `cat passwords.txt` → reads the input file
- `while read ligne` → loops through each line
- `sha256sum` → generates the SHA256 hash
- `>> results.txt` → appends results to the output file

---

## ⚠️ Important Notes

- The output file is **not reset** before execution (results are appended)
- The hash includes extra formatting from `sha256sum` (hash + "-")
- No input validation is performed

---

## 🔒 Security Disclaimer

This project is for educational purposes only.

Do NOT use this method for real password storage.

Secure systems should use:

- Salting
- Strong algorithms like bcrypt or Argon2

---

## 💡 Possible Improvements

- Clear `results.txt` before running
- Remove the trailing "-" from `sha256sum`
- Add arguments (input/output file)
- Improve script efficiency (avoid useless `cat`)

---

## 📜 License

MIT License
