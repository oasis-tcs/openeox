### Inconsistent Tracking

It MUST be tested that the version of the document equals the latest version in its revision history, and that the
current release date is not earlier than the initial release date.
The versions MUST be compared as defined for the version type (`version_t`) in [cite](#CSAF-v2.1).
As the timestamps might use different timezones, the sorting MUST take timezones into account.

The relevant paths for this test are:

```
  /document/tracking/current_release_date
  /document/tracking/version
```

*Example 1 (which fails the test):*

```
  "tracking": {
    // ...
    "revision_history": [
      {
        "date": "2026-11-01T00:00:00Z",
        "number": "1",
        "summary": "Initial version."
      },
      {
        "date": "2026-12-16T00:00:00Z",
        "number": "2",
        "summary": "Dates corrected."
      }
    ],
    // ...
    "version": "1"
  }
```

> The latest version in the revision history is `2`, but the document states the version `1`.
