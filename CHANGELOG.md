# Changelog

All notable changes to this project are documented in this file.
The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/) and the project adheres to
[Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Fixed

- Findings of an independent trial of the skills: `contract-drift` also takes `depends_on` pairs, compares authentication and lists routes missing from the specification; `infosec-readiness` cites the listed directory for missing things and may read `.env.example`; `client-discovery` cites `brok workspace export` for members; "outside systems" and "data that leaves the system" are defined; the README sets up the database member ([brok#262](https://github.com/brokspace/brok/issues/262)).

### Added

- `/fde`, `/client-discovery`, `/contract-drift` and `/infosec-readiness`, with a three-repository example and
  what it hides ([brok#262](https://github.com/brokspace/brok/issues/262)).
