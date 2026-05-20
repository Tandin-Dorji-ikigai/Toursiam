# Update Domain Script

Use `scripts/update-domain.ps1` to change the site domain stored in `site-domain.txt` and replace matching absolute URLs in the static site files.

## Prerequisite

- Run the command from the repository root: `d:\Projects\Tour\Toursiam`
- Make sure `site-domain.txt` exists

## Command

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\update-domain.ps1 -Domain "https://example.com"
```

You can also pass the domain without `https://`:

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\update-domain.ps1 -Domain "example.com"
```

The script will normalize it to `https://example.com`.

## What the script updates

- `site-domain.txt`
- `robots.txt`
- `sitemap.xml`
- `index.html`
- `tour-packages.html`
- `tour-details.html`
- `bike-hiring.html`
- `booking.html`
- `homestays.html`
- `travel-info.html`
- `privacy-policy.html`
- `terms-of-service.html`
- `cookie-policy.html`
- `dragon-trail.html`
- `kingdom-in-full.html`
- `tigers-nest-retreat.html`

It replaces URLs based on the current value in `site-domain.txt`.

## Notes

- Trailing `/` is removed automatically
- If `-Domain` is omitted, the script keeps the current domain from `site-domain.txt`
- If `site-domain.txt` is missing, the script stops with `Missing site-domain.txt`

## Verify

After running the script:

```powershell
Get-Content .\site-domain.txt
rg -n "twhttours.com|example.com" .
```

Replace `example.com` with the new domain if needed.
