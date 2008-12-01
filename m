Message-ID: <49340CC1.4020900@s5r6.in-berlin.de>
Date: Mon, 01 Dec 2008 17:11:45 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [FFADO] #78: Port FFADO to the new firewire stack
References: <058.5e0cf4f05fc4fd0f2e098112d386177c@ffado.org>
	<067.2ab2d3805b4c0a82df0b2c295e966907@ffado.org>
In-Reply-To: <067.2ab2d3805b4c0a82df0b2c295e966907@ffado.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: ffadotrac@ffado.org
Cc: linux1394-devel@lists.sf.net, ffado-devel@lists.sf.net

FFADO wrote:
> Comment (by dx9s):
>  This is just the stack between user space <-> libraw <-> and the new linux
>  OHCI driver?!

Current:
ffado -- libraw1394 --|-- raw1394 -- ieee1394 -- ohci1394

Alternatively (may not fully work at the moment, but should get fixed):
ffado -- libraw1394 --|-- firewire-core -- firewire-ohci

"Port ffado to the new stack" likely means:
ffado --|-- firewire-core -- firewire-ohci

--|-- denotes the boundary between userspace and kernelspace.

>  ... it will still be limited to supported hardware -- or
>  perhaps it will have a smaller set of supported hardware initially?

Support of FireWire controllers by the new drivers is currently catching
up with the old drivers.  The long-term goal is even more solid support
of controllers due to improved maintainability of the kernel code base.
Status summary: http://ieee1394.wiki.kernel.org/index.php/Juju_Migration

Support of FireWire audio devices is independent of which kernel backend
ffado eventually uses.

[Let's see if ffadotrac accepts this post.]
-- 
Stefan Richter
-=====-==--- ==-- ----=
http://arcgraph.de/sr/

