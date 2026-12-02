#!/usr/bin/env bash
set -euo pipefail

KEYS=(KeyRepeat InitialKeyRepeat ApplePressAndHoldEnabled NSAutomaticCapitalizationEnabled NSAutomaticPeriodSubstitutionEnabled NSAutomaticSpellingCorrectionEnabled NSAutomaticQuoteSubstitutionEnabled NSAutomaticDashSubstitutionEnabled)

if [ "${1:-}" = "--undo" ]; then
  for k in "${KEYS[@]}"; do defaults delete -g "$k" 2>/dev/null || true; done
  echo "Restored macOS defaults. Log out and back in to apply."
  exit 0
fi

defaults write -g KeyRepeat -int 2
defaults write -g InitialKeyRepeat -int 15
defaults write -g ApplePressAndHoldEnabled -bool false
defaults write -g NSAutomaticCapitalizationEnabled -bool false
defaults write -g NSAutomaticPeriodSubstitutionEnabled -bool false
defaults write -g NSAutomaticSpellingCorrectionEnabled -bool false
defaults write -g NSAutomaticQuoteSubstitutionEnabled -bool false
defaults write -g NSAutomaticDashSubstitutionEnabled -bool false
echo "Applied. Log out and back in to apply. Undo: $0 --undo"
