# Releasing

A release is built and published by the
[Release workflow](.github/workflows/release.yml) when a tag named
`release-YYYYMMDD` is pushed. The date is the version; there are no version
numbers.

## Before you start

- Everything that goes into the release is merged into `main`.
- Changes to the installer itself were tested on hardware (Green, Yellow).
- You have write access to the repository, to push the tag.

## Steps

The example releases on 8 December 2026.

1. Update `main`:

   ```sh
   git switch main
   git pull --ff-only
   ```

2. Tag the tip of `main` with today's date and push the tag. Use an
   annotated tag:

   ```sh
   git tag -a release-20261208 -m "Release 20261208"
   git push origin release-20261208
   ```

3. Follow the Release workflow under **Actions**. Both installers are built
   from scratch, which takes a little over two hours.

4. Check the release **Build 20261208** on the Releases page:

   | File | What it is for |
   |---|---|
   | `green_installer-20261208.img.xz` | Green: installs the full image (Home Assistant Core preinstalled) |
   | `green_installer_minimal-20261208.img.xz` | Green: installs the regular image, for refurbished units |
   | `yellow_installer-20261208.img.xz` | Yellow (CM4): installs the full image |

   The notes are generated from the pull requests merged since the last
   release. Edit them if users need to know more, for example when an image
   behaves differently.

## After the release

The Home Assistant installer does not use the latest release. It downloads
the images pinned in
[`crates/hai-core/src/hardware_installer.rs`](https://github.com/home-assistant/installer/blob/main/crates/hai-core/src/hardware_installer.rs)
of `home-assistant/installer`. To ship the new images, open a pull request
there that updates `download_url`, `size`, `digest` and `extracted_size` for
each board. To get the values:

```sh
gh release download release-20261208 --repo NabuCasa/buildroot-installer --dir release-20261208
cd release-20261208
for f in *.img.xz; do
	echo "$f size: $(stat -c %s "$f"), digest: \"sha256:$(sha256sum "$f" | cut -d' ' -f1)\", extracted_size: $(xz -dc "$f" | wc -c)"
done
```

If `green_installer_minimal` changed, tell the resellers who refurbish Green
units which file to use.

## If something goes wrong

- **The workflow fails before the release is created.** Fix the problem in a
  pull request to `main`, then delete the tag and tag again:

  ```sh
  git push origin --delete release-20261208
  git tag -d release-20261208
  ```

- **A published release is broken.** Publish a new release with the fix
  instead of replacing the files of the broken one. Never delete a release
  that `home-assistant/installer` points to: installs would fail to download
  their image.

Releases tagged `green-installer-*`, `yellow-installer-*` and
`yellow-tester-*` come from the old per-board branches and were made by hand.
