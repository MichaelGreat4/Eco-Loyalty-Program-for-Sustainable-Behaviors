(define-constant contract-owner tx-sender)
(define-constant err-owner-only (err u100))
(define-constant err-not-found (err u101))
(define-constant err-already-exists (err u102))
(define-constant err-insufficient-balance (err u103))
(define-constant err-invalid-amount (err u104))
(define-constant err-unauthorized (err u105))
(define-constant err-invalid-proof (err u106))
(define-constant err-invalid-referral (err u107))
(define-constant referral-bonus u50)

(define-fungible-token eco-tokens)

(define-data-var total-users uint u0)
(define-data-var next-action-id uint u1)
(define-data-var next-challenge-id uint u1)
(define-data-var global-carbon-saved uint u0)
(define-data-var next-milestone-id uint u1)

(define-map users
  principal
  {
    username: (string-ascii 50),
    level: uint,
    total-tokens: uint,
    actions-completed: uint,
    joined-at: uint,
    is-active: bool,
    carbon-saved: uint,
    first-action-done: bool
  }
)

(define-map user-levels
  uint
  {
    name: (string-ascii 20),
    min-tokens: uint,
    max-tokens: uint
  }
)

(define-map green-actions
  uint
  {
    user: principal,
    action-type: (string-ascii 30),
    proof-hash: (string-ascii 64),
    metadata: (string-ascii 200),
    reward-amount: uint,
    timestamp: uint,
    verified: bool
  }
)

(define-map business-partners
  principal
  {
    name: (string-ascii 50),
    redemption-rate: uint,
    is-active: bool,
    total-redeemed: uint
  }
)

(define-map community-challenges
  uint
  {
    title: (string-ascii 100),
    description: (string-ascii 300),
    reward-pool: uint,
    start-time: uint,
    end-time: uint,
    participants: uint,
    is-active: bool
  }
)

(define-map challenge-participants
  {challenge-id: uint, user: principal}
  {
    actions-completed: uint,
    tokens-earned: uint,
    joined-at: uint
  }
)

(define-map action-rewards
  (string-ascii 30)
  uint
)

(define-map carbon-impact
  (string-ascii 30)
  uint
)

(define-map carbon-milestones
  uint
  {
    user: principal,
    milestone-type: (string-ascii 30),
    carbon-amount: uint,
    achieved-at: uint
  }
)

(define-map user-codes
  principal
  (string-ascii 50)
)

(define-map referral-codes
  (string-ascii 50)
  principal
)

(define-map user-referrals
  principal
  {
    referrer: principal,
    referrals-count: uint
  }
)

(define-map staking-info
   principal
   {
     staked-amount: uint,
     staked-at: uint,
     last-claimed: uint
   }
 )

(define-map action-proposals
   uint
   {
     proposer: principal,
     action-type: (string-ascii 30),
     reward-amount: uint,
     carbon-impact: uint,
     description: (string-ascii 200),
     votes-for: uint,
     votes-against: uint,
     is-active: bool,
     created-at: uint
   }
 )

(define-map proposal-votes
   {proposal-id: uint, voter: principal}
   bool
 )

(define-data-var next-proposal-id uint u1)
(define-constant proposal-threshold u10)
(define-data-var donation-pool uint u0)
(define-map user-donations principal uint)

(define-private (get-level-for-tokens (tokens uint))
  (if (<= tokens u100)
    u1
    (if (<= tokens u500)
      u2
      (if (<= tokens u1000)
        u3
        (if (<= tokens u2500)
          u4
          u5
        )
      )
    )
  )
)

(define-private (calculate-reward (action-type (string-ascii 30)))
  (default-to u10
    (map-get? action-rewards action-type)
  )
)

(define-private (calculate-carbon-savings (action-type (string-ascii 30)))
  (default-to u0
    (map-get? carbon-impact action-type)
  )
)

(define-private (check-carbon-milestones (user principal) (new-carbon-total uint))
  (let
    (
      (milestone-id (var-get next-milestone-id))
    )
    (if (and (>= new-carbon-total u100) (< (- new-carbon-total (calculate-carbon-savings "biking")) u100))
      (begin
        (map-set carbon-milestones milestone-id
          {
            user: user,
            milestone-type: "carbon-hero",
            carbon-amount: u100,
            achieved-at: stacks-block-height
          }
        )
        (var-set next-milestone-id (+ milestone-id u1))
        true
      )
      (if (and (>= new-carbon-total u500) (< (- new-carbon-total (calculate-carbon-savings "biking")) u500))
        (begin
          (map-set carbon-milestones milestone-id
            {
              user: user,
              milestone-type: "eco-warrior",
              carbon-amount: u500,
              achieved-at: stacks-block-height
            }
          )
          (var-set next-milestone-id (+ milestone-id u1))
          true
        )
        (if (and (>= new-carbon-total u1000) (< (- new-carbon-total (calculate-carbon-savings "biking")) u1000))
          (begin
            (map-set carbon-milestones milestone-id
              {
                user: user,
                milestone-type: "planet-guardian",
                carbon-amount: u1000,
                achieved-at: stacks-block-height
              }
            )
            (var-set next-milestone-id (+ milestone-id u1))
            true
          )
          false
        )
      )
    )
  )
)

