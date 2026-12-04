Instance: RwandaPatientExample
InstanceOf: RwandaPatient
Usage: #example
Title: "Rwanda Patient - UPID Example"
Description: "Example RHIE patient demonstrating UPID and NID identifiers."
* identifier[upid].system = "http://example.org/fhir/sid/upid"
* identifier[upid].value = "251119-0001-4106"
* identifier[nid].system = "http://example.org/fhir/sid/nid"
* identifier[nid].value = "1199280001234567"
* active = true
* name[0].use = #official
* name[0].family = "Mutesi"
* name[0].given[0] = "Aline"
* gender = #female
* birthDate = "1998-11-19"
* deceasedBoolean = false
* address[0].type = #physical
* address[0].country = "Rwanda"
* address[0].state = "Umujyi wa Kigali (Kigali City)"
* address[0].district = "Nyarugenge"
* address[0].city = "Kigali"

Instance: RwandaPractitionerExample
InstanceOf: Practitioner
Usage: #example
Title: "Rwanda Practitioner Example"
Description: "Practitioner used by the RHIE clinical examples."
* id = "RwandaPractitionerExample"
* identifier[0].system = "http://example.org/fhir/sid/practitioner"
* identifier[0].value = "HLC-PRAC-2025-00005"
* active = true
* name[0].family = "Muhammed"
* name[0].given[0] = "Salman"

Instance: RwandaLocationExample
InstanceOf: Location
Usage: #example
Title: "Rwanda Location Example"
Description: "Health facility location used by the RHIE clinical examples."
* identifier[0].system = "http://example.org/fhir/sid/location"
* identifier[0].value = "1163f2b9-08b0-4333-8e60-6a6fadc91f4f"
* status = #active
* name = "Kigali University Teaching Hospital"
* address.country = "Rwanda"

Instance: RwandaVisitEncounterExample
InstanceOf: RwandaEncounter
Usage: #example
Title: "Rwanda Visit Encounter Example"
Description: "Ambulatory visit encounter for a Rwanda patient."
* status = #finished
* class = http://terminology.hl7.org/CodeSystem/v3-ActCode#AMB "ambulatory"
* type[0].coding[0].system = "http://example.org/fhir/CodeSystem/encounter-type"
* type[0].coding[0].code = #visit
* type[0].coding[0].display = "Visit"
* subject = Reference(RwandaPatientExample)
* participant[0].individual = Reference(RwandaPractitionerExample)
* location[0].location = Reference(RwandaLocationExample)
* period.start = "2025-11-18T06:00:00+02:00"
* period.end = "2025-11-18T06:30:00+02:00"

Instance: RwandaConsultationEncounterExample
InstanceOf: RwandaEncounter
Usage: #example
Title: "Rwanda Consultation Encounter Example"
Description: "Consultation linked to a parent ambulatory visit."
* status = #finished
* class = http://terminology.hl7.org/CodeSystem/v3-ActCode#AMB "ambulatory"
* type[0].coding[0].system = "http://example.org/fhir/CodeSystem/encounter-type"
* type[0].coding[0].code = #consultation
* type[0].coding[0].display = "Consultation"
* subject = Reference(RwandaPatientExample)
* participant[0].individual = Reference(RwandaPractitionerExample)
* location[0].location = Reference(RwandaLocationExample)
* period.start = "2025-11-18T06:30:00+02:00"
* period.end = "2025-11-18T07:00:00+02:00"
* partOf = Reference(RwandaVisitEncounterExample)

Instance: RwandaBloodPressureObservationExample
InstanceOf: RwandaObservation
Usage: #example
Title: "Rwanda Heart Rate Observation"
Description: "Vital-sign observation using LOINC 8867-4."
* status = #final
* category[0].coding[0].system = ObservationCategory
* category[0].coding[0].code = #vital-signs
* code.coding[0].system = LNC
* code.coding[0].code = #8867-4
* code.coding[0].display = "Heart rate"
* subject = Reference(RwandaPatientExample)
* encounter = Reference(RwandaVisitEncounterExample)
* effectiveDateTime = "2025-11-18T06:18:07+02:00"
* performer[0] = Reference(RwandaPractitionerExample)
* valueQuantity.value = 72
* valueQuantity.unit = "beats/minute"
* valueQuantity.system = "http://unitsofmeasure.org"
* valueQuantity.code = #/min

