Message-ID: <44E71974.8090407@lewis.ch>
Date: Sat, 19 Aug 2006 16:00:20 +0200
From: "Michael W. Lewis" <michael@lewis.ch>
MIME-Version: 1.0
Subject: Re: firewire issues w/ 2.6...
References: <44DB271B.1020000@lewis.ch>
	<44DB6C97.5090602@s5r6.in-berlin.de>	<44E487CE.5080301@lewis.ch>
	<44E4C2DB.6090505@s5r6.in-berlin.de>	<44E5BB39.1010008@lewis.ch>
	<44E6F0C9.7070100@s5r6.in-berlin.de>
In-Reply-To: <44E6F0C9.7070100@s5r6.in-berlin.de>
Content-Type: multipart/mixed; boundary="------------060401040700080501040106"
Reply-To: michael@lewis.ch
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, kylepablo@berkeley.edu

This is a multi-part message in MIME format.
--------------060401040700080501040106
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Hi Stefan,

1. During all these problems, NO plug events should be
   happening as I am not plugging/unplugging any devices
   (other than those power up/down cycles which I forced
   to create some logging information).

2. The real problem is that device names and scsi hosts
   are changing during times when I am doing nothing (the
   system is also doing "nothing").

3. The card was purchased from ARP/DATACON and I profess
   That I only know it is a Genesys Logic card from what
   Windows XP's device manager tells me. The accompany-
   ing "leaflets" are remarkably uninformative about
   what the product really is and provides guidance to
   MS-Win users only.

4. Attached is a text file of a couple of shell commands
   which attempt to illuminate what I have (sr-stuff.txt).
   No attached devices were powered at this point and I
   had only just finished booting up (at 20060819:1505).

5. Also attached is the section of log which details
   the "events" which are logged when the device "changes"
   (although nothing has physically happened and the
   machine is "idle"). The period of interest is at 19:02.
   (no-one was at, or near, the machine when this sequence
   happened - I was eating dinner). KDE was running and
   the partitions were mounted, which explains the Reiser
   FS messages.

6. Perhaps the Id of 000000 results from lazy firmware
   programmers (OEM leaving it empty for middlemen?).

7. The Firewire card shares interrupts with other devices.
   Could this be part of the problem? (Although I can't
   change it, the machine is an old DELL precision and
   doesn't give much freedom in the BIOS assignments.)

8. Is there REALLY no way for me to trace bus events?
   (I am also prepared to build a kernel if it would
   help us).

TIA,

Rgrds, Mike
=======================================================

Stefan Richter wrote:
> Michael W. Lewis wrote:
> [...]
>> ----SNIP----SNIP----SNIP----
>> Aug 18 09:31:34 kernel: ieee1394: Node 0-00:1023: Max speed [S400] - Max payload [2048]
> [...]
> 
> One thing I just noticed is that your FireWire card's GUID starts with 
> 000000 which is Xerox's OUI, although your card or its controller or 
> firmware certainly isn't from Xerox. Or is it? The wrong OUI is not a 
> problem per se but it hints that the card is not fully compliant. --- Or 
> at least I think that GUID[0000000000000b59] represents the card; I may 
> be wrong. You could verify that if you have the 1394 drivers freshly 
> loaded, no disks attached, and look which GUID appears in 
> /sys/bus/ieee1394/devices.
> 
> What sticks out are these "Node suspended"/ "Node resumed" cycles. This 
> means that the ieee1394 driver had reason to assume that those devices 
> were removed from the bus. The cause may be some disruptive events on 
> the bus whose nature and origin I cannot determine from the logs. After 
> "Node suspended", contact to the respective SCSI device will be lost.
> 
> I am thinking about improving sbp2 to let it survive such "Node 
> suspended"/ "Node resumed" cycles, but it will take some time. Maybe I 
> get to it in September, maybe not. Normally, when something is plugged 
> in or out, the ieee1394 driver should be able to rediscover old nodes so 
> it doesn't need to suspend them in the first place.
> 
> Do you lose disk access also during normal operation while nothing is 
> plugged in or out? Or are the problems limited to plugin/out events?

--------------060401040700080501040106
Content-Type: application/x-gzip;
 name="sr-stuff.txt.gz"
Content-Transfer-Encoding: base64
Content-Disposition: inline;
 filename="sr-stuff.txt.gz"

H4sICGUR50QAA3NyLXN0dWZmLnR4dACtkUtPwzAQhO/+FZa4JAcUNynQciumQhUJVO0FTpZj
b2BVN67qJIR/Tx7lIa7uXkajsT+tPQY+0Jk2uY3cp4vy2kUIAJNkPo00NKjARezv5FdzekGV
rGgDpbZHUco9iF1DUizrll5S+66wv06MLxk1Ye2YecAqI3MwTuyl2/3wfucM5OIIQK59HvxN
ksbYzqMtHbnx4JVWw/B7RaFiD85bjVqctY2e+L+FLvUgKnmQORqsENxAniXKZ8PurLCHsYPV
JuPBJKR8lNV2kLvOsZCuR3lYPgVJSNPt+j6IQ5otXsRmyYOYTWcn95z1AX/lgqePYsE7CGMh
IV/3LF2YewMAAA==
--------------060401040700080501040106
Content-Type: application/x-gzip;
 name="logextr.txt.gz"
Content-Transfer-Encoding: base64
Content-Disposition: inline;
 filename="logextr.txt.gz"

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
--------------060401040700080501040106--




