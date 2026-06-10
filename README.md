# C:\templates - Blank Canvas Template Library

Reusable, correctly-sized BLANK CANVAS templates for common graphic assets (OG
cards, banners, favicons, social posts). These are NOT website templates.

## How to use
Copy the blank `<name>_<WxH>.png` (transparent, exact dimensions), design your
asset on it, export. Open the matching `<name>_<WxH>_guides.png` alongside to see
the safe-zone box, center cross-lines, and spec caption. Never design on the
`_guides` copy - it is reference only.

Guide overlay legend: magenta lines = center cross. Cyan rectangle = safe zone
(keep text/logos/faces inside it). Caption = asset, dimensions, safe zone, notes.

Regenerate everything with: `bash gen-templates.sh`

## Spec sheet (verified 2026-06-10)

| Asset | Platform | Dimensions (WxH) | Aspect | Safe zone | Notes | Source |
|---|---|---|---|---|---|---|
| Open Graph image | OG (FB/LinkedIn/Slack/Discord) | 1200x630 | 1.91:1 | 1080x600 center | Universal share card; keep text 60-80px from edges; <1MB ideal | https://www.krumzi.com/blog/open-graph-image-sizes-for-social-media-the-complete-2026-guide |
| Summary large image card | X / Twitter | 1200x628 | 1.91:1 | ~1200x600 center | min ratio 1.91:1; X also accepts 1200x675 | https://influencermarketinghub.com/twitter-image-size/ |
| In-stream image | X / Twitter | 1600x900 | 16:9 | ~1456x819 center | FLAG: X guides most often cite 1200x675 for in-stream; 1600x900 is the same 16:9 at higher res | https://www.tweetarchivist.com/twitter-image-size-guide |
| Profile header/banner | X / Twitter | 1500x500 | 3:1 | ~1380x380 center | avatar overlaps lower-left; keep text out of bottom-left | https://opentweet.io/tools/twitter-header-size |
| Favicon master | Web | 512x512 | 1:1 | mark inside ~80% | Derive: 16/32/48 (.ico), 180 (apple-touch), 192 & 512 (PWA manifest) | https://favicon.io/tutorials/favicon-sizes/ |
| Channel banner | YouTube | 2560x1440 | 16:9 | 1546x423 TV-safe center | safe box = visible on ALL devices; min upload 2048x1152; max 6MB | https://kreatli.com/guides/youtube-banner-resizer |
| Thumbnail | YouTube | 1280x720 | 16:9 | ~1180x620 | keep text clear of lower-right (duration stamp); min width 640 | https://snappa.com/blog/youtube-channel-art-size/ |
| Profile banner | Discord | 600x240 | 5:2 | ~540x200 | Nitro only; per-server variant = 680x240; top sits behind avatar+name | https://moda.app/resources/sizes/discord-banner |
| Server banner | Discord | 960x540 | 16:9 | ~880x480 | Boost Lvl 2; upload 1920x1080 for sharpness; name overlays top-left | https://www.krumzi.com/size-guide/discord-banner-size |
| Invite splash | Discord | 1920x1080 | 16:9 | ~1760x980 | Boost Lvl 1; heavy UI overlay left+bottom; keep focal point center | https://www.krumzi.com/size-guide/discord-banner-size |
| Page cover | Facebook | 820x312 | ~2.63:1 | 640x312 center | Mobile shows 640x360 (sides cropped); safe zone = central 640x312 | https://snappa.com/blog/facebook-cover-photo-size/ |
| Profile picture | Facebook | 170x170 | 1:1 | n/a (circle crop) | Upload 800x800+; desktop displays 170, mobile 128; circular | https://www.socialez.com/blog/facebook-image-sizes/ |
| Shared / OG link image | Facebook | 1200x630 | 1.91:1 | 1080x600 center | same as OG; max 8MB | https://snappa.com/blog/facebook-cover-photo-size/ |
| Personal background banner | LinkedIn | 1584x396 | 4:1 | ~1404x320 | avatar overlaps lower-left; keep text out of bottom-left; max 8MB | https://postfa.st/sizes/linkedin/cover |
| Company page cover | LinkedIn | 1128x191 | ~5.9:1 | ~1008x150 | logo box overlaps lower-left; very short canvas | https://www.linkedin.com/help/linkedin/answer/a563309/image-specifications-for-your-linkedin-pages-and-career-pages |
| Post image | LinkedIn | 1200x627 | 1.91:1 | ~1080x540 | landscape; square 1080x1080 also valid | https://www.socialez.com/blog/linkedin-image-sizes/ |
| Square post | Instagram | 1080x1080 | 1:1 | ~980x980 | standard width is always 1080 | https://buffer.com/resources/instagram-image-size/ |
| Portrait post | Instagram | 1080x1350 | 4:5 | ~980x1250 | recommended feed default (most screen real estate) | https://buffer.com/resources/instagram-image-size/ |
| Story / Reel | Instagram | 1080x1920 | 9:16 | 1080x1330 center | avoid top 250px + bottom 340px (UI overlay) | https://buffer.com/resources/instagram-image-size/ |
| Profile banner | Twitch | 1200x480 | 5:2 | ~1080x400 | FLAG: 2026 spec is 1200x480; older guides say 1920x480. Offline screen is separate (1920x1080) | https://www.streamscheme.com/twitch-image-sizes/ |
| Video | TikTok | 1080x1920 | 9:16 | ~1080x1420 | right + bottom carry UI (caption/buttons); keep content center | https://postfa.st/sizes/tiktok/video |
| Pin | Pinterest | 1000x1500 | 2:3 | ~920x1420 | vertical; best-performing ratio; max 20MB | https://postfa.st/sizes/pinterest/pin |
| Header image | Email (HTML) | 600x200 | 3:1 | ~560x160 | 600px width = email industry standard; height 150-200px; keep <200KB | https://tabular.email/blog/email-template-size-width-and-height |