(define-private (find-referrer-by-code (code (string-ascii 50)))
  (map-get? referral-codes code)
)

(define-public (initialize-contract)
  (begin
    (asserts! (is-eq tx-sender contract-owner) err-owner-only)
    (map-set user-levels u1 {name: "Green Beginner", min-tokens: u0, max-tokens: u100})
    (map-set user-levels u2 {name: "Eco Enthusiast", min-tokens: u101, max-tokens: u500})
    (map-set user-levels u3 {name: "Green Guardian", min-tokens: u501, max-tokens: u1000})
    (map-set user-levels u4 {name: "Eco Champion", min-tokens: u1001, max-tokens: u2500})
    (map-set user-levels u5 {name: "Eco Master", min-tokens: u2501, max-tokens: u999999})
    (map-set action-rewards "biking" u25)
    (map-set action-rewards "tree-planting" u50)
    (map-set action-rewards "recycling" u15)
    (map-set action-rewards "refillable-container" u20)
    (map-set action-rewards "solar-energy" u40)
    (map-set action-rewards "water-conservation" u30)
    (map-set action-rewards "composting" u35)
    (map-set carbon-impact "biking" u12)
    (map-set carbon-impact "tree-planting" u22)
    (map-set carbon-impact "recycling" u7)
    (map-set carbon-impact "refillable-container" u3)
    (map-set carbon-impact "solar-energy" u18)
    (map-set carbon-impact "water-conservation" u9)
    (map-set carbon-impact "composting" u14)
    (ok true)
  )
)

(define-public (generate-referral-code)
  (let
    (
      (existing-code (map-get? user-codes tx-sender))
    )
    (asserts! (is-none existing-code) err-already-exists)
    (let
      (
        (code (concat "REF" (int-to-ascii stacks-block-height)))
      )
      (map-set user-codes tx-sender code)
      (map-set referral-codes code tx-sender)
      (ok code)
    )
  )
)

(define-public (register-user (username (string-ascii 50)) (referral-code (optional (string-ascii 50))))
  (let
    (
      (existing-user (map-get? users tx-sender))
    )
    (asserts! (is-none existing-user) err-already-exists)
    (map-set users tx-sender
      {
        username: username,
        level: u1,
        total-tokens: u0,
        actions-completed: u0,
        joined-at: stacks-block-height,
        is-active: true,
        carbon-saved: u0,
        first-action-done: false
      }
    )
    (if (is-some referral-code)
      (let ((referrer (unwrap! (find-referrer-by-code (unwrap-panic referral-code)) err-invalid-referral)))
        (map-set user-referrals tx-sender {referrer: referrer, referrals-count: u0})
        (let ((referrer-data (default-to {referrer: referrer, referrals-count: u0} (map-get? user-referrals referrer))))
          (map-set user-referrals referrer (merge referrer-data {referrals-count: (+ (get referrals-count referrer-data) u1)}))
        )
      )
      true
    )
    (var-set total-users (+ (var-get total-users) u1))
    (ok true)
  )
)

