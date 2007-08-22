Message-ID: <46CC656C.5060801@s5r6.in-berlin.de>
Date: Wed, 22 Aug 2007 18:33:48 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: raw1394_update_config_rom (was: first post...)
References: <46CC56E9.6000406@poncenby.plus.com>
In-Reply-To: <46CC56E9.6000406@poncenby.plus.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: poncenby <smythe@poncenby.plus.com>
Cc: linux1394-devel@lists.sourceforge.net

poncenby wrote:
...
> [ 4264.792000] ieee1394: hpsb_update_config_rom() is deprecated
> [ 4264.792000] ieee1394: Failed to generate Configuration ROM image for 
> host 0
> 
> Is anyone able to shed any light on this output and if this means the 
> CSR is not actually getting updated?

The ROM is being updated, however the whole API is the wrong approach.
There is an in-kernel API to add and remove only single ROM entries, but
it is not yet used and exposed in raw1394/libraw1394 yet.  It's simply
something that nobody cared to work on yet.

raw1394_update_config_rom does work though, more or less well.  At least
it did when I last tested the program Endpoint a while ago which uses
this API.

BTW, the new alternative firewire-core driver, added in Linux 2.6.22,
only exposes an API to add and remove ROM entries, IOW doesn't allow to
change the whole ROM.  Of course this API is also not yet exposed by
libraw1394.
-- 
Stefan Richter
-=====-=-=== =--- =-==-
http://arcgraph.de/sr/



