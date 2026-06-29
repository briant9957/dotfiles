# iTerm2

This directory stores iTerm2 Dynamic Profiles.

Dynamic Profiles live in:

```text
~/Library/Application Support/iTerm2/DynamicProfiles
```

iTerm2 reloads files in that directory while it is running. Keep profile files focused on portable profile behavior such as font, colors, cursor, scrollback, and terminal behavior. Avoid storing secrets or machine-specific paths.

Use JSON for profile files so diffs stay readable.

## Theme

The default managed profile uses One Dark-style colors with stock macOS-safe fonts. Optional theme notes live in `themes/README.md`.
