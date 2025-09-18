;; Wellness Guardian Smart Contract
;; Privacy-focused mental health support platform with anonymous profiles and crisis intervention
;; version: 1.0
;; summary: Anonymous mental health support with crisis intervention and peer matching
;; description: Provides secure mental health tracking, crisis intervention, and community support

;; Constants
(define-constant CONTRACT_OWNER tx-sender)
(define-constant ERR_UNAUTHORIZED (err u500))
(define-constant ERR_PROFILE_NOT_FOUND (err u501))
(define-constant ERR_INVALID_MOOD_SCORE (err u502))
(define-constant ERR_CRISIS_THRESHOLD_EXCEEDED (err u503))
(define-constant ERR_COUNSELOR_NOT_AVAILABLE (err u504))
(define-constant ERR_INVALID_PEER_MATCH (err u505))
(define-constant ERR_MEDICATION_NOT_FOUND (err u506))
(define-constant ERR_SUPPORT_GROUP_FULL (err u507))
(define-constant ERR_PRIVACY_VIOLATION (err u508))
(define-constant ERR_INSUFFICIENT_REPUTATION (err u509))

;; Mental Health Constants
(define-constant CRISIS_THRESHOLD u20) ;; Score below 20 triggers crisis protocols
(define-constant MOOD_SCORE_MIN u0)
(define-constant MOOD_SCORE_MAX u100)
(define-constant MIN_PEER_REPUTATION u500)
(define-constant MAX_SUPPORT_GROUP_SIZE u12)
(define-constant COUNSELOR_SESSION_DURATION u3600) ;; 1 hour in seconds
(define-constant CRISIS_RESPONSE_TIME u300) ;; 5 minutes max response

;; Profile Status Constants
(define-constant STATUS_STABLE u0)
(define-constant STATUS_AT_RISK u1)
(define-constant STATUS_CRISIS u2)
(define-constant STATUS_RECOVERY u3)
(define-constant STATUS_MAINTENANCE u4)

;; Data Variables
(define-data-var profile-counter uint u0)
(define-data-var counselor-counter uint u0)
(define-data-var support-group-counter uint u0)
(define-data-var crisis-intervention-counter uint u0)
(define-data-var total-mood-entries uint u0)
(define-data-var total-medication-logs uint u0)

;; Data Maps

;; Anonymous mental health profiles
(define-map wellness-profiles
  uint
  {
    anonymous-id: (buff 32), ;; Cryptographic anonymous identifier
    created-at: uint,
    last-active: uint,
    current-mood-score: uint,
    mood-trend: int, ;; positive or negative trend
    crisis-risk-level: uint,
    status: uint,
    privacy-level: uint, ;; 1-5, 5 being maximum privacy
    emergency-contact-hash: (optional (buff 32)), ;; encrypted emergency contact
    support-preferences: (string-ascii 128),
    therapy-goals: (string-ascii 256),
    recovery-stage: uint, ;; 1-10 scale
    total-sessions: uint,
    milestone-count: uint
  }
)

;; Mood and symptom tracking entries
(define-map mood-entries
  uint
  {
    profile-id: uint,
    mood-score: uint, ;; 0-100 scale
    anxiety-level: uint,
    depression-indicators: uint,
    energy-level: uint,
    sleep-quality: uint,
    social-engagement: uint,
    entry-timestamp: uint,
    notes-hash: (optional (buff 32)), ;; encrypted notes
    triggers-identified: (list 5 (string-ascii 32)),
    coping-strategies-used: (list 3 (string-ascii 32))
  }
)

;; Professional counselor registry
(define-map verified-counselors
  uint
  {
    counselor-address: principal,
    license-hash: (buff 32), ;; encrypted license verification
    specializations: (list 5 (string-ascii 32)),
    availability-hours: (string-ascii 64),
    session-rate: uint,
    reputation-score: uint,
    total-sessions: uint,
    crisis-certified: bool,
    languages-spoken: (list 3 (string-ascii 16)),
    verified-at: uint,
    next-available: uint
  }
)

;; Peer support matching and community
(define-map peer-supporters
  uint
  {
    supporter-profile-id: uint,
    support-categories: (list 5 (string-ascii 32)),
    experience-level: uint, ;; 1-10, years in recovery/support
    reputation-score: uint,
    availability-status: bool,
    total-support-sessions: uint,
    success-rate: uint, ;; percentage of positive outcomes
    peer-certifications: (list 3 (string-ascii 32)),
    mentorship-capacity: uint,
    cultural-background: (optional (string-ascii 32))
  }
)

