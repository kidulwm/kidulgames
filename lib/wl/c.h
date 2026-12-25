// SPDX-License-Identifier: GPL-3.0-or-later
// THE PRESENTER'S C SURFACE: a Wayland client and nothing else.
//
// Deliberately NO cairo here. The presenter owns the pixels (a wl_shm buffer); the app owns the
// drawing. Keeping cairo out of this translation unit is what lets one presenter serve the cabinet,
// the games and kfiles without either side having to agree on a *cairo_t's home module.
#define _FORTIFY_SOURCE 0
#include <wayland-client.h>
#include <xkbcommon/xkbcommon.h>
#include "wayland-xdg-shell-client-protocol.h"
#include <poll.h>
#include <time.h>
#include <string.h>
#include <unistd.h>
