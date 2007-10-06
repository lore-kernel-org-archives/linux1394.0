Message-ID: <47081C11.4040808@s5r6.in-berlin.de>
Date: Sun, 07 Oct 2007 01:36:49 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 0/7] First version of a VHCI driver for juju stack.
References: <20071006194144.29219.90068.stgit@gandelf.nowhere.earth>
In-Reply-To: <20071006194144.29219.90068.stgit@gandelf.nowhere.earth>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: Yann Dirson <ydirson@altern.org>
Cc: linux1394-devel@lists.sf.net

Yann Dirson wrote:
> This patch series is mostly here to tell about this project and seeking feedback.

Nice project, also as a validation of the driver stack.

> I am still not at ease with all parts of the juju stack, and I may be abusing it in some
> places.  I'd be especially interested in opinions on:
> 
> - the setting of the generation number in response packets: I would have expected the core
> to take care of it, but I noticed that fw-ohci plays not-so-intuitively with them, and I had
> to set them manually when building the packets.  Is that correct ?

I haven't looked in detail at this code of yours yet.  Whatever you do,
ensure that you don't send responses to requests from an outdated bus
generation.

fw-ohci has a few /* FIXME: Document how the locking works. */ which
relate to generation handling.  I wanted to address these FIXMEs based
on some recent posts from Kristian here but then got distracted.

> - when creating the device for a card, the core seems to create user-visible devices for all
> nodes on the bus, which results in this case in n^2 devices being created (really 16 devices
> in the case of the currently-hardcoded 4 simulated cards).  I don't think it is normal, but
> I have never used the juju stack on a real bus, so I can't compare with the real behaviour.
> I am currently investigating this, but if anyone had a diagnostic already, I'd be grateful :)

Juju creates one character device (or more precisely, signals an uevent
to userspace to create a device) for each FireWire node with active link
layer controller and config ROM in general ROM format.

If there are multiple buses and you connect them, then those devices are
created for each of these nodes on each of the bus.  E.g. two cards
connected to each other but no other node present gives four character
device files.  And hald segfaults, at least here on Gentoo Linux.
-- 
Stefan Richter
-=====-=-=== =-=- --===
http://arcgraph.de/sr/