;; Crisis intervention tracking
(define-map crisis-interventions
  uint
  {
    profile-id: uint,
    crisis-level: uint, ;; 1-5 severity
    intervention-type: (string-ascii 32), ;; hotline, emergency, counselor
    responder-id: (optional uint),
    response-time: uint, ;; seconds to first contact
    intervention-timestamp: uint,
    resolution-status: (string-ascii 16), ;; pending, resolved, escalated
    follow-up-required: bool,
    safety-plan-updated: bool,
    resource-provided: (string-ascii 128)
  }
)

;; Medication tracking and adherence
(define-map medication-tracking
  { profile-id: uint, medication-id: uint }
  {
    medication-hash: (buff 32), ;; encrypted medication name
    dosage-hash: (buff 32), ;; encrypted dosage information
    frequency: uint, ;; times per day
    adherence-rate: uint, ;; percentage compliance
    side-effects-reported: (list 5 (string-ascii 32)),
    effectiveness-score: uint, ;; 1-10 patient reported
    started-date: uint,
    last-taken: uint,
    missed-doses: uint,
    notes-hash: (optional (buff 32))
  }
)

;; Support group management
(define-map support-groups
  uint
  {
    group-name-hash: (buff 32), ;; encrypted group name
    focus-area: (string-ascii 32), ;; depression, anxiety, addiction, etc.
    group-type: (string-ascii 16), ;; peer, professional, mixed
    max-members: uint,
    current-members: uint,
    facilitator-id: (optional uint),
    meeting-schedule: (string-ascii 64),
    privacy-level: uint,
    member-list: (list 12 uint), ;; profile IDs
    created-at: uint,
    last-meeting: uint
  }
)

;; Treatment progress and milestones
(define-map treatment-progress
  uint
  {
    profile-id: uint,
    progress-type: (string-ascii 32), ;; therapy, medication, self-care
    baseline-score: uint,
    current-score: uint,
    improvement-rate: int, ;; positive or negative change
    milestones-achieved: (list 10 (string-ascii 32)),
    setbacks-recorded: uint,
    treatment-duration: uint, ;; days in treatment
    next-goal: (string-ascii 128),
    provider-notes: (optional (buff 32)), ;; encrypted provider notes
    last-updated: uint
  }
)

;; Anonymous community challenges and gamification
(define-map wellness-challenges
  uint
  {
    challenge-name: (string-ascii 64),
    description: (string-ascii 256),
    challenge-type: (string-ascii 32), ;; daily, weekly, monthly
    target-metric: (string-ascii 32),
    target-value: uint,
    participants: uint,
    start-date: uint,
    end-date: uint,
    rewards-pool: uint,
    completion-rate: uint
  }
)

;; Public Functions

;; Create anonymous mental health profile
(define-public (create-anonymous-profile (anonymous-id (buff 32)) (privacy-level uint) (emergency-contact-hash (optional (buff 32))))
  (let (
    (profile-id (+ (var-get profile-counter) u1))
    (current-block block-height)
  )
    (asserts! (<= privacy-level u5) ERR_PRIVACY_VIOLATION)
    (asserts! (>= privacy-level u1) ERR_PRIVACY_VIOLATION)
    
    ;; Create anonymous profile
    (map-set wellness-profiles profile-id {
      anonymous-id: anonymous-id,
      created-at: current-block,
      last-active: current-block,
      current-mood-score: u50, ;; Neutral starting point
      mood-trend: 0,
      crisis-risk-level: u0,
      status: STATUS_STABLE,
      privacy-level: privacy-level,
      emergency-contact-hash: emergency-contact-hash,
      support-preferences: "",
      therapy-goals: "",
      recovery-stage: u1,
      total-sessions: u0,
      milestone-count: u0
    })
    
    ;; Update counter
    (var-set profile-counter profile-id)
    
    (ok profile-id)
  )
)

;; Log mood and symptom entry
(define-public (log-mood-entry (profile-id uint) (mood-score uint) (anxiety-level uint) (depression-indicators uint)
                               (energy-level uint) (sleep-quality uint) (triggers (list 5 (string-ascii 32))))
  (let (
    (profile (unwrap! (map-get? wellness-profiles profile-id) ERR_PROFILE_NOT_FOUND))
    (entry-id (+ (var-get total-mood-entries) u1))
    (current-block block-height)
  )
    (asserts! (<= mood-score MOOD_SCORE_MAX) ERR_INVALID_MOOD_SCORE)
    (asserts! (>= mood-score MOOD_SCORE_MIN) ERR_INVALID_MOOD_SCORE)
    
    ;; Create mood entry
    (map-set mood-entries entry-id {
      profile-id: profile-id,
      mood-score: mood-score,
      anxiety-level: anxiety-level,
      depression-indicators: depression-indicators,
      energy-level: energy-level,
      sleep-quality: sleep-quality,
      social-engagement: u50, ;; Default value
      entry-timestamp: current-block,
      notes-hash: none,
      triggers-identified: triggers,
      coping-strategies-used: (list)
    })
    
    ;; Update profile with new mood score
    (map-set wellness-profiles profile-id (merge profile {
      current-mood-score: mood-score,
      last-active: current-block,
      crisis-risk-level: (calculate-crisis-risk mood-score anxiety-level depression-indicators)
    }))
    
    ;; Trigger crisis intervention if needed
    (if (< mood-score CRISIS_THRESHOLD)
      (begin 
        (unwrap-panic (trigger-crisis-intervention profile-id mood-score))
        u1
      )
      u0
    )
    
    ;; Update counter
    (var-set total-mood-entries entry-id)
    
    (ok entry-id)
  )
)

