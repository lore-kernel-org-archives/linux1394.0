Message-ID: <41EFF8A3.8030302@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
MIME-Version: 1.0
Subject: Re: More PL3507-based enclosure errors under ieee1394
References: <20050120041636.BD133137D0@sc8-sf-spam2.sourceforge.net> <41EFE1F6.3010506@raytheon.com>
In-Reply-To: <41EFE1F6.3010506@raytheon.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jan 20 10:32:23 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Robert Crocombe wrote:
...
>>   ieee1394: got invalid ack 11 from node 65473 (tcode 4)
>>   ieee1394: got invalid ack 11 from node 65473 (tcode 4)
>>   ieee1394: got invalid ack 11 from node 65473 (tcode 4)
>>   ieee1394: ConfigROM quadlet transaction error for node 0-01:1023
...
> You're running a 2.4.x kernel?  ACK code 11 (0x0B) is ACK_TARDY.  I see 
> that this response code is understood by the 2.6.10-rc2 kernel (the most 
> recent I have), but apparently not understood by 2.4.28 (the most recent 
> 2.4.x kernel I have).  ACK_TARDY was an addition between 1394-1995 and 
> 1394a-2000, so presumably someone got around to adding it, but not to 
> older kernels.  In case you care, tcode 4 is "quadlet read request".

These read requests came from nodemgr (a kernel thread in the ieee1394
driver) when it tried to fetch the config ROM from the enclosure's
bridge. SBP-2 bridges may not be able to respond to config ROM queries
for a while after power resets. In this case, they either have to return
zeros in read responses or answer with ack_tardy. The enquiring PC
should retry the read requests at a later time. While the code for
ack_tardy was eventually added as a known code to ieee1394's transaction
layer, the respective high-level functionality of nodemgr (retry the
read requests) was not yet implemented, except for the old dumb retries
immediately in the ROM reading helper function.

This is just one of several shortcomings of nodemgr which have been
discussed here now and then. I am interested to work on it but will not
have spare time for this for at least a few more weeks. My opinion is
that nodemgr should not only have per-host threads but also per-node
threads too (which should perhaps die after the device probes/ updates
were done). This would enable us to implement all the different timing
sensitive functions of bus management (IRM), device probing, and device
updating in parallel and independent of each other.
-- 
Stefan Richter
-=====-=-=-= ---= =-=--
http://arcgraph.de/sr/



