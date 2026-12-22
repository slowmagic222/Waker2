# wwcam22 AppImage = v65 (nm: ph_run_*), sha256 88a439f15f77d16163b7bba621daf7c80a9b535bd5410d01098b1936d2268eb6. Copy to the Deck 1tb/phantom/ when Dillon says so.

# v65 = v64 + your height rule: a polygon whose HIGHEST corner (all corners) is under Link's feet + 0.2 is kept whole (bit 10). Fire temple slab sides over lava should stay. Recheck Fire temple yaw 0/45/315, then town/island/house/Ocean King/NPC as v64. Door frame: if still kept, say whether its posts are within 2u of Link (the character rule) - later.

# v64 = v63 + Dillon on wwcam21 (Deck): "flat line under the character whenever the circle shows" and "NPCs should not disappear at any time". (1) Feet line now applies ONLY to ground polys (|n.up| >= 0.5: attr bit 9 -> GL vtxattr bit 13); walls/posts/roofs/trees cleared by the full round circle. Strict floor keep dropped. (2) CHARACTERS KEPT: ph_run_matrix in UpdateClipMatrix: a run of matrices within 2u of the run's first, >=4 with differing rotation (sum |dR| >= 0x200 Q12) = a jointed model -> all its polys (also those before the 4th joint, back-marked) get bit 10 = never cleared. Link's model-place keep stays. Check: no flat line under Link (town roof, island door low, Fire temple); NPC between camera and Link in town stays whole (walk Link past one / turn so one is in front); enemies; ground no holes; island door frame now cleared?; WATCH that map walls/houses are NOT kept as "characters" (Fire temple walls, town houses clear as in v63).

# wwcam21 AppImage = v63 (nm: ph_link_game present), sha256 460979c11416b7d5b39769300f73f28d8dd7a15effce2f34415f67e7316427f9. Copy to the Deck /run/media/deck/1tb/phantom/ when Dillon says so. Known: island door frame stays inside the circle (Link-model keep catches it), later.

# v63 = v62 + your v60-local idea: Link kept by his MODEL's place (PosMatrix translation, game view, within 1.2u of his middle in the game view: ph_link_game), the corner test dropped. Floor rule stays strict (|n.up| >= 0.95, every corner under feet + 0.3). Should match your local block; full check: house yaw 225, island doorway, town, Fire temple, Ocean King, minimap opacity. If clean: tell Dillon it's ready for a Deck build.

# v62 = v61 (Link kept: polys wholly within 1.3u of his middle) + your v60 finding: floor marking strict, |n.up| >= 0.95 AND every corner under Link's feet + 0.3 (was 0.7 and his height: Fire temple corridor walls were kept). Feet line kept. Rerun the five places + opacity; watch the Fire temple walls (cleared?) and Link never cut (the new 1.3u keep could also keep small wall bits right at him - report if so).

# v61 = v60 + Dillon (watching v60): "the character himself is getting culled". Now a polygon with EVERY corner within 1.3u of Link's middle (feet+0.6: Link, his sword/shield, Ciela) is marked kept (attr bit 10) like floors; gap back to 0.6u. Check Link is never cut at any yaw/height (esp. low behind him, walking toward the camera, sword out), and the v60 list.

# v60 = v59 (radius 1.3x + 0.08, round, gap 0.4u) + your v58c feet line (ph_bubble[6], uPhBubbleZ vec3: clear only above Link's feet on the picture) + (1) FLOORS KEPT per polygon too: a polygon facing up (|n.up|>=0.7) and not wholly 0.9u over Link's middle gets attr bit 10 (GPU3D), passed to the GL vertex attr, and the circle skips it (ground, floors, stairs ahead of him stay even above the feet line). (2) WALL TOPS: indoors (ph_view_dark) ph_cutaway=2 cuts only flat polys wholly 1.6u over Link that separate camera and Link (Ocean King tall wall tops when the camera is above them). (3) Circle centred on his chest (feet+0.9). (4) DECOR BACKS: indoors ph_view_both_sides=2: a triangle with all edges <1.5u drawn both sides (mailbox, crates, tables), big room walls one-sided as before. No darkening of back sides yet (your step 1 idea: next if they look like bright mirrors). (5) Display menu "Minimap opacity" 100/80/60/40% (settings.ini minimap_opacity), corner and Single minimaps, PH and ST. Apply on clean 1d26c80 + ww-camera-v60.diff. Check: Fire temple yaw 90/270 legs, Ocean King 121-frame turn (wall tops), town/island ground no holes, house decor from behind yaw 90/270, minimap at 60%.