(define-public (submit-green-action 
  (action-type (string-ascii 30)) 
  (proof-hash (string-ascii 64)) 
  (metadata (string-ascii 200))
)
  (let
    (
      (user-data (unwrap! (map-get? users tx-sender) err-not-found))
      (reward-amount (calculate-reward action-type))
      (action-id (var-get next-action-id))
    )
    (asserts! (get is-active user-data) err-unauthorized)
    (asserts! (> (len proof-hash) u0) err-invalid-proof)
    
    (map-set green-actions action-id
      {
        user: tx-sender,
        action-type: action-type,
        proof-hash: proof-hash,
        metadata: metadata,
        reward-amount: reward-amount,
        timestamp: stacks-block-height,
        verified: false
      }
    )
    
    (var-set next-action-id (+ action-id u1))
    (try! (ft-mint? eco-tokens reward-amount tx-sender))
    
    (let
      (
        (new-total-tokens (+ (get total-tokens user-data) reward-amount))
        (new-level (get-level-for-tokens new-total-tokens))
        (carbon-savings (calculate-carbon-savings action-type))
        (new-carbon-total (+ (get carbon-saved user-data) carbon-savings))
      )
      (map-set users tx-sender
        (merge user-data
          {
            total-tokens: new-total-tokens,
            actions-completed: (+ (get actions-completed user-data) u1),
            level: new-level,
            carbon-saved: new-carbon-total,
            first-action-done: true
          }
        )
      )
      (var-set global-carbon-saved (+ (var-get global-carbon-saved) carbon-savings))
      (check-carbon-milestones tx-sender new-carbon-total)
      (if (and (not (get first-action-done user-data)) (is-some (map-get? user-referrals tx-sender)))
        (let ((referrer (get referrer (unwrap-panic (map-get? user-referrals tx-sender)))))
          (try! (ft-mint? eco-tokens referral-bonus referrer))
          (let ((referrer-user-data (unwrap-panic (map-get? users referrer))))
            (map-set users referrer (merge referrer-user-data {total-tokens: (+ (get total-tokens referrer-user-data) referral-bonus)}))
          )
        )
        true
      )
    )
    
    (ok action-id)
  )
)

(define-public (verify-action (action-id uint))
  (let
    (
      (action-data (unwrap! (map-get? green-actions action-id) err-not-found))
    )
    (asserts! (is-eq tx-sender contract-owner) err-owner-only)
    (map-set green-actions action-id
      (merge action-data {verified: true})
    )
    (ok true)
  )
)

(define-public (register-business-partner 
  (partner principal) 
  (name (string-ascii 50)) 
  (redemption-rate uint))
  (begin
    (asserts! (is-eq tx-sender contract-owner) err-owner-only)
    (map-set business-partners partner
      {
        name: name,
        redemption-rate: redemption-rate,
        is-active: true,
        total-redeemed: u0
      }
    )
    (ok true)
  )
)

(define-public (redeem-tokens (amount uint) (partner principal))
  (let
    (
      (user-data (unwrap! (map-get? users tx-sender) err-not-found))
      (partner-data (unwrap! (map-get? business-partners partner) err-not-found))
      (user-balance (ft-get-balance eco-tokens tx-sender))
    )
    (asserts! (get is-active user-data) err-unauthorized)
    (asserts! (get is-active partner-data) err-unauthorized)
    (asserts! (>= user-balance amount) err-insufficient-balance)
    (asserts! (> amount u0) err-invalid-amount)
    
    (try! (ft-burn? eco-tokens amount tx-sender))
    
    (map-set business-partners partner
      (merge partner-data
        {total-redeemed: (+ (get total-redeemed partner-data) amount)}
      )
    )
    
    (ok true)
  )
)

(define-public (transfer-tokens (amount uint) (recipient principal))
  (let
    (
      (sender-data (unwrap! (map-get? users tx-sender) err-not-found))
      (recipient-data (unwrap! (map-get? users recipient) err-not-found))
      (sender-balance (ft-get-balance eco-tokens tx-sender))
    )
    (asserts! (get is-active sender-data) err-unauthorized)
    (asserts! (get is-active recipient-data) err-unauthorized)
    (asserts! (>= sender-balance amount) err-insufficient-balance)
    (asserts! (> amount u0) err-invalid-amount)
    (try! (ft-transfer? eco-tokens amount tx-sender recipient))
    (ok true)
  )
)

(define-public (create-community-challenge
  (title (string-ascii 100)) 
  (description (string-ascii 300)) 
  (reward-pool uint) 
  (duration uint))
  (let
    (
      (challenge-id (var-get next-challenge-id))
      (start-time stacks-block-height)
      (end-time (+ stacks-block-height duration))
    )
    (asserts! (is-eq tx-sender contract-owner) err-owner-only)
    (asserts! (> reward-pool u0) err-invalid-amount)
    
    (map-set community-challenges challenge-id
      {
        title: title,
        description: description,
        reward-pool: reward-pool,
        start-time: start-time,
        end-time: end-time,
        participants: u0,
        is-active: true
      }
    )
    
    (var-set next-challenge-id (+ challenge-id u1))
    (ok challenge-id)
  )
)

