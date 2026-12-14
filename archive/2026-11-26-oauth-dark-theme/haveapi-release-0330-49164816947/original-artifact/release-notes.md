# Sun Dec 13 2026 - version 0.33.0

## Ruby server

- OAuth providers can opt in to returning the browser theme after successful
  sign-in. Providers and clients that use the existing flow keep the same response.
- The API documentation keeps its selected theme through sign-in and account
  switching. Cancellation, invalid callbacks and failed exchanges keep the theme
  selected when sign-in started. Auto follows the device preference.

## Go client generator

- Generate global response metadata declared by actions, including non-blocking
  actions and responses that contain only metadata.

## Development tooling

- Update the Python Ruff pin alongside Nixpkgs and check Python formatting and
  lint before committing the new lock.
