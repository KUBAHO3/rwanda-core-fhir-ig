# RwandaCoreIG

<div class="rhie-hero">
  <div class="rhie-hero-copy">
    <span class="rhie-eyebrow">RWANDA HIE</span>
    <h1>Build interoperable health workflows with FHIR</h1>
    <p>Implementation profiles and examples for registering patients, documenting care, exchanging clinical observations, and coordinating medication workflows across Rwanda's health ecosystem.</p>
    <div class="rhie-actions">
      <a class="rhie-primary" href="artifacts.html">Explore artifacts</a>
      <a class="rhie-secondary" href="artifacts.html#examples">View examples</a>
    </div>
  </div>
  <div class="rhie-hero-panel" aria-label="FHIR implementation scope">
    <div><strong>12</strong><span>FHIR profiles</span></div>
    <div><strong>10</strong><span>Usage examples</span></div>
    <div><strong>FHIR R4</strong><span>Core standard</span></div>
  </div>
</div>

<div class="rhie-section-heading">
  <span>IMPLEMENTATION JOURNEY</span>
  <h2>Follow the Rwanda patient care flow</h2>
</div>

<div class="rhie-journey">
  <a href="StructureDefinition-rwanda-patient.html">
    <span class="rhie-step">01</span>
    <h3>Identify</h3>
    <p>Register or find patients using UPID and demographic identifiers.</p>
  </a>
  <a href="StructureDefinition-rwanda-encounter.html">
    <span class="rhie-step">02</span>
    <h3>Visit</h3>
    <p>Create visit and consultation encounters linked to facilities and practitioners.</p>
  </a>
  <a href="StructureDefinition-rwanda-observation.html">
    <span class="rhie-step">03</span>
    <h3>Document</h3>
    <p>Exchange vital signs, survey findings, laboratory results, and diagnoses.</p>
  </a>
  <a href="StructureDefinition-rwanda-medication-request.html">
    <span class="rhie-step">04</span>
    <h3>Treat</h3>
    <p>Coordinate prescriptions, dispensing, administration, and patient consent.</p>
  </a>
</div>

## Capability catalog

<div class="rhie-catalog">
  <a href="StructureDefinition-rwanda-patient.html"><b>Patient</b><span>UPID, demographic identity</span></a>
  <a href="StructureDefinition-rwanda-encounter.html"><b>Encounter</b><span>Visits and consultations</span></a>
  <a href="StructureDefinition-rwanda-observation.html"><b>Observation</b><span>Vital signs, survey, laboratory</span></a>
  <a href="StructureDefinition-rwanda-condition.html"><b>Condition</b><span>ICD-11 diagnoses</span></a>
  <a href="StructureDefinition-rwanda-service-request.html"><b>ServiceRequest</b><span>Laboratory and imaging orders</span></a>
  <a href="StructureDefinition-rwanda-medication-request.html"><b>Medication</b><span>Requests, dispense, administration</span></a>
  <a href="StructureDefinition-rwanda-consent.html"><b>Consent</b><span>Privacy and treatment permissions</span></a>
  <a href="StructureDefinition-rwanda-immunization.html"><b>Immunization</b><span>NPC-coded vaccinations</span></a>
</div>

## Implementation rules

<div class="rhie-notice">
  <b>Before sending a resource</b>
  <ul>
    <li>Use unique resource identifiers and `ResourceType/ResourceId` references.</li>
    <li>Use ISO 8601 dates and date-times.</li>
    <li>Reference a registered Rwanda patient from every clinical resource.</li>
    <li>Use LOINC for observations and the appropriate terminology for diagnoses, procedures, and medications.</li>
    <li>Return a <a href="StructureDefinition-rwanda-operation-outcome.html">Rwanda OperationOutcome</a> for validation and processing failures.</li>
  </ul>
</div>

## Published examples

The **Artifacts** page includes request and response-ready JSON, XML, and Turtle representations for patients, encounters, observations, diagnoses, prescriptions, and consent.