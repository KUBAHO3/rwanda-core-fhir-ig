Instance: RwandaPatientUPID
InstanceOf: SearchParameter
Usage: #definition
Title: "Rwanda Patient UPID"
Description: "Search for a patient by their Rwanda Unique Patient Identifier (UPID)."
* name = "RwandaPatientUPID"
* url = "https://fhir.moh.gov.rw/ig/rwandacore/SearchParameter/rwanda-patient-upid"
* status = #active
* code = #upid
* type = #token
* expression = "Patient.identifier.where(system='http://example.org/fhir/sid/upid')"
* xpathUsage = #normal
* base = #Patient

Instance: RwandaPatientNID
InstanceOf: SearchParameter
Usage: #definition
Title: "Rwanda Patient NID"
Description: "Search for a patient by their Rwanda National Identity Document identifier."
* name = "RwandaPatientNID"
* url = "https://fhir.moh.gov.rw/ig/rwandacore/SearchParameter/rwanda-patient-nid"
* status = #active
* code = #nid
* type = #token
* expression = "Patient.identifier.where(system='http://example.org/fhir/sid/nid')"
* xpathUsage = #normal
* base = #Patient

Instance: RwandaEncounterVisitType
InstanceOf: SearchParameter
Usage: #definition
Title: "Rwanda Encounter Visit Type"
Description: "Search encounters by a Rwanda visit or consultation type code."
* name = "RwandaEncounterVisitType"
* url = "https://fhir.moh.gov.rw/ig/rwandacore/SearchParameter/rwanda-encounter-type"
* status = #active
* code = #visit-type
* type = #token
* expression = "Encounter.type"
* xpathUsage = #normal
* base = #Encounter

Instance: RwandaServiceRequestLocation
InstanceOf: SearchParameter
Usage: #definition
Title: "Rwanda Service Request Location"
Description: "Search service requests by a referenced service location."
* name = "RwandaServiceRequestLocation"
* url = "https://fhir.moh.gov.rw/ig/rwandacore/SearchParameter/rwanda-service-request-location"
* status = #active
* code = #location
* type = #reference
* expression = "ServiceRequest.locationReference"
* xpathUsage = #normal
* base = #ServiceRequest

Instance: RwandaMedicationRequestPrescription
InstanceOf: SearchParameter
Usage: #definition
Title: "Rwanda Prescription Group Identifier"
Description: "Search medication requests that belong to the same electronic prescription."
* name = "RwandaMedicationRequestPrescription"
* url = "https://fhir.moh.gov.rw/ig/rwandacore/SearchParameter/rwanda-medication-request-prescription"
* status = #active
* code = #prescription
* type = #token
* expression = "MedicationRequest.groupIdentifier"
* xpathUsage = #normal
* base = #MedicationRequest
