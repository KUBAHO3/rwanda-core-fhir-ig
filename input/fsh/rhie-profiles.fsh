// Rwanda Health Information Exchange (RHIE) core profiles

Alias: SCT = http://snomed.info/sct
Alias: LNC = http://loinc.org
Alias: ICD11 = https://icd.who.int/icd11
Alias: ICHI = http://www.ichi.org/
Alias: ObservationCategory = http://terminology.hl7.org/CodeSystem/observation-category

Profile: RwandaPatient
Parent: Patient
Id: rwanda-patient
Title: "Rwanda Patient"
Description: "Patient demographics used by Rwanda RHIE. UPID is the national unique patient identifier."
* ^status = #draft
* identifier 1..* MS
* identifier ^slicing.discriminator.type = #value
* identifier ^slicing.discriminator.path = "system"
* identifier ^slicing.rules = #open
* identifier contains
    upid 1..1 MS and
    nid 0..1 MS
* identifier[upid].system 1..1
* identifier[upid].system = "http://example.org/fhir/sid/upid"
* identifier[upid].value 1..1
* identifier[nid].system 1..1
* identifier[nid].system = "http://example.org/fhir/sid/nid"
* identifier[nid].value 1..1
* name 1..* MS
* gender 1..1 MS
* birthDate 1..1 MS
* active 0..1 MS
* deceased[x] 0..1 MS

Profile: RwandaEncounter
Parent: Encounter
Id: rwanda-encounter
Title: "Rwanda Encounter"
Description: "A visit or consultation exchanged by Rwanda RHIE."
* ^status = #draft
* status 1..1 MS
* class 1..1 MS
* type 1..* MS
* subject 1..1 MS
* subject only Reference(RwandaPatient)
* participant 1..* MS
* participant.individual 1..1
* participant.individual only Reference(Practitioner)
* location 1..* MS
* location.location 1..1
* location.location only Reference(Location)
* period 0..1 MS
* partOf 0..1 MS
* partOf only Reference(RwandaEncounter)

Profile: RwandaObservation
Parent: Observation
Id: rwanda-observation
Title: "Rwanda Clinical Observation"
Description: "Vital signs, survey findings, and laboratory observations exchanged with RHIE."
* ^status = #draft
* status 1..1 MS
* category 1..* MS
* code 1..1 MS
* code.coding 1..* MS
* subject 1..1 MS
* subject only Reference(RwandaPatient)
* encounter 1..1 MS
* encounter only Reference(RwandaEncounter)
* effective[x] 1..1 MS
* performer 1..* MS
* performer only Reference(Practitioner)
* value[x] 0..1 MS

Profile: RwandaCondition
Parent: Condition
Id: rwanda-condition
Title: "Rwanda Diagnosis Condition"
Description: "An ICD-11 diagnosis recorded in Rwanda RHIE."
* ^status = #draft
* clinicalStatus 1..1 MS
* verificationStatus 1..1 MS
* code 1..1 MS
* code.coding 1..* MS
* code.coding.system = ICD11
* subject 1..1 MS
* subject only Reference(RwandaPatient)
* encounter 0..1 MS
* encounter only Reference(RwandaEncounter)
* onset[x] 0..1 MS
* asserter 1..1 MS
* asserter only Reference(Practitioner)

Profile: RwandaProcedure
Parent: Procedure
Id: rwanda-procedure
Title: "Rwanda Procedure"
Description: "A procedure performed and exchanged with Rwanda RHIE."
* ^status = #draft
* status 1..1 MS
* code 1..1 MS
* code.coding 1..* MS
* subject 1..1 MS
* subject only Reference(RwandaPatient)
* encounter 0..1 MS
* encounter only Reference(RwandaEncounter)
* performed[x] 1..1 MS
* performer 1..* MS
* performer.actor 1..1
* performer.actor only Reference(Practitioner)
* location 1..1 MS
* location only Reference(Location)

