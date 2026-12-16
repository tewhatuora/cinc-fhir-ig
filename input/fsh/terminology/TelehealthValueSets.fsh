// Value Sets for Claim system
ValueSet: NzAppointmentReasonCodes
Id: nz-onlinegp-appointment-reason-codes
Title: "NZ Appointment Reason Codes Code System"
Description: "Code system for NZ appointment reason codes"
* ^version = "1.5.2"
* ^status = #draft
* $sct#266934004 "Transport problem (finding)"
* $sct#74964007 "Other (qualifier value)"


* include codes from system nz-onlinegp-appointment-reason-codes-cs

ValueSet: NzClaimTypes
Id: nz-claim-types
Title: "NZ Claim Types"
Description: "Types of claims in New Zealand"
* ^status = #draft
* http://terminology.hl7.org/CodeSystem/claim-type#professional "Professional claim for practitioner services"
* http://terminology.hl7.org/CodeSystem/claim-type#pharmacy "Pharmacy claim for medication dispensing"
* http://terminology.hl7.org/CodeSystem/claim-type#oral "Should be used for HSAAP dental claims including CDA, low-income dental, etc."

ValueSet: NzClaimSubtypes
Id: nz-claim-subtypes
Title: "NZ Claim Subtypes"
Description: "Subtypes of claims in New Zealand"
* ^status = #draft
* include codes from system nz-claim-subtype-cs

ValueSet: ProviderQualificationCodes
Id: provider-qualification-codes
Title: "Provider Qualification Codes"
Description: "Qualification codes for providers"
* ^status = #draft
* include codes from system provider-qualification-cs

ValueSet: ClaimDecisionCodes
Id: claim-decision-codes
Title: "Claim Decision Codes"
Description: "Codes for claim decisions"
* ^status = #draft
* include codes from system claim-decision-cs

ValueSet: ClaimDecisionReasonCodes
Id: claim-decision-reason-codes
Title: "Claim Decision Reason Codes"
Description: "Codes for claim decision reasons"
* ^status = #draft
* include codes from system claim-decision-reason-cs

ValueSet: AdjudicationValueCodes
Id: adjudication-value-codes
Title: "Adjudication Value Codes"
Description: "Codes for adjudication values"
* ^status = #draft
* include codes from system adjudication-value-cs

ValueSet: AdjudicationReasonCodes
Id: adjudication-reason-codes
Title: "Adjudication Reason Codes"
Description: "Codes for adjudication reasons"
* ^status = #draft
* include codes from system adjudication-reason-cs

ValueSet: AustralasianTriageScale
Id: australasian-triage-scale
Title: "Australasian Triage Scale"
Description: "Australasian Triage Scale (ATS) categories used in New Zealand and Australia"
* ^status = #draft
* include codes from system australasian-triage-scale-cs

ValueSet: PaymentTypeCodes
Id: payment-type-codes
Title: "Payment Type Codes"
Description: "Codes for payment types"
* ^status = #draft
* include codes from system http://terminology.hl7.org/CodeSystem/ex-paymenttype

ValueSet: DiagnosisUseCodes
Id: diagnosis-use-codes
Title: "Diagnosis Use Codes"
Description: "Codes for diagnosis use (working vs final)"
* ^status = #draft
* include codes from system $diagnosis-role

ValueSet: SharedCareEncounterTypeValueSet
Id: shared-care-encounter-type-valueset
Title: "Shared Care Encounter Type Value Set"
Description: "Encounter types for Shared Care including specific codes and other SNOMED CT codes"
* ^version = "0.1.1"
* ^status = #draft
* ^experimental = false

// Include specific preferred codes
* $sct#1269515004 "Face to face consultation with patient"
* $sct#386472008 "Telephone consultation"
* $sct#719410009 "Video consultation"
* $sct#1258986006 "Face to face encounter"

// Include all SNOMED CT encounter type codes
// * include codes from system $sct where concept is-a #308335008 "Patient encounter procedure"


ValueSet: OnlineGpConsultationServiceType
Id: onlinegp-consultation-service-type
Title: "Online GP Consultation Service Type"
Description: "Allowed consultation types for Online GP encounters."
* ^status = #draft
* include codes from system OnlineGpConsultationServiceTypeCodes


ValueSet: OnlineGpReferralSource
Id: onlinegp-referral-source
Title: "Online GP Referral Source"
Description: "Allowed referral sources for Online GP encounters."
* ^version = "1.6.1"
* ^status = #draft
* $sct#185369008 "Referred by pharmacist"
* $sct#659821000210106 "Referred by urgent care clinic"
* $sct#301661000210103 "Referred by emergency department"
* $sct#669431000210103 "Referred by integrated health services hub"
* $sct#669421000210100 "Referred by rural hospital service"


ValueSet: SharedCareClaimPurchaseUnitCode
Id: shared-care-claim-purchase-unit-code
Title: "Shared Care Claim Purchase Unit Code Value Set"
Description: "Purchase unit codes allowable for Shared Care claims (e.g., Online GP services). Submitted using the system \"https://standards.digital.health.nz/ns/purchase-unit\"."
* ^status = #active
* ^experimental = false
* ^jurisdiction = urn:iso:std:iso:3166#NZ

* include codes from system SharedCareClaimPurchaseUnitCodeCS
