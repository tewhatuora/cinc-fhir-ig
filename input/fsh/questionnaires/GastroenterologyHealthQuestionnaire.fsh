Alias: $usage-context-type = http://terminology.hl7.org/CodeSystem/usage-context-type
Alias: $questionnaire-item-control = http://hl7.org/fhir/questionnaire-item-control

Instance: GastroenterologyHealthQuestionnaire
InstanceOf: Questionnaire
Usage: #definition
* url = "https://build.fhir.org/ig/tewhatuora/cinc-fhir-ig/Questionnaire/GastroenterologyHealthQuestionnaire"
* identifier.use = #official
* identifier.value = "GastroenterologyHealthQuestionnaire"
* version = "1.0.0"
* name = "GastroenterologyHealthQuestionnaire"
* title = "Health Questionnaire (Gastroenterology)"
* title.extension.url = "http://hl7.org/fhir/StructureDefinition/rendering-xhtml"
* title.extension.valueString = "<div><h1 style=\"margin:0 0 12px 0;font-size:30px;line-height:1.2;color:#007d8a;font-weight:700;\">Health Questionnaire (Gastroenterology)</h1><div style=\"margin:0 0 18px 0;padding:12px 16px;background-color:#f0f9fa;border-left:4px solid #007d8a;border-radius:4px;\"><p style=\"margin:0 0 4px 0;font-size:18px;line-height:1.4;color:#005f68;font-weight:700;\">Dunedin Hospital Gastroenterology</p><p style=\"margin:0;font-size:15px;line-height:1.5;color:#5f6b76;\">Please fill in this form and bring it with you.</p></div></div>"
* status = #active
* subjectType = #Patient
* date = "2026-12-10T00:00:00.000Z"
* description = "Digestive health questionnaire from Gastroenterology (PaperLite PL.0349)."
* useContext.code = $usage-context-type#focus "Clinical Focus"
* useContext.valueCodeableConcept.text = "M25 Gastroenterology"
* purpose = "Pre-procedure health questionnaire for Gastroenterology"
* item[0].extension[0].valueBoolean = true
* item[=].extension[=].url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
* item[=].extension[+].valueString = "specialtyCode"
* item[=].extension[=].url = "http://hl7.org/fhir/StructureDefinition/questionnaire-claims-extract"
* item[=].linkId = "meta-specialty-code"
* item[=].text = "Specialty Code"
* item[=].type = #string
* item[=].required = false
* item[=].initial.valueString = "M25"
* item[+].extension[0].valueBoolean = true
* item[=].extension[=].url = "http://hl7.org/fhir/StructureDefinition/questionnaire-hidden"
* item[=].extension[+].valueString = "specialtyName"
* item[=].extension[=].url = "http://hl7.org/fhir/StructureDefinition/questionnaire-claims-extract"
* item[=].linkId = "meta-specialty-name"
* item[=].text = "Specialty Name"
* item[=].type = #string
* item[=].required = false
* item[=].initial.valueString = "Gastroenterology"
* item[+].linkId = "Section0PatientID"
* item[=].text = "Patient details"
* item[=].type = #group
* item[=].item[0].linkId = "Name"
* item[=].item[=].text = "Name"
* item[=].item[=].type = #string
* item[=].item[=].required = true
* item[=].item[+].linkId = "Address"
* item[=].item[=].text = "Address"
* item[=].item[=].type = #text
* item[=].item[=].required = true
* item[=].item[=].extension.url = "http://hl7.org/fhir/StructureDefinition/questionnaire-itemControl"
* item[=].item[=].extension.valueCodeableConcept = $questionnaire-item-control#text-box "Text Box"
* item[=].item[+].linkId = "NHI"
* item[=].item[=].text = "NHI No"
* item[=].item[=].type = #string
* item[=].item[=].required = true
* item[=].item[=].extension[0].url = "http://hl7.org/fhir/StructureDefinition/regex"
* item[=].item[=].extension[=].valueString = "^([A-HJ-NP-Z]{3}[0-9]{4}|[A-HJ-NP-Z]{3}[0-9]{2}[A-HJ-NP-Z]{2})$"
* item[=].item[=].extension[+].url = "http://hl7.org/fhir/StructureDefinition/targetConstraint"
* item[=].item[=].extension[=].extension[0].url = "key"
* item[=].item[=].extension[=].extension[=].valueId = "nhi-format"
* item[=].item[=].extension[=].extension[+].url = "severity"
* item[=].item[=].extension[=].extension[=].valueCode = #error
* item[=].item[=].extension[=].extension[+].url = "human"
* item[=].item[=].extension[=].extension[=].valueString = "Please enter a valid NHI in capital letters."
* item[=].item[=].extension[=].extension[+].url = "expression"
* item[=].item[=].extension[=].extension[=].valueExpression.language = #text/fhirpath
* item[=].item[=].extension[=].extension[=].valueExpression.expression = "%resource.repeat(item).where(linkId='NHI').answer.value.empty() or %resource.repeat(item).where(linkId='NHI').answer.value.matches('^([A-HJ-NP-Z]{3}[0-9]{4}|[A-HJ-NP-Z]{3}[0-9]{2}[A-HJ-NP-Z]{2})$')"
* item[=].item[+].linkId = "DateOfBirth"
* item[=].item[=].text = "DOB"
* item[=].item[=].type = #date
* item[=].item[=].required = true
* item[=].item[=].extension[0].url = "http://hl7.org/fhir/StructureDefinition/minValue"
* item[=].item[=].extension[=].valueDate = "1900-01-01"
* item[=].item[=].extension[+].url = "http://hl7.org/fhir/StructureDefinition/maxValue"
* item[=].item[=].extension[=].valueDate.extension.url = "http://hl7.org/fhir/StructureDefinition/cqf-expression"
* item[=].item[=].extension[=].valueDate.extension.valueExpression.language = #text/fhirpath
* item[=].item[=].extension[=].valueDate.extension.valueExpression.expression = "today()"
* item[=].item[=].extension[+].url = "http://hl7.org/fhir/StructureDefinition/targetConstraint"
* item[=].item[=].extension[=].extension[0].url = "key"
* item[=].item[=].extension[=].extension[=].valueId = "dob-not-future"
* item[=].item[=].extension[=].extension[+].url = "severity"
* item[=].item[=].extension[=].extension[=].valueCode = #error
* item[=].item[=].extension[=].extension[+].url = "human"
* item[=].item[=].extension[=].extension[=].valueString = "Date of birth cannot be in the future."
* item[=].item[=].extension[=].extension[+].url = "expression"
* item[=].item[=].extension[=].extension[=].valueExpression.language = #text/fhirpath
* item[=].item[=].extension[=].extension[=].valueExpression.expression = "%resource.repeat(item).where(linkId='DateOfBirth').answer.value.empty() or %resource.repeat(item).where(linkId='DateOfBirth').answer.value <= today()"
* item[=].item[+].linkId = "Tel"
* item[=].item[=].text = "Tel"
* item[=].item[=].type = #string
* item[=].item[=].required = true
* item[=].item[=].maxLength = 15
* item[=].item[=].extension[0].url = "http://hl7.org/fhir/StructureDefinition/regex"
* item[=].item[=].extension[=].valueString = "^[0-9]+$"
* item[=].item[=].extension[+].url = "http://hl7.org/fhir/StructureDefinition/targetConstraint"
* item[=].item[=].extension[=].extension[0].url = "key"
* item[=].item[=].extension[=].extension[=].valueId = "tel-digits-only"
* item[=].item[=].extension[=].extension[+].url = "severity"
* item[=].item[=].extension[=].extension[=].valueCode = #error
* item[=].item[=].extension[=].extension[+].url = "human"
* item[=].item[=].extension[=].extension[=].valueString = "Phone number must contain numbers only."
* item[=].item[=].extension[=].extension[+].url = "expression"
* item[=].item[=].extension[=].extension[=].valueExpression.language = #text/fhirpath
* item[=].item[=].extension[=].extension[=].valueExpression.expression = "%resource.repeat(item).where(linkId='Tel').answer.value.empty() or %resource.repeat(item).where(linkId='Tel').answer.value.matches('^[0-9]+$')"
* item[=].item[+].linkId = "PreferredName"
* item[=].item[=].text = "Preferred name"
* item[=].item[=].type = #string
* item[=].item[=].required = false
* item[+].linkId = "Section1HealthQuestionnaire"
* item[=].text = "Health questionnaire"
* item[=].type = #group
* item[=].item[0].extension.url = "http://hl7.org/fhir/StructureDefinition/questionnaire-itemControl"
* item[=].item[=].extension.valueCodeableConcept = $questionnaire-item-control#radio-button "Radio Button"
* item[=].item[=].linkId = "Allergies"
* item[=].item[=].text = "Do you have any allergies?"
* item[=].item[=].type = #choice
* item[=].item[=].required = true
* item[=].item[=].repeats = false
* item[=].item[=].answerOption[0].valueCoding = #yes "Yes"
* item[=].item[=].answerOption[+].valueCoding = #no "No"
* item[=].item[+].linkId = "AllergiesDetails"
* item[=].item[=].text = "If yes, please give details"
* item[=].item[=].type = #string
* item[=].item[=].enableWhen.question = "Allergies"
* item[=].item[=].enableWhen.operator = #=
* item[=].item[=].enableWhen.answerCoding = #yes "Yes"
* item[=].item[=].required = false
* item[=].item[+].linkId = "MedicalHistory"
* item[=].item[=].text = "Do you have, or have you ever had:"
* item[=].item[=].type = #group
* item[=].item[=].item[0].extension.url = "http://hl7.org/fhir/StructureDefinition/questionnaire-itemControl"
* item[=].item[=].item[=].extension.valueCodeableConcept = $questionnaire-item-control#radio-button "Radio Button"
* item[=].item[=].item[=].linkId = "Angina"
* item[=].item[=].item[=].text = "Angina"
* item[=].item[=].item[=].type = #choice
* item[=].item[=].item[=].required = true
* item[=].item[=].item[=].repeats = false
* item[=].item[=].item[=].answerOption[0].valueCoding = #yes "Yes"
* item[=].item[=].item[=].answerOption[+].valueCoding = #no "No"
* item[=].item[=].item[+].linkId = "AnginaDetails"
* item[=].item[=].item[=].text = "If yes, please give details"
* item[=].item[=].item[=].type = #string
* item[=].item[=].item[=].enableWhen.question = "Angina"
* item[=].item[=].item[=].enableWhen.operator = #=
* item[=].item[=].item[=].enableWhen.answerCoding = #yes "Yes"
* item[=].item[=].item[=].required = false
* item[=].item[=].item[+].extension.url = "http://hl7.org/fhir/StructureDefinition/questionnaire-itemControl"
* item[=].item[=].item[=].extension.valueCodeableConcept = $questionnaire-item-control#radio-button "Radio Button"
* item[=].item[=].item[=].linkId = "HeartFailure"
* item[=].item[=].item[=].text = "Heart failure"
* item[=].item[=].item[=].type = #choice
* item[=].item[=].item[=].required = true
* item[=].item[=].item[=].repeats = false
* item[=].item[=].item[=].answerOption[0].valueCoding = #yes "Yes"
* item[=].item[=].item[=].answerOption[+].valueCoding = #no "No"
* item[=].item[=].item[+].linkId = "HeartFailureDetails"
* item[=].item[=].item[=].text = "If yes, please give details"
* item[=].item[=].item[=].type = #string
* item[=].item[=].item[=].enableWhen.question = "HeartFailure"
* item[=].item[=].item[=].enableWhen.operator = #=
* item[=].item[=].item[=].enableWhen.answerCoding = #yes "Yes"
* item[=].item[=].item[=].required = false
* item[=].item[=].item[+].extension.url = "http://hl7.org/fhir/StructureDefinition/questionnaire-itemControl"
* item[=].item[=].item[=].extension.valueCodeableConcept = $questionnaire-item-control#radio-button "Radio Button"
* item[=].item[=].item[=].linkId = "Asthma"
* item[=].item[=].item[=].text = "Asthma"
* item[=].item[=].item[=].type = #choice
* item[=].item[=].item[=].required = true
* item[=].item[=].item[=].repeats = false
* item[=].item[=].item[=].answerOption[0].valueCoding = #yes "Yes"
* item[=].item[=].item[=].answerOption[+].valueCoding = #no "No"
* item[=].item[=].item[+].linkId = "AsthmaDetails"
* item[=].item[=].item[=].text = "If yes, please give details"
* item[=].item[=].item[=].type = #string
* item[=].item[=].item[=].enableWhen.question = "Asthma"
* item[=].item[=].item[=].enableWhen.operator = #=
* item[=].item[=].item[=].enableWhen.answerCoding = #yes "Yes"
* item[=].item[=].item[=].required = false
* item[=].item[=].item[+].extension.url = "http://hl7.org/fhir/StructureDefinition/questionnaire-itemControl"
* item[=].item[=].item[=].extension.valueCodeableConcept = $questionnaire-item-control#radio-button "Radio Button"
* item[=].item[=].item[=].linkId = "SleepApnoea"
* item[=].item[=].item[=].text = "Sleep apnoea"
* item[=].item[=].item[=].type = #choice
* item[=].item[=].item[=].required = true
* item[=].item[=].item[=].repeats = false
* item[=].item[=].item[=].answerOption[0].valueCoding = #yes "Yes"
* item[=].item[=].item[=].answerOption[+].valueCoding = #no "No"
* item[=].item[=].item[+].linkId = "SleepApnoeaDetails"
* item[=].item[=].item[=].text = "If yes, please give details"
* item[=].item[=].item[=].type = #string
* item[=].item[=].item[=].enableWhen.question = "SleepApnoea"
* item[=].item[=].item[=].enableWhen.operator = #=
* item[=].item[=].item[=].enableWhen.answerCoding = #yes "Yes"
* item[=].item[=].item[=].required = false
* item[=].item[=].item[+].extension.url = "http://hl7.org/fhir/StructureDefinition/questionnaire-itemControl"
* item[=].item[=].item[=].extension.valueCodeableConcept = $questionnaire-item-control#radio-button "Radio Button"
* item[=].item[=].item[=].linkId = "EmphysemaCOPD"
* item[=].item[=].item[=].text = "Emphysema / COPD"
* item[=].item[=].item[=].type = #choice
* item[=].item[=].item[=].required = true
* item[=].item[=].item[=].repeats = false
* item[=].item[=].item[=].answerOption[0].valueCoding = #yes "Yes"
* item[=].item[=].item[=].answerOption[+].valueCoding = #no "No"
* item[=].item[=].item[+].linkId = "EmphysemaCOPDDetails"
* item[=].item[=].item[=].text = "If yes, please give details"
* item[=].item[=].item[=].type = #string
* item[=].item[=].item[=].enableWhen.question = "EmphysemaCOPD"
* item[=].item[=].item[=].enableWhen.operator = #=
* item[=].item[=].item[=].enableWhen.answerCoding = #yes "Yes"
* item[=].item[=].item[=].required = false
* item[=].item[=].item[+].extension.url = "http://hl7.org/fhir/StructureDefinition/questionnaire-itemControl"
* item[=].item[=].item[=].extension.valueCodeableConcept = $questionnaire-item-control#radio-button "Radio Button"
* item[=].item[=].item[=].linkId = "FitsEpilepsy"
* item[=].item[=].item[=].text = "Fits / epilepsy"
* item[=].item[=].item[=].type = #choice
* item[=].item[=].item[=].required = true
* item[=].item[=].item[=].repeats = false
* item[=].item[=].item[=].answerOption[0].valueCoding = #yes "Yes"
* item[=].item[=].item[=].answerOption[+].valueCoding = #no "No"
* item[=].item[=].item[+].linkId = "FitsEpilepsyDetails"
* item[=].item[=].item[=].text = "If yes, please give details"
* item[=].item[=].item[=].type = #string
* item[=].item[=].item[=].enableWhen.question = "FitsEpilepsy"
* item[=].item[=].item[=].enableWhen.operator = #=
* item[=].item[=].item[=].enableWhen.answerCoding = #yes "Yes"
* item[=].item[=].item[=].required = false
* item[=].item[=].item[+].extension.url = "http://hl7.org/fhir/StructureDefinition/questionnaire-itemControl"
* item[=].item[=].item[=].extension.valueCodeableConcept = $questionnaire-item-control#radio-button "Radio Button"
* item[=].item[=].item[=].linkId = "StrokeOrHeartAttack"
* item[=].item[=].item[=].text = "Stroke or heart attack"
* item[=].item[=].item[=].type = #choice
* item[=].item[=].item[=].required = true
* item[=].item[=].item[=].repeats = false
* item[=].item[=].item[=].answerOption[0].valueCoding = #yes "Yes"
* item[=].item[=].item[=].answerOption[+].valueCoding = #no "No"
* item[=].item[=].item[+].linkId = "StrokeOrHeartAttackDetails"
* item[=].item[=].item[=].text = "If yes, please give details"
* item[=].item[=].item[=].type = #string
* item[=].item[=].item[=].enableWhen.question = "StrokeOrHeartAttack"
* item[=].item[=].item[=].enableWhen.operator = #=
* item[=].item[=].item[=].enableWhen.answerCoding = #yes "Yes"
* item[=].item[=].item[=].required = false
* item[=].item[=].item[+].extension.url = "http://hl7.org/fhir/StructureDefinition/questionnaire-itemControl"
* item[=].item[=].item[=].extension.valueCodeableConcept = $questionnaire-item-control#radio-button "Radio Button"
* item[=].item[=].item[=].linkId = "BleedingDisorderHistory"
* item[=].item[=].item[=].text = "Bleeding disorder"
* item[=].item[=].item[=].type = #choice
* item[=].item[=].item[=].required = true
* item[=].item[=].item[=].repeats = false
* item[=].item[=].item[=].answerOption[0].valueCoding = #yes "Yes"
* item[=].item[=].item[=].answerOption[+].valueCoding = #no "No"
* item[=].item[=].item[+].linkId = "BleedingDisorderHistoryDetails"
* item[=].item[=].item[=].text = "If yes, please give details"
* item[=].item[=].item[=].type = #string
* item[=].item[=].item[=].enableWhen.question = "BleedingDisorderHistory"
* item[=].item[=].item[=].enableWhen.operator = #=
* item[=].item[=].item[=].enableWhen.answerCoding = #yes "Yes"
* item[=].item[=].item[=].required = false
* item[=].item[=].item[+].extension.url = "http://hl7.org/fhir/StructureDefinition/questionnaire-itemControl"
* item[=].item[=].item[=].extension.valueCodeableConcept = $questionnaire-item-control#radio-button "Radio Button"
* item[=].item[=].item[=].linkId = "Diabetes"
* item[=].item[=].item[=].text = "Diabetes"
* item[=].item[=].item[=].type = #choice
* item[=].item[=].item[=].required = true
* item[=].item[=].item[=].repeats = false
* item[=].item[=].item[=].answerOption[0].valueCoding = #yes "Yes"
* item[=].item[=].item[=].answerOption[+].valueCoding = #no "No"
* item[=].item[=].item[+].extension.url = "http://hl7.org/fhir/StructureDefinition/questionnaire-itemControl"
* item[=].item[=].item[=].extension.valueCodeableConcept = $questionnaire-item-control#radio-button "Radio Button"
* item[=].item[=].item[=].linkId = "InsulinOrFlozins"
* item[=].item[=].item[=].text = "On Insulin or Flozins?"
* item[=].item[=].item[=].type = #choice
* item[=].item[=].item[=].required = true
* item[=].item[=].item[=].repeats = false
* item[=].item[=].item[=].answerOption[0].valueCoding = #yes "Yes"
* item[=].item[=].item[=].answerOption[+].valueCoding = #no "No"
* item[=].item[=].item[=].enableWhen.question = "Diabetes"
* item[=].item[=].item[=].enableWhen.operator = #=
* item[=].item[=].item[=].enableWhen.answerCoding = #yes "Yes"
* item[=].item[=].item[+].linkId = "InsulinOrFlozinsDetails"
* item[=].item[=].item[=].text = "If yes, please give details"
* item[=].item[=].item[=].type = #string
* item[=].item[=].item[=].enableWhen[0].question = "Diabetes"
* item[=].item[=].item[=].enableWhen[=].operator = #=
* item[=].item[=].item[=].enableWhen[=].answerCoding = #yes "Yes"
* item[=].item[=].item[=].enableWhen[+].question = "InsulinOrFlozins"
* item[=].item[=].item[=].enableWhen[=].operator = #=
* item[=].item[=].item[=].enableWhen[=].answerCoding = #yes "Yes"
* item[=].item[=].item[=].required = false
* item[=].item[=].item[=].enableBehavior = #all
* item[=].item[=].item[+].extension.url = "http://hl7.org/fhir/StructureDefinition/questionnaire-itemControl"
* item[=].item[=].item[=].extension.valueCodeableConcept = $questionnaire-item-control#radio-button "Radio Button"
* item[=].item[=].item[=].linkId = "BloodThinners"
* item[=].item[=].item[=].text = "Are you on blood thinners?"
* item[=].item[=].item[=].type = #choice
* item[=].item[=].item[=].required = true
* item[=].item[=].item[=].repeats = false
* item[=].item[=].item[=].answerOption[0].valueCoding = #yes "Yes"
* item[=].item[=].item[=].answerOption[+].valueCoding = #no "No"
* item[=].item[=].item[+].linkId = "BloodThinnersDetails"
* item[=].item[=].item[=].text = "If yes, please give details"
* item[=].item[=].item[=].type = #string
* item[=].item[=].item[=].enableWhen.question = "BloodThinners"
* item[=].item[=].item[=].enableWhen.operator = #=
* item[=].item[=].item[=].enableWhen.answerCoding = #yes "Yes"
* item[=].item[=].item[=].required = false
* item[=].item[+].linkId = "ImplantsDevices"
* item[=].item[=].text = "Do you have: joint replacement / pacemaker / defibrillator / artificial heart valve?"
* item[=].item[=].type = #text
* item[=].item[=].required = false
* item[=].item[=].extension.url = "http://hl7.org/fhir/StructureDefinition/questionnaire-itemControl"
* item[=].item[=].extension.valueCodeableConcept = $questionnaire-item-control#text-box "Text Box"
* item[=].item[+].linkId = "CurrentMedications"
* item[=].item[=].text = "Please list all your current medications: (use overleaf if you need to)"
* item[=].item[=].type = #text
* item[=].item[=].required = false
* item[=].item[=].extension.url = "http://hl7.org/fhir/StructureDefinition/questionnaire-itemControl"
* item[=].item[=].extension.valueCodeableConcept = $questionnaire-item-control#text-box "Text Box"
* item[=].item[+].extension.valueCodeableConcept = $questionnaire-item-control#check-box "Check-box"
* item[=].item[=].extension.url = "http://hl7.org/fhir/StructureDefinition/questionnaire-itemControl"
* item[=].item[=].linkId = "Section5Checklist"
* item[=].item[=].text = "Checklist"
* item[=].item[=].text.extension.url = "http://hl7.org/fhir/StructureDefinition/rendering-xhtml"
* item[=].item[=].text.extension.valueString = "<div style=\"margin:0 0 16px 0;font-weight:700;\">Checklist</div>"
* item[=].item[=].type = #choice
* item[=].item[=].required = false
* item[=].item[=].repeats = true
* item[=].item[=].answerOption[0].valueCoding = #confirmed-appointment "Have you confirmed your appointment by calling the Gastro Department?"
* item[=].item[=].answerOption[+].valueCoding = #sedation-transport-arranged "Having sedation? Have you arranged for someone to pick you up from your appointment and stay with you at home for the first few hours to keep you safe?"
* item[=].item[=].answerOption[+].valueCoding = #no-driving-arrangements "You will not be able to drive for 24hrs after sedation - have you made arrangements?"
* item[=].item[=].answerOption[+].valueCoding = #read-patient-instructions "Have you read the patient instructions about your procedure?"
* item[=].item[=].answerOption[+].valueCoding = #completed-health-questionnaire "Have you completed your health questionnaire?"