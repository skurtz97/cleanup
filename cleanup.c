/**
 * @file cleanup.c
 * @author Sean Kurtz (seankurtz75@gmail.com)
 * @brief Cleans up the users `~/tmp` (if it exists) and all files the
 *        user has created in `/tmp` that need cleaning. This program
 *        should probably be run after anytime you have an agent probing
 *        for vulns or doing other stuff like that...even if you give
 *        them pretty explicit direction not to use /tmp or fill it up,
 *        all the frontier models seem to ignore in some cases or forget.
 */

#include <stdio.h>
#include <stdlib.h>
#include <string.h>

static constexpr usage_text[] =
    "usage: cleanup [--delete]\n"
    "\n"
    "Remove files owned by the current user under /tmp and $HOME/tmp.\n"
    "The default is a dry run: print what would be removed.\n"
    "\n"
    "   --delete    remove the files and don't dry run"
    "   --help      show this text\n"