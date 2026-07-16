# Students and Companies (S&C) Platform

## Course Project Information
* **Institution:** Politecnico di Milano
* **Course:** Software Engineering 2
* **Academic Year:** 2024-2025
* **Authors:** Lorenzo Meroi, Luciano Oliva, Francesco Poloni

---

## Project Overview
Students & Companies (S&C) is a conceptual web-based platform designed to address the gap between university students looking for internships, companies offering positions, and universities responsible for managing the academic process. 

The system facilitates:
* **Matchmaking and Recommendations:** Suggesting internships to students based on CV parameters and recommending candidate profiles to companies.
* **Selection Process Management:** Coordinating applications, interviews, and status transitions for active internships.
* **Conflict Resolution:** Enabling both students and companies to file complaints regarding ongoing or past internships, which are subsequently resolved by the student's enrolled university.
* **Feedback Collection:** Collecting evaluations from both parties to continuously improve the matching engine.

---

## Deliverables and Repository Structure
This repository contains the analysis, system architecture design, and formal model verification deliverables for the project. 

The deliverables are organized as follows:

* ***DeliveryFolder***
  * ***RASDv1.pdf***: Requirements Analysis and Specification Document. This document contains the goal analysis, user requirements, system scope, domain class diagrams, state transition models, and full list of use cases.
  * ***DDv1.pdf***: Design Document. This document contains the system architectural style (3-tier MVC and Command pattern), deployment specifications, component views, interface APIs, user interface wireframes, and traceability maps.
  * ***RASD.als***: Alloy formal specification model.
* ***Images***: Contains logo graphics and diagram elements used in the documentation.

---

## Jupyter Notebooks and Source Code
This project focuses on the system analysis, architecture specification, and formal design verification of the platform.

The system behavior is formally specified and validated through Alloy model checkers, rather than executable scripts or code notebooks.

---

## Formal Model Verification (Alloy)
The core logic constraints and system states are formally verified in *RASD.als*.

### Signatures (Entities)
* `User`: Abstract class for all system users.
* `Student`: Enrolled in a university, has recommended internships, and can take part in at most one internship.
* `Company`: Offers internships and recommends students.
* `University`: Manages enrolled students and handles complaints.
* `Internship`: Offered by a company; has states representation (ongoing or ended).
* `Complaint`: Abstract class with sub-signatures `StudentComplaint` and `CompanyComplaint`.

### Verified Assertions
The following assertions were verified using the Alloy analyzer to prove system correctness:
1. `noInteractionWithEndedInternship`: Verifies that no student can initiate or participate in an internship after it has terminated.
2. `noLeftComplaint`: Verifies that every complaint submitted in the system is handled by exactly one university (specifically the university in which the involved student is enrolled).

---

## License
This repository is licensed under the MIT License. See the *LICENSE* file for more information.
