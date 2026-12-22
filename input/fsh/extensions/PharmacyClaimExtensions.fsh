Extension: ItemRequest
Id: item-request
Title: "Item Request"
Description: "Reference from a pharmacy claim item to the MedicationDispense that supports the claim item."
* ^status = #draft
* ^context[0].type = #element
* ^context[0].expression = "Claim.item"
* value[x] only Reference(MedicationDispense)
* valueReference 1..1

//Claim Extensions
Extension: ExtendedSupplyFlag
Id: extended-supply-flag
Title: "Extended Supply Flag"
Description: "Indicates whether the pharmacy claim item relates to extended supply."
* ^status = #draft
* value[x] only boolean

Extension: TransactionCategory
Id: transaction-category
Title: "Transaction Category"
Description: "The pharmacy claim transaction category."
* ^status = #draft
* value[x] only CodeableConcept
* valueCodeableConcept 1..1
* valueCodeableConcept from NzPharmacyTransactionCategory (required)

Extension: PatientCohort
Id: patient-cohort
Title: "Patient Cohort"
Description: "Indicates the cohort for which the patient belongs, such as CRC, ARRC, LTC, CDOS, PRISON, etc."
Context: Claim
* value[x] only CodeableConcept
* valueCodeableConcept 1..1
* valueCodeableConcept from pharmacy-claim-patient-cohort-valueset (required)

Extension: ClaimantNumber
Id: claimant-number
Title: "Claimant Number"
Description: "The claimant number for the patient."
Context: Claim
* value[x] only string
* valueString 1..1

Extension: OriginatingClaimantNumber
Id: originating-claimant-number
Title: "Originating Claimant Number"
Description: "The claimant number for the the previous owner."
Context: Claim
* value[x] only string
* valueString 1..1

Extension: PatientFlag
Id: patient-flag
Title: "Patient Flag"
Description: "Indicates a flag relevant to the patient for the pharmacy claim."
Context: Claim.item
* value[x] only boolean
* valueBoolean 1..1

Extension: PrescriberFlag
Id: prescriber-flag
Title: "Prescriber Flag"
Description: "Indicates a flag relevant to the prescriber for the pharmacy claim."
Context: Claim.item
* value[x] only boolean
* valueBoolean 1..1


Extension: PrescriptionFlag
Id: prescription-flag
Title: "Prescription Flag"
Description: "Indicates a flag relevant to the prescription for the pharmacy claim."
Context: Claim.item
* value[x] only boolean
* valueBoolean 1..1

Extension: DoseFlag
Id: dose-flag
Title: "Dose Flag"
Description: "Indicates a flag relevant to the dose for the pharmacy claim."
Context: Claim.item
* value[x] only boolean
* valueBoolean 1..1

Extension: GroupId
Id: group-id
Title: "Group ID"
Description: "A group identifier relevant to the pharmacy claim."
Context: Claim.item
* value[x] only string
* valueString 1..1

Extension: BalanceOwing
Id: hsaap-balance-owing
Title: "Balance Owing"
Description: "Indicates the balance owing for the pharmacy claim item detail."
Context: Claim.item.detail
* value[x] only string
* valueString 1..1

Extension: WastageQuantity
Id: wastageQuantity
Title: "Wastage Quantity"
Description: "Indicates the wastage quantity for the pharmacy claim item detail."
Context: Claim.item.detail
* value[x] only Quantity
* valueQuantity 1..1

Extension: CbsSubsidy
Id: cbsSubsidy
Title: "CBS Subsidy"
Description: "Indicates the CBS subsidy for the pharmacy claim item detail."
Context: Claim.item.detail
* value[x] only Money
* valueMoney 1..1

Extension: CbsPackSize
Id: cbsPackSize
Title: "CBS Pack Size"
Description: "Indicates the CBS pack size for the pharmacy claim item detail."
Context: Claim.item.detail
* value[x] only Quantity
* valueQuantity 1..1

//ClaimResponse Extensions

