Profile: RwandaOperationOutcome
Parent: OperationOutcome
Id: rwanda-operation-outcome
Title: "Rwanda RHIE OperationOutcome"
Description: "Standardized operation outcome used to return RHIE validation and processing errors."
* ^status = #draft
* issue 1..* MS
* issue.severity 1..1 MS
* issue.code 1..1 MS
* issue.details 1..1 MS
* issue.details.text 1..1 MS
* issue.diagnostics 0..1 MS
* issue.expression 0..* MS

Instance: RwandaInvalidUPIDOperationOutcomeExample
InstanceOf: RwandaOperationOutcome
Usage: #example
Title: "Rwanda Invalid UPID OperationOutcome"
Description: "Example validation response returned when a patient UPID does not match the RHIE format."
* issue[0].severity = #error
* issue[0].code = #invalid
* issue[0].details = http://example.org/fhir/CodeSystem/rhie-error-code#INVALID_UPID "Invalid UPID format"
* issue[0].details.text = "Invalid UPID format: 251119-0001-410"
* issue[0].diagnostics = "UPID must match YYMMDD-FOSAID-RAND4."
* issue[0].expression[0] = "Patient.identifier.where(system='http://example.org/fhir/sid/upid').value"

Instance: RwandaSuccessfulOperationOutcomeExample
InstanceOf: RwandaOperationOutcome
Usage: #example
Title: "Rwanda Successful OperationOutcome"
Description: "Example informational response returned after a successful RHIE operation."
* issue[0].severity = #information
* issue[0].code = #informational
* issue[0].details = http://example.org/fhir/CodeSystem/rhie-error-code#RESOURCE_CREATED "Resource created"
* issue[0].details.text = "The Rwanda RHIE resource was created successfully."
* issue[0].diagnostics = "Reference: Patient/251119-0001-4106"
