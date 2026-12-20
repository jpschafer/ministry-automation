#!/bin/zsh
# Sends the Keychain's Facebook user token to the Sexton container on Unraid now.
# Use it after renewing away from home, or if the container was rebuilt.

set -uo pipefail
DIR=${0:A:h}
source "$DIR/lib.sh"

token=$(kc_get user_token)
[[ -n $token ]] || { print "No token in Keychain; run renew.command first."; exit 1; }
print "Updating the Sexton container on $SEXTON_SSH..."
if push_user_token "$token"; then
  /usr/bin/security delete-generic-password -s $KC_SERVICE -a pending_push >/dev/null 2>&1
  print "Done."
else
  print "Failed (see above). Is this Mac on the server's network, with ssh keys set up?"
  exit 1
fi
