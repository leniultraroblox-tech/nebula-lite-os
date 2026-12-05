# Build status

The build is executed in a Debian 13 Trixie container on a GitHub-hosted runner. This deliberately matches the target distribution's live-build toolchain rather than using Ubuntu's older live-build package.

The workflow performs:
- shell syntax checks;
- an APT simulation to validate every requested package name and dependency;
- the live-build ISO generation;
- ISO file, El Torito, EFI loader and SHA-256 checks;
- upload of the ISO and verification reports as a workflow artifact.

An ISO is not considered delivered until the workflow is green and the artifact is present. A successful build does not prove that the image has been tested on the physical Toshiba laptop.
