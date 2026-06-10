#!/usr/bin/env bash
# Generate blank-canvas + guides templates for common graphic assets.
# Each asset: <name>_<WxH>.png (transparent blank) + <name>_<WxH>_guides.png.
# Guides drawn ONLY on the _guides copy. ASCII-only. Run from any cwd.
set -e
OUT="C:/templates"
FONT="DejaVu-Sans"

# blank <name> <W> <H>
blank () {
  local name="$1" w="$2" h="$3"
  magick -size "${w}x${h}" xc:none "$OUT/${name}_${w}x${h}.png"
}

# guides <name> <W> <H> <safeW> <safeH> <caption>
# safeW/safeH = centered safe-zone box (0 0 = no inner safe box, full frame)
guides () {
  local name="$1" w="$2" h="$3" sw="$4" sh="$5" cap="$6"
  local out="$OUT/${name}_${w}x${h}_guides.png"
  local cx=$((w/2)) cy=$((h/2))
  # caption font size scales with canvas, clamped
  local fs=$((w/45)); [ $fs -lt 16 ] && fs=16; [ $fs -gt 48 ] && fs=48
  # build draw ops
  local draw=""
  # full-frame border (1px inset)
  draw+="stroke-width 2 stroke #00000066 fill none rectangle 1,1 $((w-2)),$((h-2)) "
  # center cross-lines
  draw+="stroke #ff00ff stroke-width 1 line $cx,0 $cx,$h line 0,$cy $w,$cy "
  # safe-zone box (cyan, dashed look via solid for reliability)
  if [ "$sw" -gt 0 ] && [ "$sh" -gt 0 ]; then
    local x0=$(( (w - sw)/2 )) y0=$(( (h - sh)/2 ))
    local x1=$(( x0 + sw )) y1=$(( y0 + sh ))
    draw+="stroke #00c8ff stroke-width 4 fill none rectangle $x0,$y0 $x1,$y1 "
  fi
  magick -size "${w}x${h}" xc:'rgba(40,40,48,0.85)' \
    -fill '#202028' -draw "rectangle 0,0 $w,$h" \
    -stroke none -fill none -draw "$draw" \
    -font "$FONT" -pointsize "$fs" -fill '#ffffff' -gravity north \
      -annotate +0+$((h/12)) "$cap" \
    "$out"
}

# both <name> <W> <H> <safeW> <safeH> <caption>
both () {
  blank "$1" "$2" "$3"
  guides "$1" "$2" "$3" "$4" "$5" "$6"
}

# ---- Open Graph ----
both og-card 1200 630 1080 600 "OPEN GRAPH  1200x630  (1.91:1)\nSafe zone 1080x600 (center)\nKeep text/logo 60-80px from edges"

# ---- X / Twitter ----
both x-summary-large 1200 628 1200 600 "X SUMMARY_LARGE_IMAGE  1200x628  (1.91:1)\nSafe zone ~1200x600\nMin ratio 1.91:1"
both x-instream 1600 900 1456 819 "X IN-STREAM IMAGE  1600x900  (16:9)\nNOTE: X also commonly cites 1200x675\nKeep content within center"
both x-header 1500 500 1380 380 "X / TWITTER HEADER  1500x500  (3:1)\nAvatar overlaps lower-left\nKeep text clear of bottom-left"

# ---- Favicon ----
both favicon-master 512 512 416 416 "FAVICON MASTER  512x512  (1:1)\nDerive: 16/32/48 (.ico) 180 192 512\nKeep mark inside ~80% safe box"

# ---- YouTube ----
both youtube-banner 2560 1440 1546 423 "YOUTUBE BANNER  2560x1440  (16:9)\nTV-SAFE center 1546x423 = visible all devices\nMin upload 2048x1152  Max 6MB"
both youtube-thumbnail 1280 720 1180 620 "YOUTUBE THUMBNAIL  1280x720  (16:9)\nKeep text clear of lower-right (duration stamp)\nMin width 640px"

# ---- Discord ----
both discord-profile-banner 600 240 540 200 "DISCORD PROFILE BANNER  600x240  (5:2)\nNitro only.  Per-server variant = 680x240\nTop ~1/3 sits behind avatar+name"
both discord-server-banner 960 540 880 480 "DISCORD SERVER BANNER  960x540  (16:9)\nBoost Lvl 2.  Upload 1920x1080 for sharpness\nName overlays top-left"
both discord-invite-splash 1920 1080 1760 980 "DISCORD INVITE SPLASH  1920x1080  (16:9)\nBoost Lvl 1.  Heavy UI overlay on left+bottom\nKeep focal point center"

# ---- Facebook ----
both facebook-cover 820 312 640 312 "FACEBOOK PAGE COVER  820x312  (desktop)\nMobile shows 640x360 (sides cropped)\nSafe zone center 640x312"
both facebook-profile 170 170 0 0 "FB PROFILE 170x170\nUpload 800x800+\nCircle crop"
both facebook-shared 1200 630 1080 600 "FACEBOOK SHARED / OG  1200x630  (1.91:1)\nSafe zone 1080x600\nMax 8MB"

# ---- LinkedIn ----
both linkedin-personal-banner 1584 396 1404 320 "LINKEDIN PERSONAL BANNER  1584x396  (4:1)\nAvatar overlaps lower-left on profile\nKeep text clear of bottom-left"
both linkedin-company-cover 1128 191 1008 150 "LINKEDIN COMPANY COVER  1128x191  (~6:1)\nLogo box overlaps lower-left\nVery short canvas"
both linkedin-post 1200 627 1080 540 "LINKEDIN POST IMAGE  1200x627  (1.91:1)\nLandscape.  Square 1080x1080 also valid\nMax 8MB"

# ---- Instagram ----
both instagram-square 1080 1080 980 980 "INSTAGRAM SQUARE  1080x1080  (1:1)"
both instagram-portrait 1080 1350 980 1250 "INSTAGRAM PORTRAIT  1080x1350  (4:5)\nRecommended feed default (most screen)"
both instagram-story 1080 1920 1080 1330 "INSTAGRAM STORY / REEL  1080x1920  (9:16)\nSafe zone center 1080x1330\nAvoid top 250px + bottom 340px (UI)"

# ---- Extras ----
both twitch-profile-banner 1200 480 1080 400 "TWITCH PROFILE BANNER  1200x480  (5:2)\nNOTE 2026 spec; older guides say 1920x480\nOffline screen separate = 1920x1080"
both tiktok-video 1080 1920 1080 1420 "TIKTOK VIDEO  1080x1920  (9:16)\nRight + bottom carry UI (caption/buttons)\nKeep content center-safe"
both pinterest-pin 1000 1500 920 1420 "PINTEREST PIN  1000x1500  (2:3)\nVertical; best-performing ratio"
both email-header 600 200 560 160 "EMAIL HEADER  600x200  (3:1)\nWidth 600px = email standard\nHeight 150-200px; keep <200KB"

echo "DONE"
