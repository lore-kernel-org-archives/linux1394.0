Subject: Re: Non-unique GUIDs on some hardware
From: Steve Kinneberg <kberg@[66.93.44.164]>
In-Reply-To: <20040323023343.GA15066@ca-server1.us.oracle.com>
References: <20040323023343.GA15066@ca-server1.us.oracle.com>
Message-Id: <1080014071.2898.12.camel@dell.kberg.us>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Mar 22 19:55:01 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Manish Singh <manish.singh@oracle.com>
Cc: linux1394-devel@lists.sourceforge.net

On Mon, 2004-03-22 at 18:33, Manish Singh wrote:
> So lately I've gotten a couple reports of people having trouble doing
> shared disk with firewire, due to sbp2 devices rejecting logins from
> multiple nodes. This is because some firewire hardware advertises the
> same GUID for more than one physical device. The SBP2 spec explicitly
> disallows more than one login from a single GUID.

SBP-2 isn't the only protocol that has a problem with multiple nodes
with the same GUID.  IPv4 over 1394 will also have problems.

> 
> Is there any way this can be worked around? I tried the obvious of
> overriding the GUID put into the bus info block in ohci_init_config_rom,
> but the GUID advertised externally was still the same. Writing to
> the OHCI registers didn't work either (and my reading of the standard
> seems to disallow it anyway).

There are 2 registers in the OHCI that contain the GUID.  They can be
written to only once if there is no EEPROM present to supply the GUID. 
I do not believe that ohci_init_config_rom() writes to the appropriate
registers.

> 
> I'm a bit confused since I thought the bus info block was where the GUID
> was read from for other nodes. Does firmware not allow that to change?

It is, but the OHCI directly handles read requests to the ConfigROM area
directly.  It takes the GUID value directly out of it's internal
registers when that part of the bus info block is read.

> 
> -Manish
> 
> 
> -------------------------------------------------------
> This SF.Net email is sponsored by: IBM Linux Tutorials
> Free Linux tutorial presented by Daniel Robbins, President and CEO of
> GenToo technologies. Learn everything from fundamentals to system
> administration.http://ads.osdn.com/?ad_id=1470&alloc_id=3638&op=click
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
-- 
Steve Kinneberg