;; Register as verified counselor
(define-public (register-counselor (license-hash (buff 32)) (specializations (list 5 (string-ascii 32)))
                                   (session-rate uint) (crisis-certified bool))
  (let (
    (counselor-id (+ (var-get counselor-counter) u1))
    (current-block block-height)
  )
    (asserts! (> session-rate u0) ERR_INVALID_PEER_MATCH)
    
    ;; Create counselor entry
    (map-set verified-counselors counselor-id {
      counselor-address: tx-sender,
      license-hash: license-hash,
      specializations: specializations,
      availability-hours: "",
      session-rate: session-rate,
      reputation-score: u1000,
      total-sessions: u0,
      crisis-certified: crisis-certified,
      languages-spoken: (list "English"),
      verified-at: current-block,
      next-available: current-block
    })
    
    ;; Update counter
    (var-set counselor-counter counselor-id)
    
    (ok counselor-id)
  )
)

;; Request peer support matching
(define-public (request-peer-support (profile-id uint) (support-categories (list 5 (string-ascii 32))) (urgency-level uint))
  (let (
    (profile (unwrap! (map-get? wellness-profiles profile-id) ERR_PROFILE_NOT_FOUND))
    (match-score (find-best-peer-match support-categories urgency-level))
  )
    ;; Update profile to show support request
    (map-set wellness-profiles profile-id (merge profile {
      support-preferences: "peer-support-requested",
      last-active: block-height
    }))
    
    (ok match-score)
  )
)

;; Schedule counselor session
(define-public (schedule-counselor-session (profile-id uint) (counselor-id uint) (session-time uint))
  (let (
    (profile (unwrap! (map-get? wellness-profiles profile-id) ERR_PROFILE_NOT_FOUND))
    (counselor (unwrap! (map-get? verified-counselors counselor-id) ERR_COUNSELOR_NOT_AVAILABLE))
  )
    (asserts! (<= (get next-available counselor) session-time) ERR_COUNSELOR_NOT_AVAILABLE)
    
    ;; Update counselor availability
    (map-set verified-counselors counselor-id (merge counselor {
      next-available: (+ session-time COUNSELOR_SESSION_DURATION),
      total-sessions: (+ (get total-sessions counselor) u1)
    }))
    
    ;; Update profile session count
    (map-set wellness-profiles profile-id (merge profile {
      total-sessions: (+ (get total-sessions profile) u1),
      last-active: block-height
    }))
    
    (ok true)
  )
)

;; Report crisis situation (automated or manual)
(define-public (report-crisis-situation (profile-id uint) (crisis-level uint) (intervention-type (string-ascii 32)))
  (let (
    (profile (unwrap! (map-get? wellness-profiles profile-id) ERR_PROFILE_NOT_FOUND))
    (intervention-id (+ (var-get crisis-intervention-counter) u1))
    (current-block block-height)
  )
    (asserts! (<= crisis-level u5) ERR_CRISIS_THRESHOLD_EXCEEDED)
    
    ;; Create crisis intervention record
    (map-set crisis-interventions intervention-id {
      profile-id: profile-id,
      crisis-level: crisis-level,
      intervention-type: intervention-type,
      responder-id: none,
      response-time: u0,
      intervention-timestamp: current-block,
      resolution-status: "pending",
      follow-up-required: true,
      safety-plan-updated: false,
      resource-provided: ""
    })
    
    ;; Update profile status to crisis
    (map-set wellness-profiles profile-id (merge profile {
      status: STATUS_CRISIS,
      crisis-risk-level: crisis-level,
      last-active: current-block
    }))
    
    ;; Update counter
    (var-set crisis-intervention-counter intervention-id)
    
    (ok intervention-id)
  )
)