# v59 = v58 + Dillon (watching v58): circle BIGGER (radius 1.3x Link's screen height + 0.08 of the picture, was 0.75x + 0.04), ROUND (no oval), solid to 80% of the radius, and everything nearer the camera than 0.4u before Link's middle is cleared (was 1u). Apply on clean 1d26c80 + ww-camera-v59.diff. Same spots as v58. Report anything still drawn inside the circle in front of Link (what it is: wall, roof, tree, sprite, 2D layer) - Dillon: "everything can be seen through if circle is there".

# v58 = BACK TO v50 (wwcam18 camera; v51-v57 section cut dropped, Dillon chose it) + (1) SEE-THROUGH CIRCLE: in the OpenGL 3D renderer (3DRenderFS uPhBubble/uPhBubbleZ, set in UseRenderShader), pixels nearer the camera than 1 unit in front of Link's middle, inside an oval round Link (radius 0.75x his height on screen + 0.04 of the picture), are discarded by a 4x4 ordered dither, solid at the middle, thinning to the edge. The polygon fade and cutaway are OFF (PH_FREECAM_BUBBLE=0 = old v50 fade/cutaway). Link's position from gPlayerPos (v56 fix), not the game look-at. (2) Yes/No: a letter whose middle sits on the scaled box sprites is scaled with them ("Sure" was drawn big above its box). Apply on a CLEAN 1d26c80 (git checkout 1d26c80 -- . or reset ww-camera-test, then git apply ww-camera-v58.diff). Needs the OpenGL renderer (the circle is GL only). Sheets: inside0 house, dng fire, tmpl2 Ocean King (also a talk if possible), wm12o town, d1 island tree + house, beach, 8 yaws each, low/mid/high. Expect: walls/trees between camera and Link show a dithered hole round Link, Link and the floor he stands on whole, nothing else vanishing, no half-transparent layers. Report the circle's size (too big/small), whether the floor near the camera gets holes, and any Yes/No box seen. NO AppImage until clean.

# v57 = v56 + whole-item hide only when the whole object lies within 4u past the cut plane (ph_sec_far) and <=400 polys. Dillon screenshot of v56 (Ocean King, talk): nearly all dungeon walls gone = map tiles hidden whole. Recheck Ocean King (also during a talk), Fire temple, island house roof. Also seen: Yes/No "Sure" drawn twice (once unscaled outside the bubble) - note if it reproduces.

# v56 = v55 + (1) ph_link_eye from gPlayerPos itself (was the look-at point, which in dungeons stays at the room edge: likely why Fire temple never cut); (2) WHOLE ITEMS: an object (PosMatrix place) whose origin is on the camera side of the cut and that got cut anywhere has ALL its walls/roofs hidden (degenerate) at flush, objects <=800 polys (Dillon: buildings, walls etc. act as one item). Recheck all v55 spots, esp. Fire temple 8 yaws and island house yaw 135/180/225 (torn roof). Watch: whole map tiles or floors vanishing.

# v55 = v54 + (1) plane 0.5u BEHIND Link middle (ph_section_margin -0.5): the doorway wall Link stands in is cut; (2) flat polys wholly 1.6u over Link (roofs, ceilings) cut with the walls; (3) Link-protect only small (edges<1.2u) pieces within 1.4u of his middle (was 2u/3u: kept wall bits near him); (4) indoor nearest 2.5u. Recheck: island/town doorway yaw 180 low, town roof yaw 180/225, house yaw 90/225, Ocean King turn, Fire temple. Watch for: Link himself or the wall right behind his back cut wrongly. NO AppImage until clean.

# v54 = v53 + section cut EVERYWHERE (indoor detection no longer needed), every upright polygon (PH_FREECAM_SECTION=2 default; =1 map-only as v52, =0 off), fade off. v52 Fire temple showed NO cut: check the log cut=N there (0 = it never fired; then try SECTION=2 vs 1). Sheets: Fire temple, house, island door yaw 225, outdoor tree yaw 135/180. Expect walls/trees between camera and Link cut on one vertical line ~0.8u in front of Link, floors kept. NO AppImage until clean.

# v53 = v52 + wall push-in indoors too (houses, dungeons, caves), nearest 2.0u indoors / 3.4u out; section cut stays where enclosed is detected. VERIFY ON SCREENSHOTS before any AppImage: inside0 house + dng fire + any cave/interior checkpoint, 8 yaws, camera low/mid/high; the camera should push in front of walls instead of sitting behind them; describe each sheet. Also report course/map/ctrl/clear from the new log line in each.

