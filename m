Message-ID: <45BB5747.8060200@s5r6.in-berlin.de>
Date: Sat, 27 Jan 2007 14:44:39 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Hardware: building a Flash memory sbp2 slave
References: <A0A45A7B60B181B375F2E596@[10.170.7.6]>
In-Reply-To: <A0A45A7B60B181B375F2E596@[10.170.7.6]>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kenneth Porter <shiva@sewingwitch.com>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

Kenneth Porter wrote:
> I want to add a Flash memory module to the system (to store information 
> about the hardware), and I'd like to put it on the backplane. My current 
> plan is to use one of the new Firewire thumbdrives from Kanguru together 
> with a conventional UTP5 "repeater", but this is fairly bulky. I'd rather 
> just put all the chips on my backplane.
> 
> I'm wondering what kind of development effort I'm looking at to accomplish 
> this. Am I looking at firmware development? Or is it enough to string the 
> right set of chips together? For example, is there a chip vendor that 
> provides a reference design on which the Kanguru is based, such that I just 
> need to add the TI chips for the repeater?

You could use a generic SBP-2 to IDE bridge plus an IDE flash module (or
IDE to CF adapter and a CF module). Alas I don't know of ready-made
SBP-2 bridge boards with CAT5 port. But you might be able to put this
together based on a reference board of one of the SBP-2 bridge chip
makers. If you need a reference design for CAT5 PHY ports, I guess you
have to look what TI has to offer. Of course you could also put a 1394b
CAT5 repeater in chain with a stock 1394a or b cable PHY on an
off-the-shelf SBP-2 bridge board.

Furthermore, last September I've got a report by someone who tried an
Initio INIC-1530 IDE enclosure with two different CF cards. It worked
under Windows but not under Linux. We didn't figure out a solution back
then, but I admit I didn't try too hard because this is tedious to
resolve without direct access to such a device. Could have been a
firmware problem. A different bridge chip might have been more
successful. (Was a problem with the SCSI stack, not the FireWire stack.)
-- 
Stefan Richter
-=====-=-=== ---= ==-==
http://arcgraph.de/sr/



