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
| `Jolla-@RELEASE@-beryllium-@ARCH@.ks` | the kickstart droid-config-beryllium generates, with the package repository as `adaptation-community` |
| `beryllium.env` | device, architecture and release |
| `run-mic.sh` | `mic create fs` with the release as a token |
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

## When the kickstart changes

The kickstart is a copy. After a change of droid-config-beryllium's kickstart
files, take the new one from a build
(`hybris/droid-configs/installroot/usr/share/kickstarts/`) and put the
package repository line back in front of `adaptation-community-common`.
