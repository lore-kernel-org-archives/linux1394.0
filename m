Message-ID: <4942E4E0.2030109@s5r6.in-berlin.de>
Date: Fri, 12 Dec 2008 23:25:36 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [Bug 12206] Freecom 1TB Firewire drive claims max_rom = 2 but
	can only handle max_rom = 0
References: <20081212220902.10115108040@picon.linux-foundation.org>
In-Reply-To: <20081212220902.10115108040@picon.linux-foundation.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: bugme-daemon@bugzilla.kernel.org
Cc: linux1394-devel@lists.sourceforge.net

bugme-daemon@bugzilla.kernel.org wrote:
> ------- Comment #3 from cm1@mumac.de  2008-12-12 14:09 -------
> Wow, this was quick!
> 
> Yes, this suggestion might work for this particular drive. But it relies 
> on the stale data returned from the 64 byte read to yield a length for 
> the textual node that's too large for the config ROM. Maybe it would be 
> better to do what firewire-core does and fix the config ROM reads to 4 
> bytes as well?
> 
> Thanks,
> --Christian

Ah, right, the check

>>                 if ((kv_len + (kv->offset - cache->offset)) > cache->size) {

is probably not suitable to catch this firmware bug.

I have to check in nodemgr whether we can indeed limit ->bus_read to
quadlet reads without causing regressions for those who have more than
one device attached to the bus.
-- 
Stefan Richter
-=====-==--- ==-- -==--
http://arcgraph.de/sr/