(define-public (join-challenge (challenge-id uint))
  (let
    (
      (user-data (unwrap! (map-get? users tx-sender) err-not-found))
      (challenge-data (unwrap! (map-get? community-challenges challenge-id) err-not-found))
      (participant-key {challenge-id: challenge-id, user: tx-sender})
    )
    (asserts! (get is-active user-data) err-unauthorized)
    (asserts! (get is-active challenge-data) err-unauthorized)
    (asserts! (<= stacks-block-height (get end-time challenge-data)) err-unauthorized)
    (asserts! (is-none (map-get? challenge-participants participant-key)) err-already-exists)

    (map-set challenge-participants participant-key
      {
        actions-completed: u0,
        tokens-earned: u0,
        joined-at: stacks-block-height
      }
    )

    (map-set community-challenges challenge-id
      (merge challenge-data
        {participants: (+ (get participants challenge-data) u1)}
      )
    )

    (ok true)
  )
)

(define-public (stake-tokens (amount uint))
  (let
    (
      (user-data (unwrap! (map-get? users tx-sender) err-not-found))
      (user-balance (ft-get-balance eco-tokens tx-sender))
      (existing-stake (default-to {staked-amount: u0, staked-at: u0, last-claimed: u0} (map-get? staking-info tx-sender)))
    )
    (asserts! (get is-active user-data) err-unauthorized)
    (asserts! (>= user-balance amount) err-insufficient-balance)
    (asserts! (> amount u0) err-invalid-amount)
    (try! (ft-transfer? eco-tokens amount tx-sender (as-contract tx-sender)))
    (map-set staking-info tx-sender
      {
        staked-amount: (+ (get staked-amount existing-stake) amount),
        staked-at: (if (is-eq (get staked-amount existing-stake) u0) stacks-block-height (get staked-at existing-stake)),
        last-claimed: (get last-claimed existing-stake)
      }
    )
    (ok true)
  )
)

(define-public (unstake-tokens (amount uint))
  (let
    (
      (user-data (unwrap! (map-get? users tx-sender) err-not-found))
      (staking-data (unwrap! (map-get? staking-info tx-sender) err-not-found))
      (staked-amount (get staked-amount staking-data))
    )
    (asserts! (get is-active user-data) err-unauthorized)
    (asserts! (>= staked-amount amount) err-insufficient-balance)
    (asserts! (> amount u0) err-invalid-amount)
    (try! (as-contract (ft-transfer? eco-tokens amount tx-sender tx-sender)))
    (map-set staking-info tx-sender
      (merge staking-data {staked-amount: (- staked-amount amount)})
    )
    (ok true)
  )
)

(define-public (claim-staking-rewards)
  (let
    (
      (user-data (unwrap! (map-get? users tx-sender) err-not-found))
      (staking-data (unwrap! (map-get? staking-info tx-sender) err-not-found))
      (staked-amount (get staked-amount staking-data))
      (staked-at (get staked-at staking-data))
      (last-claimed (get last-claimed staking-data))
      (current-time stacks-block-height)
      (time-staked (- current-time staked-at))
      (time-since-last-claim (- current-time last-claimed))
      (reward-rate u1)
      (rewards (/ (* staked-amount time-since-last-claim reward-rate) u10000))
    )
    (asserts! (get is-active user-data) err-unauthorized)
    (asserts! (> staked-amount u0) err-insufficient-balance)
    (asserts! (> time-since-last-claim u0) err-invalid-amount)
    (try! (ft-mint? eco-tokens rewards tx-sender))
    (map-set staking-info tx-sender
      (merge staking-data {last-claimed: current-time})
    )
    (ok rewards)
  )
)

(define-read-only (get-user-profile (user principal))
  (map-get? users user)
)

(define-read-only (get-user-level (level uint))
  (map-get? user-levels level)
)

(define-read-only (get-action-details (action-id uint))
  (map-get? green-actions action-id)
)

(define-read-only (get-user-token-balance (user principal))
  (ft-get-balance eco-tokens user)
)

(define-read-only (get-total-supply)
  (ft-get-supply eco-tokens)
)

(define-read-only (get-business-partner (partner principal))
  (map-get? business-partners partner)
)

(define-read-only (get-challenge-details (challenge-id uint))
  (map-get? community-challenges challenge-id)
)

(define-read-only (get-user-challenge-progress (challenge-id uint) (user principal))
  (map-get? challenge-participants {challenge-id: challenge-id, user: user})
)

(define-read-only (get-total-users)
  (var-get total-users)
)

(define-read-only (get-action-reward (action-type (string-ascii 30)))
  (map-get? action-rewards action-type)
)

(define-read-only (get-carbon-impact (action-type (string-ascii 30)))
  (map-get? carbon-impact action-type)
)

(define-read-only (get-user-carbon-savings (user principal))
  (match (map-get? users user)
    user-data (some (get carbon-saved user-data))
    none
  )
)

