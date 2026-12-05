# Build status

The build runs directly on a GitHub-hosted Ubuntu VM (not inside a Docker job container). This allows live-build to mount /proc and /dev/pts inside its temporary chroot.

The runner installs Debian Trixie's official live-build 1:20250505+deb13u1 and debootstrap 1.0.141 packages from deb.debian.org, verifies their published SHA-256 checksums, and uses the Ubuntu host's mount-capable environment for the actual chroot build.

The workflow performs:
- shell syntax checks;
- Debian tool package version and checksum checks;
- live-build ISO generation;
- ISO file, El Torito, EFI loader and SHA-256 checks;
- upload of the ISO and verification reports as a workflow artifact.

An ISO is not considered delivered until the workflow is green and the artifact is present. A successful build does not prove that the image has been tested on the physical Toshiba laptop.


The live account `nebula` is created during the chroot build with a temporary password of `live`; LightDM is configured for automatic graphical login. This avoids relying only on first-boot live-config account creation. The password remains a public temporary live-session password, not a secure installed-user password.