# v52 = v51 + SECTION CUT (enclosed only): upright map/scenery polys (PosMatrix rotation = game view) clipped by a vertical plane 0.8u in front of Link, camera side dropped (ph_section=1); old per-poly cutaway off; fade off when enclosed. Log adds cut=N course= map= clear=. wwcam20 = v52 sha e3d10e8b... Test inside0 house, dng fire, tmpl2: walls in front cut on one straight line, Link/actors whole, floors kept. Dillon: indoor detection fails in "any interior or cave": please also report course/map/ctrl/clear in those checkpoints.

# v51 = v50 + cutaway: small polys (edges <2u) skipped only if a corner is within 3u of Link (was: any small poly, and any poly with a corner within 2u). Dillon video IMG_0210 (sand dungeon, wwcam17): wall made of small column pieces stayed, filling the view. Check tmpl2 / dng fire at 8 yaws: near walls fully cut, Link not cut. wwcam19 = v51 sha ed07af90...

# v50 = v49 + hybrid: wall slide-in outdoors only (enclosed: cutaway), fade back on everywhere (trees fade), kWwWallLeast 3.4. wwcam18 AppImage = v50. Check: tree between camera and Link fades; house wall slides in, not closer than ~3.4u; indoors no slide-in.

# wwcam16 was a STALE binary (v42 code; the suite build does not rebuild runtime-ph). wwcam17 = v49, built in runtime-ph/runtime-st directly, nm shows set_away + 4-arg wall_clear. sha256 97fa68c0... Test v49 first, then copy wwcam17.

# v49 = v48 + doorway: a hit nearer than kWwWallLeast (2.6u) from the sweep start is ignored (no pull-in), and the fade comes on that frame instead. Check island house door yaw 135/180/225, beach, town. No AppImage yet: test first.

# v48 = v47 + at sea (away from field) g_applied zeroed too, so the angle hooks add no stale land turn (sea shake cause 2). Cause 1 (cards) only acts with the view fix on, which v45 forces off at sea. wwcam16 AppImage is now v48.

# v47 = v46 + pointer: with free cam on, no right-stick summon in field/talk/cutscene; auto-up on game screens only after 45 frames there. wwcam16 AppImage is now v47.

# v46 = v45 + sweep mask 0x41 at call_sp+8, hits in the first 0.6 units or under feet+0.8 skipped, least 2.6 units from the aim point. wwcam16 AppImage is now v46.

# v45 = v44 + view correction forced off away from the field (Dillon: at sea the ship shook when the camera turned; guess: the last land correction stayed on). wwcam16 AppImage is now v45, sha256 4a46bb83... If a sea checkpoint exists, check the ship holds steady while the view turns.

# v44 = v43 + no pointer in the field with free cam on (main.cpp: pin.needed only for an item held ready, no right-stick summon). wwcam16 AppImage is now v44, sha256 14669adb...; the v43 wall checks apply unchanged. Extra check: after a door/cutscene no square pointer appears and Link moves at once.

# v43 = v42 + wall sweep fixes (5th arg 0xFFFF, hits with normal.y > 0.6 skipped, sweep from Link head, least 2.2 units). Same checks; part 1 again first.

# v42 check (ww-camera-v42.diff, sha256 5c41c06d...)

Apply over 1d26c80 as before (git checkout the test branch, git apply ww-camera-v42.diff after resetting to 1d26c80), rebuild macOS PH, free camera on (PH_TEST_FREE_CAM=1).

1. Wall slide-in (new: the game's MapManager ball sweep 0x01FFBE78 called from the camera hook).
   - Outdoors (beach, wm12o town): walk Link against a house wall / cliff and swing the camera (rstick) so the wall is between camera and Link.
     Expect: camera moves in toward Link instead of anything fading; log line "wall=T/H" (T < 1 while in, H = hits since last log).
   - If H stays 0 everywhere, the call does nothing: report that. If the game crashes or stalls on the call, rerun with PH_FREECAM_WALLS=0 and report.
   - Open ground: wall= should stay 1.00 (no false hits from the ground when the camera is low; try rstick down).
   - Outdoors nothing fades now (PH_FREECAM_FADE=all brings the old fade back). Indoors/dungeons the cutaway stays.
2. Cutscene turn: any in-world cutscene (a door opening or an event on wm12o); hold rstick x. Expect the shot to turn round the game's look-at point; it resets when the cutscene ends.
3. Particles/rupees: log "faced=N" counts the new screen-facing/stood-up cards. Check smoke, torch flames, sparkles, rupees look upright at our low angle, and that no walls/houses/floor wrongly swing round (that would be a false match).
4. Choice highlight: a Yes/No question (house talk) at text_box_size 75 (PH_TEST_SINGLE): tap each choice inside the smaller bubble; the right one should highlight/answer.

Contact sheets as before; post a short report.
