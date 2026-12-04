# Supported Search Parameters

This guide lists the FHIR search parameters supported by Rwanda RHIE resources. Standard FHIR search parameters follow the R4 specification. RHIE-specific parameters are marked as **RHIE-defined** and are published as artifact `SearchParameter` resources.

## Patient

| Search parameter | Type | Expression | Example |
|---|---|---|---|
| `_id` | token | `Patient.id` | `_id=251119-0001-4106` |
| `identifier` | token | `Patient.identifier` | `identifier=251119-0001-4106` |
| `upid` **RHIE** | token | `Patient.identifier.where(system='http://example.org/fhir/sid/upid')` | `upid=251119-0001-4106` |
| `nid` **RHIE** | token | `Patient.identifier.where(system='http://example.org/fhir/sid/nid')` | `nid=1199280001234567` |
| `name` | string | `Patient.name` | `name=Mutesi` |
| `family` | string | `Patient.name.family` | `family=Mutesi` |
| `given` | string | `Patient.name.given` | `given=Aline` |
| `gender` | token | `Patient.gender` | `gender=female` |
| `birthdate` | date | `Patient.birthDate` | `birthdate=1998-11-19` |
| `active` | token | `Patient.active` | `active=true` |

## Encounter

| Search parameter | Type | Expression | Example |
|---|---|---|---|
| `_id` | token | `Encounter.id` | `_id=<UUID>` |
| `identifier` | token | `Encounter.identifier` | `identifier=<visit-id>` |
| `status` | token | `Encounter.status` | `status=finished` |
| `subject` | reference | `Encounter.subject` | `subject=Patient/251119-0001-4106` |
| `patient` | reference | `Encounter.subject.where(resolve() is Patient)` | `patient=251119-0001-4106` |
| `date` | date | `Encounter.period` | `date=ge2025-11-18` |
| `type` | token | `Encounter.type` | `type=visit` |
| `visit-type` **RHIE** | token | `Encounter.type` | `visit-type=consultation` |

## Observation

| Search parameter | Type | Expression | Example |
|---|---|---|---|
| `_id` | token | `Observation.id` | `_id=<UUID>` |
| `status` | token | `Observation.status` | `status=final` |
| `subject` | reference | `Observation.subject` | `subject=Patient/251119-0001-4106` |
| `patient` | reference | `Observation.subject.where(resolve() is Patient)` | `patient=251119-0001-4106` |
| `encounter` | reference | `Observation.encounter` | `encounter=Encounter/<UUID>` |
| `category` | token | `Observation.category` | `category=vital-signs` |
| `code` | token | `Observation.code` | `code=http://loinc.org|8480-6` |
| `date` | date | `Observation.effective` | `date=ge2025-11-18T00:00:00%2B02:00` |
| `performer` | reference | `Observation.performer` | `performer=Practitioner/HLC-PRAC-2025-00005` |

## Condition

| Search parameter | Type | Expression | Example |
|---|---|---|---|
| `_id` | token | `Condition.id` | `_id=<UUID>` |
| `subject` | reference | `Condition.subject` | `subject=Patient/251119-0001-4106` |
| `patient` | reference | `Condition.subject.where(resolve() is Patient)` | `patient=251119-0001-4106` |
| `code` | token | `Condition.code` | `code=https://icd.who.int/icd11|1F42` |
| `clinical-status` | token | `Condition.clinicalStatus` | `clinical-status=active` |
| `verification-status` | token | `Condition.verificationStatus` | `verification-status=confirmed` |
| `onset-date` | date | `Condition.onset.as(dateTime)` | `onset-date=ge2025-11-16` |
| `asserter` | reference | `Condition.asserter` | `asserter=Practitioner/HLC-PRAC-2025-00005` |

## ServiceRequest

| Search parameter | Type | Expression | Example |
|---|---|---|---|
| `_id` | token | `ServiceRequest.id` | `_id=<UUID>` |
| `status` | token | `ServiceRequest.status` | `status=active` |
| `intent` | token | `ServiceRequest.intent` | `intent=order` |
| `subject` | reference | `ServiceRequest.subject` | `subject=Patient/251119-0001-4106` |
| `patient` | reference | `ServiceRequest.subject.where(resolve() is Patient)` | `patient=251119-0001-4106` |
| `encounter` | reference | `ServiceRequest.encounter` | `encounter=Encounter/<UUID>` |
| `code` | token | `ServiceRequest.code` | `code=<snomed-code>` |
| `category` | token | `ServiceRequest.category` | `category=108252007` |
| `occurrence` | date | `ServiceRequest.occurrence` | `occurrence=ge2025-11-18` |
| `requester` | reference | `ServiceRequest.requester` | `requester=Practitioner/HLC-PRAC-2025-00005` |
| `location` **RHIE** | reference | `ServiceRequest.locationReference` | `location=Location/1163f2b9-08b0-4333-8e60-6a6fadc91f4f` |

