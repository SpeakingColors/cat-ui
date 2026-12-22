#!/bin/sh
# Look check for a plugin repo. Run before any release: sh audit_ui.sh /path/to/repo   (exit 1 = something to fix)
# Finds hand drawn wood instead of the cat-ui walnut, and plain JUCE windows or parameter lists that must never ship.
r="${1:-.}"; bad=0
find_in() { grep -rnE "$1" --include=*.cpp --include=*.h "$r" 2>/dev/null | grep -vE '/(third_party|JUCE|build|_deps|tests)/|WoodData.h' ; }
w=$(find_in '0x(ff)?(3d2210|5B3A22|2A1B0F)' | cut -c1-160)
[ -n "$w" ] && { echo "OLD WOOD? use catui::drawWoodCheeks:"; echo "$w"; bad=1; }
find_in 'drawWoodCheeks|catui::drawWood|woodleft_jpg|wood_left_jpg|CatFrame' >/dev/null || { echo "NO WALNUT FOUND in the source (check that the wood is not baked into an image)"; bad=1; }
l=$(find_in 'GenericAudioProcessorEditor|class ParamRow|juce::DialogWindow::LaunchOptions' | cut -c1-160)
[ -n "$l" ] && { echo "PLAIN WINDOW OR PARAMETER LIST: draw it inside the plugin window in the plugin's own look:"; echo "$l"; bad=1; }
[ $bad = 0 ] && echo "look check passed"; exit $bad
