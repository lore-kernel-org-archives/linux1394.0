From: Yann Dirson <ydirson@altern.org>
Subject: [PATCH 0/7] First version of a VHCI driver for juju stack.
Date: Sat, 06 Oct 2007 22:23:20 +0200
Message-ID: <20071006194144.29219.90068.stgit@gandelf.nowhere.earth>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: linux1394-devel@lists.sf.net

The following series is oriented towards the implementation of a virtual 1394 bus.
Please see the commit message for more details on the VHCI status.

The original use-case which motivated this work is to be able to simulate a distributed
application communicating via 1394, because it's not always easy to have enough real
hardware to work on.  Another envisionned use is to allow communication with a remote
equipement (real or simulated) through a TCP/IP network, but that's a longer-term goal.

firewire: hack to prevent attempts to use a NULL irm_node.
firewire: in-code doc updates.
firewire: log errors to give some clues to users and devs when on various failures.

	Those are pretty much generic stuff, useful independently of VHCI.

firewire: tune dependencies for firewire support.
Allow to build a firewire stack in usermode-linux.

	Those are theoretically useful of their own, but do not add anything to the
	in-tree drivers.

firewire: allow dma-less handling of isochronous packets.

	This one is a hack that needs work before anyone would even consider merging it.

firewire: add a basic VHCI driver.

	... the main dish.


This patch series is mostly here to tell about this project and seeking feedback.
I am still not at ease with all parts of the juju stack, and I may be abusing it in some
places.  I'd be especially interested in opinions on:

- the setting of the generation number in response packets: I would have expected the core
to take care of it, but I noticed that fw-ohci plays not-so-intuitively with them, and I had
to set them manually when building the packets.  Is that correct ?

- when creating the device for a card, the core seems to create user-visible devices for all
nodes on the bus, which results in this case in n^2 devices being created (really 16 devices
in the case of the currently-hardcoded 4 simulated cards).  I don't think it is normal, but
I have never used the juju stack on a real bus, so I can't compare with the real behaviour.
I am currently investigating this, but if anyone had a diagnostic already, I'd be grateful :)


I would also welcome anyone who would like to help in making this driver useable.


I will push a repo ASAP with my current work, but repo.or.cz seems to have problems with creating
a fork repo from linux-2.6.git.

Best regards,
-- 
Yann Dirson    <ydirson@altern.org> |
Debian-related: <dirson@debian.org> |   Support Debian GNU/Linux:
                                    |  Freedom, Power, Stability, Gratis
     http://ydirson.free.fr/        | Check <http://www.debian.org/>

