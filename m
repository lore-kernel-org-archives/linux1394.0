Message-Id: <200403022114.i22LE3oV006357@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: 1394 ipod: transmit packet size 8 is too big
In-Reply-To: <1078261021.6045.8.camel@stevek.sncorp.intranet.com>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar  2 13:30:02 2004
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: kinnebergsteve@acmsystems.com
Cc: linux1394-devel@lists.sourceforge.net

On  2 Mar, Steve Kinneberg wrote:
> On Tue, 2004-03-02 at 11:55, Stefan Richter wrote:
>> Instead of overwriting max_packet with a fixed value, this patch
>> merely changes the order of OHCI register reads and writes. Maybe
>> the VT6306 r46 and the Linux driver don't agree on a certain
>> sentence in the OHCI specification.
> 
> Stefan,
> Can you identify which part of the OHCI spec you think is in
> contention?  

Both the OHCI 1.0 and 1.1 spec say:
"max_rec [...] IEEE 1394 bus management field. Hardware shall
initialize max_rec to the maximum value supported by the
implementation which shall be 512 or greater. Software may change
max_rec, however this field shall be valid at any time the
HCControl.linkEnable bit is set to 1."

The last sentence certainly refers to changes to the field by
software. Though maybe the chip in question initializes the
max_rec only after the link was enabled by register write. Sounds
stupid, but who knows?
-- 
Stefan Richter
-=====-=-=-- --== ---=-
http://arcgraph.de/sr/




