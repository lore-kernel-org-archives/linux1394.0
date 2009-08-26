Message-ID: <4A955F1F.60207@cam.ac.uk>
Date: Wed, 26 Aug 2009 17:13:19 +0100
From: Jonathan Cameron <jic23@cam.ac.uk>
MIME-Version: 1.0
Subject: Re: Ricoh R5C832, any known problems with new stack?
References: <4A7C34A6.3030306@s5r6.in-berlin.de>	<4A7CB515.9080802@s5r6.in-berlin.de>
	<4A9405B2.5030606@cam.ac.uk>	<4A9411A4.7070100@s5r6.in-berlin.de>	<4A941500.7020209@cam.ac.uk>
	<4A94190D.7030006@cam.ac.uk>	<Prayer.1.3.1.0908251806050.31621@hermes-2.csi.cam.ac.uk>	<4A942897.3020502@s5r6.in-berlin.de>
	<4A942EB1.3040808@cam.ac.uk> <4A943837.7080700@cam.ac.uk>
	<4A94475E.1040505@s5r6.in-berlin.de>
In-Reply-To: <4A94475E.1040505@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Jonathan Cameron wrote:
>> I think this another one for your non dual buffer supporting chips
>> list.  I applied exactly the same test fix (set it to false) as you
>> suggested for a similar case ( the one that sparked the broken OHCI
>> 1.1 chip
>> thread) a few weeks back and now everything seems
>> to be working fine.
> 
> What is the identification of this chip according to "lspci -nn"?
03:01.0 FireWire (IEEE 1394) [0c00]: Ricoh Co Ltd R5C832 IEEE 1394 Controller [1180:0832] (rev 05)

> Also, could you please test for a while whether it works reliably with
> dual-buffer forced off?
Yes, left it running over night and all was working fine this morning.
  Also, could you re-run the original driver
> later to check whether dual-buffer enabled repeatedly causes failure?
> (Just to make sure it wasn't a one-off thing, healed by reboot or
> something.)

Not a one off (tried about 10 times with same result, including 2
reboots) As per the original emails, had two different results, (one
with lots of IR lines in debug and one with none) but in neither case
did I get any images out of the camera.

Unfortunately the test system is in now in a use in an experimental
rig (nothing like working to deadlines - or slightly beyond them).  I
have another almost identical machine with the same spec, but it'll be
a few days before I'm in a position to do extensive testing on that.

Also for reference, (also OHCI 1.1)

0d:00.0 PCI bridge [0604]: Texas Instruments XIO2000(A)/XIO2200(A) PCI Express-to-PCI Bridge [104c:8231] (rev 03)
0e:00.0 FireWire (IEEE 1394) [0c00]: Texas Instruments XIO2200(A) IEEE-1394a-2000 Controller (PHY/Link) [104c:8235] (rev 01)

Seems to work fine with and without the dual buffer removal hack.

Thanks,

Jonathan



