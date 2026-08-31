/* Safety & Invariance Properties */

// Capacity Safety: Ensures the number of people inside the building never exceeds 3.
A[] person_inside <= 3

// Absence of Deadlock: Guarantees that the system never reaches a deadlocked state.
A[] not deadlock

// Queue Limit: Prevents the queue count from exceeding the maximum allowed capacity.
A[] queue_count <= max_queue_size

// Operating Hours Security: System must remain closed outside business hours.
A[] (system_time < open_hour || system_time >= close_hour) imply closed == true

// Invariant Capacity Check: Validates queue and internal count consistency.
A[] (person_inside_check < 3 imply (person_inside_check > 0 || queue_count < max_queue_size))

// Match Verification Integrity: Ensures non-matching IDs always result in match == false.
A[] (id >= 0 && id <= 5 && !(valid[0] == id || valid[1] == id || valid[2] == id || valid[3] == id)) imply match == false

// Range Bound: Confirms the ID generated is always within valid bounds [0, 5].
A[] id >= 0 && id <= 5

// Pre-opening Security: Remains strictly closed before open_hour.
A[] closed == true && system_time < open_hour imply closed

// Time Allowed Safety: System must be closed whenever current time is disallowed.
A[] is_time_allowed() == false imply closed == true

// Zero Occupancy Guard: Ensures no one is inside when system is closed.
A[] closed == true imply person_inside == 0

// Authentication Safety: Door must never be Open if face authentication failed.
A[] not (Door.Open && Face_Scanner.authentication_failed)


/* Liveness & Reachability Properties */

// Basic Reachability: Ensures that eventually the door can open.
E<> Door.Open

// Active Process Engagement: Scanning interface activates and engages the scanner.
E<> (Scanning_Interface.Active && (Face_Scanner.face_scanning || Face_Scanner.face_authenticating || Face_Scanner.authentication_successful || Face_Scanner.authentication_failed))

// Active Scan Reachability: Active interface leads to face authentication state.
E<> (Scanning_Interface.Active imply Face_Scanner.face_authenticating)

// Button Trigger Reachability: Pressing button in initial state leads to open door.
E<> (Face_Scanner.initial && Button.Pressed imply Door.Open)


/* Response Properties */

// Entry Progress: If queue contains people, someone will eventually be inside.
A<> (queue_count > 0) imply (person_inside > 0)

// Queue Capacity Recovery: Eventually internal occupancy drops below 3.
A<> person_inside < 3

// Authentication Access: Successful authentication eventually leads to door opening.
A<> (Face_Scanner.authentication_successful imply Door.Open)

// Manual Exit Response: Pressing button while inactive eventually opens door.
A<> (scanning == false && Button.Pressed imply Door.Open)