;; Track medication adherence
(define-public (track-medication (profile-id uint) (medication-id uint) (adherence-rate uint) 
                                (effectiveness-score uint) (side-effects (list 5 (string-ascii 32))))
  (let (
    (profile (unwrap! (map-get? wellness-profiles profile-id) ERR_PROFILE_NOT_FOUND))
    (current-block block-height)
  )
    (asserts! (<= adherence-rate u100) ERR_MEDICATION_NOT_FOUND)
    (asserts! (<= effectiveness-score u10) ERR_MEDICATION_NOT_FOUND)
    
    ;; Update or create medication tracking entry
    (map-set medication-tracking { profile-id: profile-id, medication-id: medication-id } {
      medication-hash: 0x00000000000000000000000000000000000000000000000000000000000000, ;; Placeholder
      dosage-hash: 0x00000000000000000000000000000000000000000000000000000000000000, ;; Placeholder
      frequency: u2, ;; Default twice daily
      adherence-rate: adherence-rate,
      side-effects-reported: side-effects,
      effectiveness-score: effectiveness-score,
      started-date: current-block,
      last-taken: current-block,
      missed-doses: (if (< adherence-rate u80) u1 u0),
      notes-hash: none
    })
    
    ;; Update medication log counter
    (var-set total-medication-logs (+ (var-get total-medication-logs) u1))
    
    (ok true)
  )
)

;; Private Functions

;; Calculate crisis risk based on multiple factors
(define-private (calculate-crisis-risk (mood uint) (anxiety uint) (depression uint))
  (let (
    (weighted-score (+ (* mood u3) (* (- u100 anxiety) u2) (* (- u100 depression) u2)))
    (risk-score (/ weighted-score u7))
  )
    (if (< risk-score u30) u5  ;; High risk
        (if (< risk-score u50) u3  ;; Moderate risk
            u1))  ;; Low risk
  )
)

;; Trigger crisis intervention protocols
(define-private (trigger-crisis-intervention (profile-id uint) (trigger-score uint))
  (let (
    (intervention-id (+ (var-get crisis-intervention-counter) u1))
  )
    ;; Auto-create crisis intervention
    (map-set crisis-interventions intervention-id {
      profile-id: profile-id,
      crisis-level: u4, ;; Auto-detected crisis
      intervention-type: "auto-detection",
      responder-id: none,
      response-time: u0,
      intervention-timestamp: block-height,
      resolution-status: "pending",
      follow-up-required: true,
      safety-plan-updated: false,
      resource-provided: "crisis-resources"
    })
    
    (var-set crisis-intervention-counter intervention-id)
    (ok intervention-id)
  )
)

;; Find best peer support match
(define-private (find-best-peer-match (categories (list 5 (string-ascii 32))) (urgency uint))
  ;; Simplified matching algorithm - in production would use more sophisticated matching
  (+ urgency u100) ;; Return base match score
)

;; Calculate wellness progress score
(define-private (calculate-progress-score (baseline uint) (current uint) (duration uint))
  (if (> current baseline)
    (/ (* (- current baseline) u100) duration)
    u0
  )
)

;; Read-Only Functions

;; Get anonymous profile (privacy-preserving)
(define-read-only (get-anonymous-profile (profile-id uint))
  (match (map-get? wellness-profiles profile-id)
    profile (some {
      status: (get status profile),
      recovery-stage: (get recovery-stage profile),
      milestone-count: (get milestone-count profile),
      total-sessions: (get total-sessions profile)
    })
    none
  )
)

;; Get crisis resources
(define-read-only (get-crisis-resources)
  (ok {
    hotline: "988-suicide-prevention",
    text-line: "text-741741",
    emergency: "call-911",
    online-chat: "crisis-text-line"
  })
)

;; Get counselor availability (public info only)
(define-read-only (get-counselor-availability (counselor-id uint))
  (match (map-get? verified-counselors counselor-id)
    counselor (some {
      specializations: (get specializations counselor),
      session-rate: (get session-rate counselor),
      reputation-score: (get reputation-score counselor),
      crisis-certified: (get crisis-certified counselor)
    })
    none
  )
)

;; Get platform statistics (anonymous aggregate)
(define-read-only (get-anonymous-stats)
  (ok {
    total-profiles: (var-get profile-counter),
    total-counselors: (var-get counselor-counter),
    total-mood-entries: (var-get total-mood-entries),
    crisis-interventions: (var-get crisis-intervention-counter),
    medication-logs: (var-get total-medication-logs)
  })
)

;; Check peer match compatibility (privacy-preserving)
(define-read-only (get-peer-match-score (profile-id uint) (peer-id uint))
  (let (
    (profile (map-get? wellness-profiles profile-id))
    (peer (map-get? peer-supporters peer-id))
  )
    (if (and (is-some profile) (is-some peer))
      (ok u75) ;; Sample compatibility score
      (ok u0)
    )
  )
)

;; Get treatment progress (privacy-preserving summary)
(define-read-only (get-progress-summary (profile-id uint))
  (match (map-get? treatment-progress profile-id)
    progress (some {
      improvement-rate: (get improvement-rate progress),
      milestones-achieved: (len (get milestones-achieved progress)),
      treatment-duration: (get treatment-duration progress)
    })
    none
  )
)