(define-read-only (get-global-carbon-saved)
  (var-get global-carbon-saved)
)

(define-read-only (get-carbon-milestone (milestone-id uint))
  (map-get? carbon-milestones milestone-id)
)

(define-read-only (get-top-carbon-savers (limit uint))
  (ok (var-get global-carbon-saved))
)

(define-read-only (get-staking-info (user principal))
   (map-get? staking-info user)
 )

(define-public (propose-new-action
   (action-type (string-ascii 30))
   (reward-amount uint)
   (carbon-saving uint)
   (description (string-ascii 200))
 )
   (let
     (
       (user-data (unwrap! (map-get? users tx-sender) err-not-found))
       (proposal-id (var-get next-proposal-id))
     )
     (asserts! (get is-active user-data) err-unauthorized)
     (asserts! (> (len action-type) u0) err-invalid-amount)
     (asserts! (> reward-amount u0) err-invalid-amount)
     (asserts! (> carbon-saving u0) err-invalid-amount)
     (map-set action-proposals proposal-id
       {
         proposer: tx-sender,
         action-type: action-type,
         reward-amount: reward-amount,
         carbon-impact: carbon-saving,
         description: description,
         votes-for: u0,
         votes-against: u0,
         is-active: true,
         created-at: stacks-block-height
       }
     )
     (var-set next-proposal-id (+ proposal-id u1))
     (ok proposal-id)
   )
 )

(define-public (vote-on-proposal (proposal-id uint) (vote bool))
   (let
     (
       (user-data (unwrap! (map-get? users tx-sender) err-not-found))
       (proposal-data (unwrap! (map-get? action-proposals proposal-id) err-not-found))
       (vote-key {proposal-id: proposal-id, voter: tx-sender})
     )
     (asserts! (get is-active user-data) err-unauthorized)
     (asserts! (get is-active proposal-data) err-unauthorized)
     (asserts! (is-none (map-get? proposal-votes vote-key)) err-already-exists)
     (map-set proposal-votes vote-key vote)
     (if vote
       (map-set action-proposals proposal-id
         (merge proposal-data {votes-for: (+ (get votes-for proposal-data) u1)})
       )
       (map-set action-proposals proposal-id
         (merge proposal-data {votes-against: (+ (get votes-against proposal-data) u1)})
       )
     )
     (ok true)
   )
 )

(define-public (finalize-proposal (proposal-id uint))
   (let
     (
       (proposal-data (unwrap! (map-get? action-proposals proposal-id) err-not-found))
       (votes-for (get votes-for proposal-data))
       (votes-against (get votes-against proposal-data))
     )
     (asserts! (is-eq tx-sender contract-owner) err-owner-only)
     (asserts! (get is-active proposal-data) err-unauthorized)
     (asserts! (>= (+ votes-for votes-against) proposal-threshold) err-invalid-amount)
     (if (> votes-for votes-against)
       (begin
         (map-set action-rewards (get action-type proposal-data) (get reward-amount proposal-data))
         (map-set carbon-impact (get action-type proposal-data) (get carbon-impact proposal-data))
         (map-set action-proposals proposal-id (merge proposal-data {is-active: false}))
         (ok true)
       )
       (begin
         (map-set action-proposals proposal-id (merge proposal-data {is-active: false}))
         (ok false)
       )
     )
   )
 )
(define-public (donate-tokens (amount uint))
 (let
   (
     (user-balance (ft-get-balance eco-tokens tx-sender))
   )
   (asserts! (>= user-balance amount) err-insufficient-balance)
   (asserts! (> amount u0) err-invalid-amount)
   (try! (ft-transfer? eco-tokens amount tx-sender (as-contract tx-sender)))
   (var-set donation-pool (+ (var-get donation-pool) amount))
   (map-set user-donations tx-sender (+ (default-to u0 (map-get? user-donations tx-sender)) amount))
   (ok true)
 )
)
(define-public (withdraw-donation (amount uint) (recipient principal))
 (begin
   (asserts! (is-eq tx-sender contract-owner) err-owner-only)
   (asserts! (>= (var-get donation-pool) amount) err-insufficient-balance)
   (try! (as-contract (ft-transfer? eco-tokens amount tx-sender recipient)))
   (var-set donation-pool (- (var-get donation-pool) amount))
   (ok true)
 )
)

(define-read-only (get-proposal-details (proposal-id uint))
   (map-get? action-proposals proposal-id)
 )

(define-read-only (get-user-vote (proposal-id uint) (user principal))
   (map-get? proposal-votes {proposal-id: proposal-id, voter: user})
 )