Profile: RwandaServiceRequest
Parent: ServiceRequest
Id: rwanda-service-request
Title: "Rwanda Service Request"
Description: "A laboratory or imaging order exchanged with Rwanda RHIE."
* ^status = #draft
* status 1..1 MS
* intent 1..1 MS
* category 1..* MS
* code 1..1 MS
* code.coding 1..* MS
* subject 1..1 MS
* subject only Reference(RwandaPatient)
* encounter 0..1 MS
* encounter only Reference(RwandaEncounter)
* occurrence[x] 1..1 MS
* requester 1..1 MS
* requester only Reference(Practitioner)
* performer 1..* MS
* performer only Reference(Practitioner)
* locationReference 1..* MS
* locationReference only Reference(Location)

Profile: RwandaMedicationRequest
Parent: MedicationRequest
Id: rwanda-medication-request
Title: "Rwanda Medication Request"
Description: "An electronic prescription request using SNOMED CT medication codes."
* ^status = #draft
* status 1..1 MS
* intent 1..1 MS
* medication[x] 1..1 MS
* subject 1..1 MS
* subject only Reference(RwandaPatient)
* encounter 0..1 MS
* encounter only Reference(RwandaEncounter)
* authoredOn 1..1 MS
* requester 1..1 MS
* requester only Reference(Practitioner)
* dosageInstruction 1..* MS
* dosageInstruction.route 1..1 MS
* dosageInstruction.doseAndRate 1..* MS
* dosageInstruction.doseAndRate.dose[x] 1..1 MS
* groupIdentifier 0..1 MS

Profile: RwandaMedicationDispense
Parent: MedicationDispense
Id: rwanda-medication-dispense
Title: "Rwanda Medication Dispense"
Description: "A medication dispensing event from a Rwanda pharmacy."
* ^status = #draft
* status 1..1 MS
* medication[x] 1..1 MS
* subject 1..1 MS
* subject only Reference(RwandaPatient)
* context 0..1 MS
* context only Reference(RwandaEncounter)
* performer 1..* MS
* performer.actor 1..1
* performer.actor only Reference(Practitioner)
* quantity 1..1 MS
* whenHandedOver 1..1 MS
* dosageInstruction 1..* MS

Profile: RwandaMedicationAdministration
Parent: MedicationAdministration
Id: rwanda-medication-administration
Title: "Rwanda Medication Administration"
Description: "A medication administration event with an actor and location."
* ^status = #draft
* status 1..1 MS
* medication[x] 1..1 MS
* subject 1..1 MS
* subject only Reference(RwandaPatient)
* context 0..1 MS
* context only Reference(RwandaEncounter)
* effective[x] 1..1 MS
* performer 1..* MS
* performer.actor 1..1
* performer.actor only Reference(Practitioner)
* dosage 1..1 MS
* dosage.route 1..1 MS
* dosage.dose 1..1 MS

Profile: RwandaConsent
Parent: Consent
Id: rwanda-consent
Title: "Rwanda Patient Consent"
Description: "A patient consent for privacy or treatment scope."
* ^status = #draft
* status 1..1 MS
* scope 1..1 MS
* category 1..* MS
* patient 1..1 MS
* patient only Reference(RwandaPatient)
* dateTime 1..1 MS

Profile: RwandaImmunization
Parent: Immunization
Id: rwanda-immunization
Title: "Rwanda Immunization"
Description: "A vaccination recorded in Rwanda RHIE using the Rwanda NPC code system."
* ^status = #draft
* status 1..1 MS
* vaccineCode 1..1 MS
* vaccineCode.coding 1..* MS
* patient 1..1 MS
* patient only Reference(RwandaPatient)
* encounter 0..1 MS
* encounter only Reference(RwandaEncounter)
* occurrence[x] 1..1 MS
* performer 1..* MS
* performer.actor 1..1
* performer.actor only Reference(Practitioner)
* location 1..1 MS
* location only Reference(Location)

Profile: RwandaAllergyIntolerance
Parent: AllergyIntolerance
Id: rwanda-allergy-intolerance
Title: "Rwanda Allergy Intolerance"
Description: "An allergy or intolerance recorded in Rwanda RHIE."
* ^status = #draft
* clinicalStatus 1..1 MS
* verificationStatus 1..1 MS
* code 1..1 MS
* code.coding 1..* MS
* patient 1..1 MS
* patient only Reference(RwandaPatient)
* encounter 0..1 MS
* encounter only Reference(RwandaEncounter)
* recordedDate 1..1 MS
* onset[x] 1..1 MS
* recorder 1..1 MS
* recorder only Reference(Practitioner)
