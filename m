Message-ID: <4040A009.9070506@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: Re: kernel 2.4.25 SBP2 and pcilynx cannot login to USB2/ieee1394
 combo chassis
References: <200402272036.i1RKaJiF020400@einhorn.in-berlin.de> <1077919823.9789.8.camel@Yfandes>
In-Reply-To: <1077919823.9789.8.camel@Yfandes>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Feb 28 06:20:02 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mike Panetta <mike@panetta.net>, Linux1394 devel <linux1394-devel@lists.sourceforge.net>, Ben Collins <bcollins@debian.org>
Cc: "linux1394-user@lists.sourceforge.net" <linux1394-user@lists.sourceforge.net>

Unfortunately I have no solution to your problem, but I find your 
logfile interesting, I have some comments.


Mike Panetta wrote:
> Feb 27 17:01:15 Yfandes kernel: pcilynx0: got bus info block from serial eeprom
> Feb 27 17:01:15 Yfandes kernel: pcilynx0: read something from serial eeprom, but it does not seem to be a valid bus info block
> Feb 27 17:01:15 Yfandes kernel: pcilynx0: since we did not get a bus info block from serial eeprom, we use a generic one with a hard coded GUID

This is interesting. I implemented the code, which reads the bus info 
block (including the GUID) from the serial EEPROM. The pcilynx 
specification does not exactly specify the format of the serial EEPROM 
on the board (at least not of the complete one). There is a "user 
defined" part, which is intended for things like GUID etc. On both type 
of pcilynx cards I have here, there is an image of a bus info block at 
the beginning of this user defined section (and according to reports 
from other people this seems to be true for many other pcilynx cards). 
However, it seems that on your card we need some other algorithm to 
finde the GUID in the serial EEPROM.
Could you please recompile your driver with "Excessive debugging output" 
enabled and send me the messages you get after loading the pcilynx 
module. This should then contain a dump of the serial EEPROM.
Furthermore the following information would of interest:
1) What type of card is it (vendor)?
2) If you use the card with your vendors driver (probably a Windoze 
driver), what is the GUID of your card? Or even better: Could you send 
me the complete bus info block (5 quadlets beginning at address 
0xfffff0000400)? You can either get this information by some tool, which 
might be shipped with your driver. Or you can connect it to a linux box 
running 1394commander (available from 
http://www.ict.tuwien.ac.at/ieee1394/opensource.html) and issue the 
following command:
r . <node-id> 0xfffff0000400 20

> Feb 27 17:01:15 Yfandes kernel: ieee1394: impossible ack_complete from node 65535 (tcode 4)

It seems that some driver sends a broadcast read quadlet request (i.e. a 
request to node 0x3f). This should not be done, since only broadcast 
write requests make sense, not read or lock.
I think, this is done by the nodemgr, perhaps in the function 
nodemgr_check_irm_capability.
Ben, could you check, if it is possible, that this function is called, 
while host->irm_id is unset (i.e. between hpsb_bus_reset and 
hpsb_selid_complete) and -- in case -- fix it?

Manfred




