Message-Id: <200402141706.i1EH6fpW012577@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Persistent devices using nodemgr with driver support
In-Reply-To: <20040214154934.GC594@phunnypharm.org>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Feb 14 09:10:02 2004
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: bcollins@debian.org
Cc: linux1394-devel@lists.sourceforge.net

On 14 Feb, Ben Collins wrote:
>>> I want to try to implement a way for device nodes to stay persistent
>>> after being disconnected, including ways for the drivers to support
>>> staying bound to such devices.
[...]
> I mean if you attach a disk, mount it, and
> then detach it, and reattach it, it will stay working.

This sounds like coming in handy for suspend & resume of the host
computer. Though maybe it wouldn't exactly be required for this
use-case. (And I did not check yet how well suspend & resume goes
along under kernel 2.6. Under 2.4 I have to unload the OHCI
driver before a suspend.)

>>> The nodes would still show up in sysfs, and we could add an
>>> attribute file called "destroy" so that users could force deleting
>>> of stale entries

This method should indeed suffice as a clean-up (instead of e.g.
an auto-cleanup by the kernel based on some heuristics that
cannot address all possible use patterns).

However instead of an attribute, how about that: Handle attempts
to unlink the whole directory of the node. --- On second thought,
that might be awkward considering that we often access the sysfs
device directories indirectly, and more conveniently, over one of
the various symlinks.

>>> Anyway, just fishing for comments.

Sounds like a good idea. After all, the Firewire cables are
usually not secured against unplugging-when-tripping-over unlike
e.g. the old parallel SCSI plugs. ;-)

One big question mark though: This feature would require special
support by desktop environments like KDE and Gnome. I know that
at least KDE based desktop distros have limited support for
hotplugged device handling (still not comparable to what was
established practice with certain old home computer OSs). The
'limbo' host would require some extra thoughts on how it is
exposed in user interfaces. --- This is of course more a task for
the developers & distributors of the desktop environments and
might not necessarily be of concern at this place here.
-- 
Stefan Richter
-=====-=-=-- --=- -===-
http://arcgraph.de/sr/




