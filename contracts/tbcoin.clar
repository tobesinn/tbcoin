;; tbcoin.clar
;; A simple SIP-010-style fungible token implementation for tbcoin

(define-fungible-token tbcoin)

(define-constant ERR-NOT-AUTHORIZED (err u100))
(define-constant ERR-INSUFFICIENT-BALANCE (err u101))

(define-data-var total-supply uint u0)

;; Contract owner (deployer) - replace with your own principal if desired
(define-constant CONTRACT-OWNER 'ST1PQHQKV0RJXZFY1DGX8MNSNYVE3VGZJSRTPGZGM)

;; --- Metadata ---------------------------------------------------------------

(define-read-only (get-name)
  "tbcoin")

(define-read-only (get-symbol)
  "TBC")

(define-read-only (get-decimals)
  u6)

(define-read-only (get-total-supply)
  (var-get total-supply))

(define-read-only (get-balance-of (owner principal))
  (ft-get-balance tbcoin owner))

;; --- Internal helpers -------------------------------------------------------

(define-private (is-owner (sender principal))
  (is-eq sender CONTRACT-OWNER))

;; --- Public functions -------------------------------------------------------

(define-public (mint (recipient principal) (amount uint))
  (if (not (is-owner tx-sender))
      ERR-NOT-AUTHORIZED
      (match (ft-mint? tbcoin amount recipient)
        result
          (begin
            (var-set total-supply (+ (var-get total-supply) amount))
            (ok result))
        error
          (err error))))

(define-public (burn (amount uint))
  (let ((sender tx-sender)
        (bal (ft-get-balance tbcoin tx-sender)))
    (if (< bal amount)
        ERR-INSUFFICIENT-BALANCE
        (match (ft-burn? tbcoin amount sender)
          result
            (begin
              (var-set total-supply (- (var-get total-supply) amount))
              (ok result))
          error
            (err error)))))

(define-public (transfer (recipient principal) (amount uint))
  (let ((sender tx-sender))
    (if (< (ft-get-balance tbcoin sender) amount)
        ERR-INSUFFICIENT-BALANCE
        (ft-transfer? tbcoin amount sender recipient)))
  )