## Favicon derived set (from favicon-master_512x512.png)
Export these from the 512x512 master:

| Size | Purpose |
|---|---|
| 16x16 | Browser tab / bookmark (in favicon.ico) |
| 32x32 | Browser tab high-DPI / taskbar (in favicon.ico) |
| 48x48 | Windows site icon (in favicon.ico) |
| 180x180 | Apple touch icon (iOS home screen) |
| 192x192 | Android / PWA manifest |
| 512x512 | PWA manifest / splash (this master) |

Quick derive with ImageMagick:
```
magick favicon-master_512x512.png -resize 16x16   favicon-16.png
magick favicon-master_512x512.png -resize 32x32   favicon-32.png
magick favicon-master_512x512.png -resize 48x48   favicon-48.png
magick favicon-master_512x512.png -resize 180x180 apple-touch-icon.png
magick favicon-master_512x512.png -resize 192x192 icon-192.png
magick favicon-16.png favicon-32.png favicon-48.png favicon.ico
```

## Dimensions where 2026 spec differs from common assumption
- **X in-stream image**: prompt asked for ~1600x900; the figure X help/guides most
  commonly publish for in-stream is 1200x675 (same 16:9). 1600x900 is generated
  here as a higher-res equivalent. Flagged on the guide caption too.
- **X summary_large_image**: commonly stated as 1200x628 (1.91:1). Note that
  card validators have historically also accepted 800x418 minimum; 1200x628 is
  the current recommendation.
- **Twitch profile banner**: 2026 sources converge on 1200x480 (5:2). Older
  widely-circulated guides say 1920x480. The separate offline/video banner is
  1920x1080 - do not confuse the two.
- **Facebook cover**: 820x312 desktop but mobile renders 640x360 and crops the
  sides, so the true cross-device safe zone is the central 640x312.

## Inventory
23 asset types x 2 files (blank + guides) = 46 PNGs, plus this README and the
generator script.
