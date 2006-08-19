Message-ID: <44E6F0C9.7070100@s5r6.in-berlin.de>
Date: Sat, 19 Aug 2006 13:06:49 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: firewire issues w/ 2.6...
References: <44DB271B.1020000@lewis.ch> <44DB6C97.5090602@s5r6.in-berlin.de>
	<44E487CE.5080301@lewis.ch> <44E4C2DB.6090505@s5r6.in-berlin.de>
	<44E5BB39.1010008@lewis.ch>
In-Reply-To: <44E5BB39.1010008@lewis.ch>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: michael@lewis.ch
Cc: linux1394-devel@lists.sourceforge.net, kylepablo@berkeley.edu

Michael W. Lewis wrote:
[...]
> Aug 18 09:28:21 kernel: ieee1394: Error parsing configrom for node 0-00:1023
> Aug 18 09:28:21 kernel: ieee1394: Node added: ID:BUS[0-01:1023] GUID[0001a3380001004a]
> Aug 18 09:28:21 kernel: scsi1 : SBP-2 IEEE-1394
> Aug 18 09:28:22 kernel: ieee1394: sbp2: Logged into SBP-2 device
> Aug 18 09:28:22 kernel: ieee1394: Node 0-01:1023: Max speed [S400] - Max payload [2048]
[...]
> Aug 18 09:28:22 kernel: sd 1:0:0:0: Attached scsi disk sdb
> Aug 18 09:28:22 kernel: sd 1:0:0:0: Attached scsi generic sg2 type 0
> 
> Aug 18 09:29:37 kernel: ieee1394: Error parsing configrom for node 0-00:1023
> Aug 18 09:29:38 kernel: ieee1394: Error parsing configrom for node 0-01:1023
> Aug 18 09:29:38 kernel: ieee1394: Error parsing configrom for node 0-02:1023
> Aug 18 09:29:38 kernel: ieee1394: Node suspended: ID:BUS[0-02:1023] GUID[0000000000000b59]
> Aug 18 09:29:38 kernel: ieee1394: Node suspended: ID:BUS[0-01:1023] GUID[0001a3380001004a]
> Aug 18 09:29:39 kernel: ieee1394: Error parsing configrom for node 0-00:1023
> Aug 18 09:29:39 kernel: ieee1394: Node resumed: ID:BUS[0-01:1023] GUID[0001a3380001004a]
> Aug 18 09:29:39 kernel: ieee1394: Node resumed: ID:BUS[0-02:1023] GUID[0000000000000b59]
> Aug 18 09:29:39 kernel: scsi2 : SBP-2 IEEE-1394
> Aug 18 09:29:41 kernel: ieee1394: sbp2: Logged into SBP-2 device
> Aug 18 09:29:41 kernel: ieee1394: Node 0-01:1023: Max speed [S400] - Max payload [2048]
[...]
> Aug 18 09:31:33 kernel: ieee1394: Node added: ID:BUS[0-00:1023] GUID[0001a338000100aa]
> Aug 18 09:31:33 kernel: ieee1394: Reconnected to SBP-2 device
> Aug 18 09:31:33 kernel: ieee1394: Node 0-01:1023: Max speed [S400] - Max payload [2048]
> Aug 18 09:31:33 kernel: scsi3 : SBP-2 IEEE-1394
> Aug 18 09:31:34 kernel: ieee1394: sbp2: Logged into SBP-2 device
> Aug 18 09:31:34 kernel: ieee1394: Node 0-00:1023: Max speed [S400] - Max payload [2048]
[...]

One thing I just noticed is that your FireWire card's GUID starts with 
000000 which is Xerox's OUI, although your card or its controller or 
firmware certainly isn't from Xerox. Or is it? The wrong OUI is not a 
problem per se but it hints that the card is not fully compliant. --- Or 
at least I think that GUID[0000000000000b59] represents the card; I may 
be wrong. You could verify that if you have the 1394 drivers freshly 
loaded, no disks attached, and look which GUID appears in 
/sys/bus/ieee1394/devices.

What sticks out are these "Node suspended"/ "Node resumed" cycles. This 
means that the ieee1394 driver had reason to assume that those devices 
were removed from the bus. The cause may be some disruptive events on 
the bus whose nature and origin I cannot determine from the logs. After 
"Node suspended", contact to the respective SCSI device will be lost.

I am thinking about improving sbp2 to let it survive such "Node 
suspended"/ "Node resumed" cycles, but it will take some time. Maybe I 
get to it in September, maybe not. Normally, when something is plugged 
in or out, the ieee1394 driver should be able to rediscover old nodes so 
it doesn't need to suspend them in the first place.

Do you lose disk access also during normal operation while nothing is 
plugged in or out? Or are the problems limited to plugin/out events?
-- 
Stefan Richter
-=====-=-==- =--- =--==
http://arcgraph.de/sr/