Instance: RwandaChiefComplaintObservationExample
InstanceOf: RwandaObservation
Usage: #example
Title: "Rwanda Chief Complaint Observation"
Description: "Survey observation representing a chief complaint for a consultation."
* status = #final
* category[0].coding[0].system = ObservationCategory
* category[0].coding[0].code = #survey
* code.coding[0].system = LNC
* code.coding[0].code = #33747-0
* code.coding[0].display = "Chief complaint"
* subject = Reference(RwandaPatientExample)
* encounter = Reference(RwandaConsultationEncounterExample)
* effectiveDateTime = "2025-11-18T06:35:00+02:00"
* performer[0] = Reference(RwandaPractitionerExample)
* valueString = "Headache since 2 days"

Instance: RwandaConditionExample
InstanceOf: RwandaCondition
Usage: #example
Title: "Rwanda Malaria Diagnosis"
Description: "Diagnosis using an ICD-11 code."
* clinicalStatus = http://terminology.hl7.org/CodeSystem/condition-clinical#active
* verificationStatus = http://terminology.hl7.org/CodeSystem/condition-ver-status#confirmed
* code.coding[0].system = ICD11
* code.coding[0].code = #1F42
* code.coding[0].display = "Malaria"
* subject = Reference(RwandaPatientExample)
* encounter = Reference(RwandaConsultationEncounterExample)
* onsetDateTime = "2025-11-16T09:00:00+02:00"
* recordedDate = "2025-11-18T06:45:00+02:00"
* asserter = Reference(RwandaPractitionerExample)

Instance: RwandaMedicationRequestExample
InstanceOf: RwandaMedicationRequest
Usage: #example
Title: "Rwanda Amoxicillin Prescription"
Description: "Electronic prescription example with route, dose, and shared prescription identifier."
* status = #active
* intent = #order
* medicationCodeableConcept.coding[0].system = SCT
* medicationCodeableConcept.coding[0].code = #372756006
* medicationCodeableConcept.coding[0].display = "Amoxicillin"
* subject = Reference(RwandaPatientExample)
* encounter = Reference(RwandaConsultationEncounterExample)
* authoredOn = "2025-11-18T06:50:00+02:00"
* requester = Reference(RwandaPractitionerExample)
* groupIdentifier.system = "http://example.org/fhir/sid/prescription"
* groupIdentifier.value = "RX-2025-000123"
* dosageInstruction[0].text = "Take 500 mg three times daily by mouth"
* dosageInstruction[0].route = http://snomed.info/sct#26643006 "Oral route"
* dosageInstruction[0].doseAndRate[0].doseQuantity.value = 500
* dosageInstruction[0].doseAndRate[0].doseQuantity.unit = "mg"
* dosageInstruction[0].doseAndRate[0].doseQuantity.system = "http://unitsofmeasure.org"
* dosageInstruction[0].doseAndRate[0].doseQuantity.code = #mg

Instance: RwandaConsentExample
InstanceOf: RwandaConsent
Usage: #example
Title: "Rwanda Patient Privacy Consent"
Description: "Patient privacy consent example for RHIE usage."
* status = #active
* scope = http://terminology.hl7.org/CodeSystem/consentscope#patient-privacy "Privacy Consent"
* category[0].coding[0].system = "http://terminology.hl7.org/CodeSystem/v3-ActCode"
* category[0].coding[0].code = #INFA
* category[0].coding[0].display = "information access"
* patient = Reference(RwandaPatientExample)
* dateTime = "2025-11-18T06:55:00+02:00"
