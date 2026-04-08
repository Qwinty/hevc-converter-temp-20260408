# HEVC-converter

GitHub Actions template for converting transparent `.mov` files into:

- `*_Safari.mp4` - HEVC with alpha (`hvc1`) for Safari/iOS
- `*_Chrome.webm` - VP9 with alpha for Chrome/Edge/Firefox

## How to use

1. Create a new GitHub repository and copy these files into it.
2. Push the repository to GitHub.
3. Open **Settings -> Variables -> Actions** and add `OUTPUT_SIZE=1080x1080` if you want automatic resizing. Leave it unset to keep the original size.
4. Go to **Releases** and create a new release.
5. Attach one or more source `.mov` files to the release asset list.
6. Publish the release.
7. Wait for the workflow to finish, then download the generated files from either:
   - the same release assets
   - the workflow artifact

## Notes

- Public repositories are the cheapest option because GitHub-hosted Actions minutes are usually free there.
- Private repositories can incur macOS runner charges after the included quota for your plan.
- This workflow is designed for large input files, so it avoids committing videos into git history.
- The Safari encode uses `hevc_videotoolbox`, so it must run on `macos-latest`.

## Manual re-run

If you need to re-run conversion for an existing release:

1. Open **Actions**
2. Select **Convert transparent release assets**
3. Click **Run workflow**
4. Enter the release tag
