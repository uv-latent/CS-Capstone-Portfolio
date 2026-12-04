# DeveloperPortfolio

A first-semester computer science portfolio for [Utkarsh Verma](https://github.com/uv-latent). The four labs cover inspecting a Linux workstation, automating a backup, reading API data and documenting a learning path.

| Lab | Contents |
| --- | --- |
| [Linux](Linux/) | System profile, binary arithmetic and command capture |
| [Shell scripts](ShellScripts/) | System report and timestamped folder backup |
| [API](API/) | GitHub profile and public post data, jq queries and a Python summary |
| [Portfolio](Portfolio/) | Semester roadmap and one-page technical résumé |

[Six-page submission report](Portfolio/Capstone_Report.pdf) · [111-page evidence archive](Portfolio/Capstone_Evidence_Archive.pdf) · [Browse screenshots by lab and topic](Screenshots/LabArchive/README.md)

[Capstone plan and live demonstration checklist](CAPSTONE_PLAN.md) · [LinkedIn](https://www.linkedin.com/in/utkarsh-verma-10791a432) · [Portfolio website](https://uv-latent.github.io/CS-Capstone-Portfolio/)

## Run the labs

Use a Linux terminal from the repository root. Q1 has capture commands in [the system profile](Linux/system_profile.md). For Q2, use the following commands. Set the student name and roll number in your local shell for the report header.

```bash
export STUDENT_NAME="Your display name" STUDENT_ROLL="Your roll number"
./ShellScripts/sysinfo.sh > ShellScripts/sysinfo_output.txt
./ShellScripts/backup.sh "$PWD"
```

For Q3, follow the [API lab](API/api_summary.md). The [portfolio page](index.html) works as a static site.

## Lab evidence

| Evidence | What it shows |
| --- | --- |
| [Compilation workflow](Screenshots/compilation_workflow.png) | Page 1 of the Lab 1 compilation report, showing the path from C source to CPU execution. |
| [Backup demonstration](Screenshots/backup_demo.png) | A fresh run of the repository backup script showing the archive name and size. |
| [API terminal](Screenshots/api_jq.png) | Lab 3 Q3.5, page 2. The same public post appears as raw JSON, formatted JSON and a list of keys. |
| [GitHub profile](Screenshots/github_profile.png) and [LinkedIn profile](Screenshots/linkedin_profile.png) | Historical Lab 4 Q4.1 captures, pages 4 and 3. Refresh these after pinning or listing the capstone. |

The Linux output includes public excerpts from the workspace. Run the commands locally for the full live view.

## Semester lab PDFs

Each lab folder holds the combined report plus Utkarsh Verma's per-question evidence (roll 2601060046).

- [Lab 01 — Computer System Exploration & Binary Representation](Lab-01/Lab-01.pdf)
  - [Q1.1](Lab-01/2601060046_1.1_Utkarsh_Verma.pdf) · [Q1.3](Lab-01/2601060046_1.3_Utkarsh_Verma.pdf) · [Q1.4](Lab-01/2601060046_1.4_Utkarsh.pdf) · [Q1.5](Lab-01/2601060046_1.5_Utkarsh.pdf) · [Q1.6](Lab-01/2601060046_1.6_Utkarsh.pdf)
- [Lab 02 — Linux Environment & Shell Scripting](Lab-02/Lab-02.pdf)
  - [Q2.1](Lab-02/2601060046_2.1_Utkarsh.pdf) · [Q2.2](Lab-02/2601060046_2.2_Utkarsh.pdf) · [Q2.3](Lab-02/2601060046_2.3_Utkarsh.pdf) · [Q2.4](Lab-02/2601060046_2.4_Utkarsh.pdf) · [Q2.5](Lab-02/2601060046_2.5_Utkarsh.pdf) · [Q2.6](Lab-02/2601060046_2.6_Utkarsh.pdf)
- [Lab 03 — GitHub Collaboration & API Interaction](Lab-03/Lab-03.pdf)
  - [Q3.2](Lab-03/CSE103_Lab3_Q3.2_Report_Utkarsh.pdf) · [Q3.3](Lab-03/CSE103_Lab3_Q3.3_Report_Utkarsh.pdf) · [Q3.4](Lab-03/CSE103_Lab3_Q3.4_Report_Utkarsh.pdf) · [Q3.5](Lab-03/CSE103_Lab3_Q3.5_Report_Utkarsh.pdf) · [Q3.6](Lab-03/CSE103_Lab3_Q3.6_Report_Utkarsh.pdf)
- [Lab 04 — Developer Portfolio & Career Roadmap](Lab-04/Lab-04.pdf)
  - [Q4.1](Lab-04/4.1_Utkarsh_Verma_2601060046.pdf) · [Q4.2](Lab-04/4.2_Utkarsh_Verma_2601060046.pdf) · [Q4.3](Lab-04/4.3_Utkarsh_Verma_2601060046.pdf) · [Q4.4](Lab-04/4.4_Utkarsh_Verma_2601060046.pdf) · [Q4.5](Lab-04/4.5_Utkarsh_Verma_2601060046.pdf) · [Q4.6](Lab-04/4.6_Utkarsh_Verma_2601060046.pdf)
