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

# blank-only (tiny icons skip the guides copy)
only () {
  blank "$1" "$2" "$3"
}

# guides_circle <name> <W> <H> <safeDiameter> <caption>
# Square canvas; draws a cyan CIRCLE safe zone (for adaptive/maskable/highlight
# icons whose visible area is circular) + magenta center cross.
guides_circle () {
  local name="$1" w="$2" h="$3" d="$4" cap="$5"
  local out="$OUT/${name}_${w}x${h}_guides.png"
  local cx=$((w/2)) cy=$((h/2)) r=$(( d/2 ))
  local ex=$((cx + r))
  local fs=$((w/45)); [ $fs -lt 16 ] && fs=16; [ $fs -gt 48 ] && fs=48
  local draw=""
  draw+="stroke-width 2 stroke #00000066 fill none rectangle 1,1 $((w-2)),$((h-2)) "
  draw+="stroke #ff00ff stroke-width 1 line $cx,0 $cx,$h line 0,$cy $w,$cy "
  draw+="stroke #00c8ff stroke-width 4 fill none circle $cx,$cy $ex,$cy "
  magick -size "${w}x${h}" xc:'rgba(40,40,48,0.85)' \
    -fill '#202028' -draw "rectangle 0,0 $w,$h" \
    -stroke none -fill none -draw "$draw" \
    -font "$FONT" -pointsize "$fs" -fill '#ffffff' -gravity north \
      -annotate +0+$((h/12)) "$cap" \
    "$out"
}

