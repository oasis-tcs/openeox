### End-of-Life Reached

For each statement, it MUST be tested that its end of life is later than the current release date of the document.
As the timestamps might use different timezones, the sorting MUST take timezones into account.
The test MUST be skipped if the end of life is `tba`.

The relevant path for this test is:

```
  /statements[]/core/end_of_life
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
        "end_of_life": "2026-06-30T23:59:59Z",
        // ...
      },
      // ...
    }
  ]
```

> The product had reached its end of life when the document was released.
> Such a statement is valid and useful, for example to list all products of a vendor that reached their End-of-Life.
