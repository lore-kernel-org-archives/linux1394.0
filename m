Message-ID: <425445DF.2050908@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
MIME-Version: 1.0
Subject: Re: How to debug device with 'Error parsing configrom' error?
References: <19582.192.91.147.36.1112109556.squirrel@192.91.147.36>    <1112122427.7631.19.camel@kino.dennedy.org>    <43825.192.91.147.36.1112127318.squirrel@192.91.147.36>    <20050329202049.GL23313@phunnypharm.org> <2904.192.91.147.34.1112310835.squirrel@192.91.147.34>
In-Reply-To: <2904.192.91.147.34.1112310835.squirrel@192.91.147.34>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr  6 13:27:39 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Brian Wagener wrote:
...
> Mar 31 20:26:29 fileserver kernel: ohci1394: fw-host0: SelfID interrupt received (phyid 1, root)
> Mar 31 20:26:29 fileserver kernel: ohci1394: fw-host0: SelfID packet 0x803f8c66 received
> Mar 31 20:26:29 fileserver kernel: ohci1394: fw-host0: SelfID packet 0x817f8cd0 received
> Mar 31 20:26:29 fileserver kernel: ohci1394: fw-host0: SelfID for this node is 0x817f8cd0
...
> Mar 31 20:26:35 fileserver kernel: ohci1394: fw-host0: SelfID interrupt received (phyid 0, root)
> Mar 31 20:26:35 fileserver kernel: ohci1394: fw-host0: SelfID packet 0x807f8c52 received
> Mar 31 20:26:35 fileserver kernel: ohci1394: fw-host0: SelfID for this node is 0x807f8c52
...
> Mar 31 20:26:37 fileserver kernel: ohci1394: fw-host0: SelfID interrupt received (phyid 2, root)
> Mar 31 20:26:37 fileserver kernel: ohci1394: fw-host0: SelfID packet 0x807f8182 received
> Mar 31 20:26:37 fileserver kernel: ohci1394: fw-host0: SelfID packet 0x813f8ce4 received
> Mar 31 20:26:37 fileserver kernel: ohci1394: fw-host0: SelfID packet 0x827f8cd0 received
> Mar 31 20:26:37 fileserver kernel: ohci1394: fw-host0: SelfID for this node is 0x827f8cd0
...
> Mar 31 20:26:40 fileserver kernel: ohci1394: fw-host0: IntEvent: 00010000
> Mar 31 20:26:40 fileserver kernel: ohci1394: fw-host0: SelfID interrupt received (phyid 0, root)
> Mar 31 20:26:40 fileserver kernel: ohci1394: fw-host0: SelfID packet 0x807f8c52 received
> Mar 31 20:26:40 fileserver kernel: ohci1394: fw-host0: SelfID for this node is 0x807f8c52
...

20:26:29 - one external phy detected
20:26:35 - no external phy
20:26:37 - two external phys
20:26:40 - no external phy

If all this happened when you simply connected the external device, than 
there is probably something wrong at the physical level.
-- 
Stefan Richter
-=====-=-=-= -=-- --==-
http://arcgraph.de/sr/



