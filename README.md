# Door Unlocking Through Face Detection System (Formal Methods)

An automated access control system verified using formal methods (UPPAAL). The system manages queue dynamics, biometric face scanning, button interactions, and door mechanics, verified against temporal logic specifications (Safety, Liveness, Response, and Reachability).

---

## 👥 Course & Authors

* **Course:** SE320 - Formal Methods
* **Class:** BESE 13B
* **Institution:** Department of Computing, SEECS - NUST

### Project Team
* **Ayesha Siddiqa** (CMS ID: 407198)
* **Amna Ahmed** (CMS ID: 408099)
* **Navaal Iqbal** (CMS ID: 409977)

---

## 📌 Project Overview

This system regulates biometric-controlled building access while adhering to strictly enforced capacity limits (max 3 people inside), business hours, and safety properties:
* **Queue Manager:** Handles building capacity (`person_inside <= 3`) and queue transitions.
* **Door Controller:** Manages state transitions (`Closed`, `Opening`, `Open`, `Closing`).
* **Face Scanner:** Performs scanning and user authentication against valid IDs.
* **Scanning Interface & Button:** Manages session initialization and user triggers.

---

## 🛠 Tools Required

To run and verify the models included in this repository:
* **Tool:** [UPPAAL 4.1 / 5.0+](https://uppaal.org/)
* **Formal Language:** Timed Automata & TCTL (Timed Computation Tree Logic)

---

## 🚀 How to Run & Verify

1. **Clone the Repository:**
   ```bash
   git clone [https://github.com/your-username/your-repo-name.git](https://github.com/your-username/your-repo-name.git)
   cd your-repo-name
   ```

2. **Open Model in UPPAAL:**
   * Launch UPPAAL.
   * Go to `File -> Open System` and select `models/door_unlocking_system.xml`.

3. **Run Verifications:**
   * Open the **Verifier** tab in UPPAAL.
   * Load queries from `queries/properties.q` (or inspect embedded queries).
   * Click **Check** to verify safety, liveness, response, and reachability properties.

---

## 📑 Verified Properties Summary

| Type | Property Sample | Description | Result |
| :--- | :--- | :--- | :---: |
| **Safety** | `A[] person_inside <= 3` | Building capacity never exceeds 3. | ✅ Passed |
| **Safety** | `A[] not deadlock` | System is strictly deadlock-free. | ✅ Passed |
| **Safety** | `A[] not (Door.Open && Face_Scanner.authentication_failed)` | Door never opens on failed authentication. | ✅ Passed |
| **Liveness**| `E<> Door.Open` | The door can eventually reach the open state. | ✅ Passed |
| **Response**| `A<> (Face_Scanner.authentication_successful imply Door.Open)` | Successful scan eventually leads to door opening. | ✅ Passed |

---

## 🖼 System Architecture & Automata

*(Optional: Insert screenshots or export diagrams of your state machines here)*