# Error Handling

RHIE APIs should return a FHIR `OperationOutcome` for validation failures, authentication failures, unsupported operations, and server errors.

## HTTP status mapping

| HTTP status | OperationOutcome severity | Issue code | Usage |
|---|---|---|---|
| 400 | `error` | `invalid`, `required`, `value` | Invalid request or field value |
| 401 | `error` | `login` | Missing or invalid credentials |
| 403 | `error` | `forbidden` | Authenticated user lacks permission |
| 404 | `error` | `not-found` | Resource or endpoint does not exist |
| 409 | `error` | `conflict` | Duplicate or conflicting resource |
| 422 | `error` | `unprocessable` | Semantically invalid resource |
| 500 | `fatal` | `exception`, `transient` | Unexpected server or dependency failure |

## Invalid UPID example

```json
{
  "resourceType": "OperationOutcome",
  "issue": [
    {
      "severity": "error",
      "code": "invalid",
      "details": {
        "text": "Invalid UPID format: 251119-0001-410"
      },
      "diagnostics": "UPID must match YYMMDD-FOSAID-RAND4.",
      "expression": [
        "Patient.identifier.where(system='http://example.org/fhir/sid/upid').value"
      ]
    }
  ]
}
```

Use the published `RwandaInvalidUPIDOperationOutcomeExample` artifact for the complete validated example.

## Successful operation example

Successful operations may return an informational `OperationOutcome`, a created resource, or an HTTP response without a body. When used, an operation outcome should contain `severity=information` and a meaningful message.

Use `RwandaSuccessfulOperationOutcomeExample` for the published informational response example.

## RHIE validation messages

| Situation | Recommended details text |
|---|---|
| UPID format | `Invalid UPID format` |
| NID does not match DOB | `NID does not match birth date` |
| Future birth date | `Birth date cannot be future dated` |
| Missing required field | `Missing required field: {field}` |
| Missing subject | `Subject is required` |
| Missing encounter | `Encounter reference is required` |
| Missing practitioner | `Practitioner reference is required` |
| Missing location | `Location is required` |

Implementations should include `diagnostics` for technical details and `expression` for the specific FHIRPath element that failed validation.