// Extension: TraceNumberExtension
// Id: trace-number
// Title: "Trace Number Extension"
// Description: "Extension for tracking numbers in pharmacy claim responses"
// * ^url = "https://standards.digital.health.nz/fhir/StructureDefinition/trace-number"
// * ^context.type = #element
// * ^context.expression = "ClaimResponse"
// * value[x] only Identifier
// * valueIdentifier ^short = "Trace number identifier"


// Extension: ProductOrServiceExtension
// Id: product-or-service
// Title: "Product Or Service Extension"
// Description: "Extension for product or service codes in pharmacy claim response items"
// * ^context.type = #element
// * ^context.expression = "ClaimResponse.item"
// * value[x] only CodeableConcept
// * valueCodeableConcept ^short = "Product or service code"
// * valueCodeableConcept from PurchaseUnitValueSet (required)

// MedicationRequest Extensions

Extension: NzepsEndorsement
Id: nzeps-endorsement
Title: "NZePS Endorsement"
Description: "Endorsement details for NZ Electronic Prescription Service."
Context: MedicationRequest
* extension contains
    endorsementType 0..1 and
    endorsementValue 0..1
* extension[endorsementType].value[x] only CodeableConcept
* extension[endorsementValue].value[x] only string

// Example extension structure for nzeps-funding-category
Extension: NzepsFundingCategory
Id: nzeps-funding-category
Title: "NZePS Funding Category"
Description: "Funding category for NZ Electronic Prescription Service."
Context: MedicationRequest
* value[x] only string
* valueString 0..1

//medicationDispense Extensions
Extension: NzepsScriptNoLocal
Id: nzeps-scriptno-local
Title: "NZePS Script Number Local"
Description: "Local script number for NZ Electronic Prescription Service, used as a unique transaction number."
Context: MedicationDispense
* value[x] only string
* valueString 1..1

// PharmacyClaim Item Classification
Extension: ClassificationExtension
Id: classification
Title: "Classification Extension"
Description: "Classification for pharmacy claim items"
Context: Claim.item
* value[x] only CodeableConcept

// PharmacyClaim Item PSC Flag
Extension: PscFlagExtension
Id: psc-flag
Title: "PSC Flag Extension"
Description: "PSC flag for pharmacy claim items"
Context: Claim.item
* value[x] only boolean
* valueBoolean 1..1

Extension: PharmacyItemReviewOutcome
Id: pharmacy-item-review-outcome
Title: "Pharmacy Claim Item Review Outcome"
Description: "Adjudication result for pharmacy claim items"
Context: ClaimResponse.item
* extension contains
    decision 0..1 and
    reason 0..*
* extension[decision].value[x] only CodeableConcept
* extension[decision].valueCodeableConcept from ClaimDecisionCodes
* extension[reason].value[x] only CodeableConcept
* extension[reason].valueCodeableConcept from ClaimDecisionReasonCodes (preferred)

Extension: PharmacyItemDetailReviewOutcome
Id: pharmacy-item-detail-review-outcome
Title: "Pharmacy Claim Item Detail Review Outcome"
Context: ClaimResponse.item.detail
* ^version = "1.5.2"
* extension contains
    decision 1..1 and
    reason 0..*
* extension[decision].value[x] only CodeableConcept
* extension[decision].valueCodeableConcept 1..1
* extension[decision].valueCodeableConcept from ClaimDecisionCodes
* extension[reason].value[x] only CodeableConcept
* extension[reason].valueCodeableConcept 0..1
* extension[reason].valueCodeableConcept from ClaimDecisionReasonCodes (preferred)

Extension: PharmacyItemDetailProductOrService
Id: pharmacy-item-detail-product-or-service
Title: "Pharmacy Claim Item Detail Product Or Service"
Description: "Pharmaceutical code(s) for the dispensed component at item.detail level"
Context: ClaimResponse.item.detail
* value[x] only CodeableConcept
* valueCodeableConcept 1..1