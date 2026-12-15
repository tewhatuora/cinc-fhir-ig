Profile: UrgentCareEncounter
Parent: Encounter
Id: UrgentCareEncounter
Title: "Urgent Care Encounter"
Description: """A FHIR resource profile for operational reporting of Urgent Care encounters."""

* ^version = "1.3.1"
* ^purpose = "A FHIR resource profile for operational reporting of Urgent Care encounters."
* ^status = #active
* ^jurisdiction = urn:iso:std:iso:3166#NZ

* insert PCTapDerivedMetaDataRules

* meta 1..1

* contained 0..0

* identifier 1..*
* identifier ^short = "External (provider) and Health NZ business identifiers"
* identifier.system 1..1
* identifier.value 1..1
* identifier.period.start obeys full-datetime-with-timezone
* identifier.period.end obeys full-datetime-with-timezone

* status 1..1

* statusHistory 0..*

* class 1..1

* classHistory 0..*

* type 1..1
* type from UrgentCareEncounterTypeValueSet (extensible)

* serviceType 0..1

// Same as ProfilePatient(subject), except identifier is 0..1 (see invariant below)
* subject 1..1
* subject only Reference(NzPatient or Patient)
* subject.type = "Patient"
* subject.type 1..1
* subject.identifier 0..1
* subject.identifier.system 1..1
* subject.identifier.system = "https://standards.digital.health.nz/ns/nhi-id" (exactly)
* subject.identifier.value ^short = "Must be an absolute URL reference to the patient on the NHI system. See constraints for details."
* subject.identifier.value 1..1
* subject.identifier.value obeys nhi-value-format
* subject.display 0..0
* subject.extension contains http://hl7.org/fhir/StructureDefinition/data-absent-reason named dataAbsentReason 0..1
* subject obeys urgent-care-subject-identifier-or-data-absent-reason

* partOf 0..1
* partOf only Reference(Encounter)
* partOf ^short = "A preceding Encounter (e.g. discharged from ED then admitted as an inpatient)"

* serviceProvider 1..1
* serviceProvider only Reference(Organization)
* insert LocalIdentifierDocs(serviceProvider)

* participant 0..*
* participant ^short = "Practitioners involved in the encounter"
* participant.individual 1..1
* participant.individual only Reference(NzPractitioner)
* insert LocalIdentifierDocs(participant.individual)
* participant.period 0..1

* reasonCode 0..0
* reasonReference 0..0

* period 1..1
* period.start 1..1
* period.start obeys full-datetime-with-timezone
* period.end obeys full-datetime-with-timezone

* priority 0..1 
* priority from australasian-triage-scale (preferred)
* priority ^short = "Indicates the urgency of the encounter using the Australasian Triage Scale"

* length 0..1
* length ^short = "Quantity of time the encounter lasted (less time absent)"

* diagnosis 0..0

* hospitalization 0..1
* hospitalization ^short = "Admission & discharge details (if applicable)"
* hospitalization.reAdmission 0..0
* hospitalization.dietPreference 0..0
* hospitalization.specialCourtesy 0..0
* hospitalization.specialArrangement 0..0

* location 0..*
* location ^short = "(Sub)Locations where the patient has been during the encounter"
* location.location only Reference(Location)
* location.status 0..1
* location.period 0..1

* account 0..0

* extension contains
    SharedCareCscHolder named cscHolder 0..1 and
    SharedCareHuhcHolder named huhcHolder 0..1 and
    SharedCareAccidentRelated named accident 0..1 and
    SharedCareRegistrationCode named regCode 0..1 and
    encounter-modeOfArrival named modeOfArrival 0..1 and
    SharedCareDiagnosisCode named diagnosis 0..* and
    UrgentCareEncounterReason named encounterReason 0..* and
    UrgentCarePointOfCareTests named pointOfCareTests 0..* and
    UrgentCarePocusPerformed named pocusPerformed 0..1 and
    UrgentCareRadiologyPerformed named radiologyPerformed 0..1 and
    SharedCarePatientPaid named patientPaid 0..1 and
    UrgentCarePrimeCallout named primeCallout 0..1 and
    UrgentCarePrimeIncidentNumber named masterIncidentNumber 0..1

* extension[regCode].valueString from SharedCareRegistrationCodeVS (required)
* extension[modeOfArrival].valueCoding from UrgentCareModeOfArrivalVS (required)

Invariant: urgent-care-subject-identifier-or-data-absent-reason
Description: "Either subject.identifier (NHI) must be present, or the subject must carry a data-absent-reason extension. An NHI may not yet exist where the patient has not been positively identified (e.g. no-show, abandoned or failed encounters)."
Severity: #error
Expression: "identifier.exists() xor extension.where(url = 'http://hl7.org/fhir/StructureDefinition/data-absent-reason').exists()"