# guides_box_circle <name> <W> <H> <safeW> <safeH> <safeDiameter> <caption>
# Draws BOTH a rectangular safe box AND a circle (maskable: 80% box + 40%r circle).
guides_box_circle () {
  local name="$1" w="$2" h="$3" sw="$4" sh="$5" d="$6" cap="$7"
  local out="$OUT/${name}_${w}x${h}_guides.png"
  local cx=$((w/2)) cy=$((h/2)) r=$(( d/2 ))
  local ex=$((cx + r))
  local x0=$(( (w - sw)/2 )) y0=$(( (h - sh)/2 ))
  local x1=$(( x0 + sw )) y1=$(( y0 + sh ))
  local fs=$((w/45)); [ $fs -lt 16 ] && fs=16; [ $fs -gt 48 ] && fs=48
  local draw=""
  draw+="stroke-width 2 stroke #00000066 fill none rectangle 1,1 $((w-2)),$((h-2)) "
  draw+="stroke #ff00ff stroke-width 1 line $cx,0 $cx,$h line 0,$cy $w,$cy "
  draw+="stroke #00c8ff stroke-width 4 fill none rectangle $x0,$y0 $x1,$y1 "
  draw+="stroke #00c8ff stroke-width 4 fill none circle $cx,$cy $ex,$cy "
  magick -size "${w}x${h}" xc:'rgba(40,40,48,0.85)' \
    -fill '#202028' -draw "rectangle 0,0 $w,$h" \
    -stroke none -fill none -draw "$draw" \
    -font "$FONT" -pointsize "$fs" -fill '#ffffff' -gravity north \
      -annotate +0+$((h/12)) "$cap" \
    "$out"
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

# ===========================================================================
# APP ICONS & FAVICONS (added 2026-06-10)
# ===========================================================================

# ---- Favicon set (tiny = blank only, no guides) ----
only favicon 16 16
only favicon 32 32
only favicon 48 48
only favicon 64 64
only favicon 96 96
both favicon 128 128 102 102 "FAVICON  128x128  (1:1)\nKeep mark inside ~80% safe box\nfavicon.ico = multi-res 16/32/48"
both favicon 256 256 204 204 "FAVICON  256x256  (1:1)\nHigh-DPI tab/taskbar\nMaster favicon-master 512 also present"

# ---- Apple / iOS ----
only apple-touch-icon 120 120
only apple-touch-icon 152 152
only apple-touch-icon 167 167
both apple-touch-icon 180 180 162 162 "APPLE TOUCH ICON  180x180  (iOS home @3x)\nNO transparency, NO rounded corners (iOS masks)\nAlso ship 120 (@2x) 152 (iPad) 167 (iPad Pro)"
both ios-appstore-icon 1024 1024 1024 1024 "iOS APP STORE ICON  1024x1024  (1:1)\nFlat, OPAQUE, no alpha, no rounded corners\nAlso the layered app-icon source (Xcode 15+)"

# ---- iOS launch / splash (representative set) ----
both ios-splash 1170 2532 1050 2280 "iOS LAUNCH SCREEN  1170x2532\niPhone 12/13/14 (@3x)\nKeep logo center; status bar top, home bar bottom"
both ios-splash 1284 2778 1160 2500 "iOS LAUNCH SCREEN  1284x2778\niPhone 12/13/14 Plus & Pro Max\nKeep logo center"
both ios-splash 1290 2796 1170 2520 "iOS LAUNCH SCREEN  1290x2796\niPhone 14 Pro Max / 15 Pro Max\nKeep logo center"

# ---- Android / PWA ----
only android-launcher 48 48
only android-launcher 72 72
only android-launcher 96 96
both android-launcher 144 144 130 130 "ANDROID LAUNCHER  144x144  (xxhdpi)"
both android-launcher 192 192 154 192 "ANDROID / PWA ICON  192x192  (manifest 'any')\nSafe ~80% (154); pair with maskable variant"
both pwa-icon 512 512 410 410 "PWA ICON  512x512  (manifest 'any')\nMin manifest pair = 192 + 512\nUse separate file for maskable"
# Adaptive icon: 108dp source @ 4px/dp = 432; visible 72dp(288); safe 66dp(264) circle
guides_circle android-adaptive 432 432 264 "ANDROID ADAPTIVE ICON  432x432  (108dp source)\nVisible window = 72dp(288px); SAFE = 66dp(264px) circle\nOuter 18dp on each side may be masked off"
blank android-adaptive 432 432
# Maskable: 80% box (410) + center circle radius 40% (d=410)
guides_box_circle maskable-icon 512 512 410 410 410 "MASKABLE ICON  512x512  (manifest 'maskable')\nSafe zone = inner 80% (410 box) AND 40%r circle\nBackground must extend full-bleed to edges"
blank maskable-icon 512 512

# ---- Google Play ----
both play-store-icon 512 512 462 462 "GOOGLE PLAY STORE ICON  512x512  (1:1)\n32-bit PNG; Google applies its own mask/shadow\nKeep mark inside ~90%"
both play-feature-graphic 1024 500 880 380 "GOOGLE PLAY FEATURE GRAPHIC  1024x500\nMANDATORY store-listing banner; 24-bit PNG/JPG no alpha\nApp title may overlay center on some surfaces"

# ---- Windows tiles (mstile / browserconfig) ----
only mstile 70 70
both mstile 150 150 135 135 "WINDOWS TILE  150x150  (square150x150logo)\nLegacy Win8.1/IE11 tile; browserconfig.xml"
both mstile-wide 310 150 280 135 "WINDOWS WIDE TILE  310x150  (wide310x150logo)\nLegacy; logo left, name area right"
both mstile 310 310 280 280 "WINDOWS LARGE TILE  310x310  (square310x310logo)\nLegacy Win8.1 large tile"

# ---- Safari pinned tab (monochrome SVG note) ----
both safari-pinned-tab-master 512 512 410 410 "SAFARI PINNED-TAB MASTER  512x512\nReal asset = a MONOCHROME SVG (single solid color).\nUse this only to draft the silhouette, then export SVG."

# ===========================================================================
# OTHER COMMONLY-NEEDED CANVASES (added 2026-06-10)
# ===========================================================================

both podcast-cover 3000 3000 2700 2700 "PODCAST COVER ART  3000x3000  (1:1)\nApple/Spotify/YouTube Music universal; min 1400\nApple needs <512KB -> export JPEG 80-90%, no transparency"
guides_circle instagram-highlight-cover 1080 1080 620 "INSTAGRAM HIGHLIGHT COVER  1080x1080\nOnly the CENTER circle (~620px) shows in the highlight ring\nKeep icon/logo inside the circle"
blank instagram-highlight-cover 1080 1080
both zoom-virtual-background 1920 1080 1740 940 "ZOOM / TEAMS VIRTUAL BACKGROUND  1920x1080  (16:9)\nMatches webcam res; you appear center-frame\nKeep branding off-center (you cover the middle)"
both twitch-offline-banner 1920 1080 1740 940 "TWITCH OFFLINE BANNER / VIDEO  1920x1080  (16:9)\nShown when stream is offline; DISTINCT from 1200x480 profile banner\nKeep key art clear of player controls (bottom)"

echo "DONE"