## MedicationRequest

| Search parameter | Type | Expression | Example |
|---|---|---|---|
| `_id` | token | `MedicationRequest.id` | `_id=<UUID>` |
| `status` | token | `MedicationRequest.status` | `status=active` |
| `intent` | token | `MedicationRequest.intent` | `intent=order` |
| `subject` | reference | `MedicationRequest.subject` | `subject=Patient/251119-0001-4106` |
| `patient` | reference | `MedicationRequest.subject.where(resolve() is Patient)` | `patient=251119-0001-4106` |
| `encounter` | reference | `MedicationRequest.encounter` | `encounter=Encounter/<UUID>` |
| `medication` | reference, token | `MedicationRequest.medication` | `medication=372756006` |
| `authoredon` | date | `MedicationRequest.authoredOn` | `authoredon=ge2025-11-18` |
| `requester` | reference | `MedicationRequest.requester` | `requester=Practitioner/HLC-PRAC-2025-00005` |
| `prescription` **RHIE** | token | `MedicationRequest.groupIdentifier` | `prescription=RX-2025-000123` |

## MedicationDispense

| Search parameter | Type | Expression | Example |
|---|---|---|---|
| `_id` | token | `MedicationDispense.id` | `_id=<UUID>` |
| `status` | token | `MedicationDispense.status` | `status=completed` |
| `subject` | reference | `MedicationDispense.subject` | `subject=Patient/251119-0001-4106` |
| `patient` | reference | `MedicationDispense.subject.where(resolve() is Patient)` | `patient=251119-0001-4106` |
| `encounter` | reference | `MedicationDispense.context` | `encounter=Encounter/<UUID>` |
| `medication` | reference, token | `MedicationDispense.medication` | `medication=372756006` |
| `whenhandedover` | date | `MedicationDispense.whenHandedOver` | `whenhandedover=ge2025-11-18` |
| `performer` | reference | `MedicationDispense.performer.actor` | `performer=Practitioner/HLC-PRAC-2025-00005` |

## MedicationAdministration

| Search parameter | Type | Expression | Example |
|---|---|---|---|
| `_id` | token | `MedicationAdministration.id` | `_id=<UUID>` |
| `status` | token | `MedicationAdministration.status` | `status=completed` |
| `subject` | reference | `MedicationAdministration.subject` | `subject=Patient/251119-0001-4106` |
| `patient` | reference | `MedicationAdministration.subject.where(resolve() is Patient)` | `patient=251119-0001-4106` |
| `encounter` | reference | `MedicationAdministration.context` | `encounter=Encounter/<UUID>` |
| `medication` | reference, token | `MedicationAdministration.medication` | `medication=372756006` |
| `effective-time` | date | `MedicationAdministration.effective` | `effective-time=ge2025-11-18` |
| `performer` | reference | `MedicationAdministration.performer.actor` | `performer=Practitioner/HLC-PRAC-2025-00005` |

## Consent

| Search parameter | Type | Expression | Example |
|---|---|---|---|
| `_id` | token | `Consent.id` | `_id=<UUID>` |
| `status` | token | `Consent.status` | `status=active` |
| `patient` | reference | `Consent.patient` | `patient=251119-0001-4106` |
| `scope` | token | `Consent.scope` | `scope=patient-privacy` |
| `category` | token | `Consent.category` | `category=INFA` |
| `date` | date | `Consent.dateTime` | `date=ge2025-11-18` |

## Immunization

| Search parameter | Type | Expression | Example |
|---|---|---|---|
| `_id` | token | `Immunization.id` | `_id=<UUID>` |
| `status` | token | `Immunization.status` | `status=completed` |
| `patient` | reference | `Immunization.patient` | `patient=251119-0001-4106` |
| `vaccine-code` | token | `Immunization.vaccineCode` | `vaccine-code=http://npc.rw|227493005` |
| `date` | date | `Immunization.occurrence` | `date=ge2025-11-18` |
| `performer` | reference | `Immunization.performer.actor` | `performer=Practitioner/HLC-PRAC-2025-00005` |
| `location` | reference | `Immunization.location` | `location=Location/1163f2b9-08b0-4333-8e60-6a6fadc91f4f` |

## Search syntax

Append search parameters to a resource endpoint using `?` and separate multiple parameters with `&`:

```text
GET [base]/Observation?patient=251119-0001-4106&category=vital-signs&date=ge2025-11-18
```

Search values use FHIR modifiers and prefixes as defined by the FHIR R4 specification. For example, date searches may use `gt`, `ge`, `lt`, `le`, `eq`, or `sa`/`eb` prefixes.
