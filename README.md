# beryllium-ci

Image builds of Sailfish OS for the Xiaomi Poco F1 (beryllium), in the form
the [sailfishos-porters-ci](https://gitlab.com/groups/sailfishos-porters-ci)
projects use: a kickstart, an environment file and `run-mic.sh`, run in the
`coderus/sailfishos-platform-sdk-base` container.

The adaptation packages come from the package repository named in the
kickstart, https://sailfish-on-beryllium.github.io/repo/ (built from the
sources in [sailfish-on-beryllium](https://github.com/sailfish-on-beryllium),
see droid-config-beryllium's README). This repository builds no packages.

| File | Purpose |
|---|---|
| `Jolla-@RELEASE@-beryllium-@ARCH@.ks` | the kickstart droid-config-beryllium generates; it names the package repository as `adaptation-community` |
| `beryllium.env` | device, architecture and release |
| `run-mic.sh` | `mic create loop` with the release as a token, as droid-hal-device builds this device |
| `.gitlab-ci.yml` | GitLab CI, as in sailfishos-porters-ci |
| `.github/workflows/image.yml` | the same build on GitHub Actions (self-hosted runner) |

## Building

- Tag `<release>-<n>`, for example `5.1.0.11-1`: builds that release and
  publishes the zip as a release.
- By hand: Actions, `image`, Run workflow, with the release.
- Locally, in the Platform SDK or the container:

      . ./beryllium.env
      RELEASE=5.1.0.11 ./run-mic.sh

The result is in `sfe-beryllium-<release>-<date>/`; flash it as droid-config-beryllium's
INSTALL.md describes.

The zip is named `Sailfish_OS--<date>-<release>-beryllium-<version>.zip`. The
double dash is expected: `EXTRA_NAME` starts with a dash, as in HADK (`-my1`)
and sailfishos-porters-ci (`-devel-<date>`), and the kickstart's pack script,
the same as Jolla's (droid-config-sony-lena), adds one after it.

## When the kickstart changes

The kickstart is a copy of the one droid-config-beryllium generates. After a
change of its kickstart or ssu files, take the new one from a build
(`hybris/droid-configs/installroot/usr/share/kickstarts/`).
Then remove the two `90_*` blocks, `90_accept_unsigned_packages` and
`90_zypper_skip_check_access_deleted`. The Platform SDK adds these snippets to
the build target (`/usr/share/ssu/kickstart/post/`, owned by no package); they
are build-host settings, and the sailfishos-porters-ci kickstarts do not have
them. The second one edits `/etc/zypp/zypper.conf`, which the image does not
have, since zypper is not in it: mic stops with "Failed to execute %pre script".
