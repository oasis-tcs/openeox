### Statement Updated after the Document

For each statement, it MUST be tested that its timestamp of last change is not later than the current release date of the document.
As the timestamps might use different timezones, the sorting MUST take timezones into account.

The relevant path for this test is:

```
  /statements[]/core/last_updated
```

*Example 1 (which fails the test):*

```
  "document": {
    // ...
    "tracking": {
      "current_release_date": "2026-12-16T00:00:00Z",
      // ...
    }
  },
  // ...
  "statements": [
    {
      "core": {
        // ...
        "last_updated": "2026-12-17T00:00:00Z"
      },
      // ...
    }
  ]
```

> The life cycle information was updated a day after the release of the document that contains it.
