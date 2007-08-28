Date: Tue, 28 Aug 2007 19:38:10 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Firewire lockup on 2.6.22.3 in SMP but not UP, old drivers
In-Reply-To: <200708281648.l7SGmCaL018619@cichlid.com>
Message-ID: <tkrat.33c70ca82d314b2c@s5r6.in-berlin.de>
References: <200708281648.l7SGmCaL018619@cichlid.com>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew Burgess <aab@cichlid.com>
Cc: linux1394-devel@lists.sourceforge.net

Andrew Burgess wrote:
> I'm using LD_PRELOAD for that and it seems to be working.
> With the new drivers, running
> 
>   LD_PRELOAD=/src/firewire/libraw1394/libraw1394/juju/.libs/libraw1394.so.8.2.0 plugreport
> 
> prints nothing. But just running plugreport, which would then be getting the old library, gives:
> 
>   raw1394 - couldn't get handle: No such file or directory
>   This error usually means that the raw1394 driver is not loaded or that /dev/raw1394 does not exist.
> 
> Which I presume is expected behavior.

Yes.

> Is it worth my looking into why plugreport doesn't work or is that expected?

If plugreport remains totally silent, then it got 0 returned from
raw1394_get_port_info() which is a little disappointing.

I have 1394commander installed which too calls raw1394_get_port_info().
    # 1394commander
    1394commander 0.1.1
    Copyright (C) 2002-2004 by Manfred Weihs <weihs@ict.tuwien.ac.at>
    This software comes with absolutely no warranty.
    
    No adapter specified!
    successfully got handle
    current generation number (driver): 0
    3 card(s) found
      nodes on bus:  1, card name: /dev/fw2
      nodes on bus:  1, card name: /dev/fw1
      nodes on bus:  2, card name: /dev/fw0
    using adapter 0
    found: 1 nodes on bus, local ID is 0, IRM is 0
    current generation number (adapter): 1
    
    entering command mode
    Type 'help' for more information!
    Command:               

I have to agree with 1394commander.
-- 
Stefan Richter
-=====-=-=== =--- ===--
http://arcgraph.de/sr/




