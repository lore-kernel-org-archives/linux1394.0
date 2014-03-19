Message-ID: <53298CE2.9000704@sakamocchi.jp>
Date: Wed, 19 Mar 2014 21:26:10 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
MIME-Version: 1.0
Subject: Re: Generating bus-reset by kernel module in the other subsystem
References: <5326B651.4070309@sakamocchi.jp> <20140317150049.746e82e1@stein>
In-Reply-To: <20140317150049.746e82e1@stein>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan and Clemens,

(Mar 17 2014 23:00), Stefan Richter wrote:
> I think scheduling the bus reset would have to be the very last step that
> your .probe() performs; then it needs to return and leave the rest of the
> work to .update().  While it wouldn't be a problem to let .probe() wait
> for as long as it can take to receive the bus reset, .probe() wouldn't
> receive the updated generation and node ID from firewire-core.  You get
> these only in .update().

I agree with this way. I code fw_schedule_bus_reset() in probe() and 
snd_card_register() in update() for these devices. I think this is the 
best way which I can do in Sound subsystem.

> An alternative would be to implement this device quirk in firewire-core
> instead of in the device driver.  I would prefer if device quirk handling
> is done in the device driver, not in core.  However, in some cases we had
> to put the device quirk handling into the core because there was simply no
> other way to do it:

Hm. This quirk also brings transaction timeout for Firewire subsystem. 
but I think this is not a big problem because Firewire subsystem retries 
when timeout.

But it often takes a long time to refresh this device. See:
[ 6968.146765] firewire_ohci 0000:0c:06.0: AR evt_bus_reset, generation 27
[ 6968.146791] firewire_ohci 0000:0c:06.0: 2 selfIDs, generation 27, 
local node ID ffc0
[ 6968.146795] firewire_ohci 0000:0c:06.0: selfID 0: 807f8c58, phy 0 
[--p] S400 gc=63 -3W Lc
[ 6968.146799] firewire_ohci 0000:0c:06.0: selfID 0: 81458872, phy 1 
[-c.] S400 gc=5 +0W Lci
[ 6968.391802] firewire_ohci 0000:0c:06.0: AT spd 0 tl 0b, ffc0 -> ffc1, 
ack_pending , Lk req, fffff000021c 8,2
[ 6968.392325] firewire_ohci 0000:0c:06.0: AR spd 2 tl 0b, ffc1 -> ffc0, 
ack_complete, Lk resp 4,2
[ 6971.151092] firewire_ohci 0000:0c:06.0: AT spd 0 tl 0c, ffc0 -> ffc1, 
ack_pending , QR req, fffff0000400
[ 6971.151524] firewire_ohci 0000:0c:06.0: AR spd 2 tl 0c, ffc1 -> ffc0, 
ack_complete, QR resp = 04208724
...
[ 6971.159174] firewire_ohci 0000:0c:06.0: AT spd 2 tl 21, ffc0 -> ffc1, 
ack_pending , QR req, fffff0000478
[ 6971.159465] firewire_ohci 0000:0c:06.0: AR spd 2 tl 21, ffc1 -> ffc0, 
ack_complete, QR resp = 00000000
[ 6971.159517] firewire_ohci 0000:0c:06.0: AT spd 2 tl 22, ffc0 -> ffc1, 
ack_pending , QR req, fffff000047c
(wait for timeout)
[ 6976.164002] firewire_ohci 0000:0c:06.0: AT spd 2 tl 23, ffc0 -> ffc1, 
ack_pending , QR req, fffff0000400
[ 6976.164504] firewire_ohci 0000:0c:06.0: AR spd 2 tl 23, ffc1 -> ffc0, 
ack_complete, QR resp = 04208724
[ 6976.164561] firewire_ohci 0000:0c:06.0: AT spd 0 tl 24, ffc0 -> ffc1, 
ack_pending , QR req, fffff0000400
[ 6976.164897] firewire_ohci 0000:0c:06.0: AR spd 2 tl 24, ffc1 -> ffc0, 
ack_complete, QR resp = 04208724
...
[ 6976.173593] firewire_ohci 0000:0c:06.0: AT spd 2 tl 3d, ffc0 -> ffc1, 
ack_pending , QR req, fffff0000464
[ 6976.173910] firewire_ohci 0000:0c:06.0: AR spd 2 tl 3d, ffc1 -> ffc0, 
ack_complete, QR resp = 00000000
[ 6976.173961] firewire_ohci 0000:0c:06.0: AT spd 2 tl 3e, ffc0 -> ffc1, 
ack_pending , QR req, fffff0000468
(wait for timeout)
[ 6981.184913] firewire_ohci 0000:0c:06.0: AT spd 2 tl 3f, ffc0 -> ffc1, 
ack_pending , QR req, fffff0000400
[ 6981.185323] firewire_ohci 0000:0c:06.0: AR spd 2 tl 3f, ffc1 -> ffc0, 
ack_complete, QR resp = 04208724
[ 6981.185381] firewire_ohci 0000:0c:06.0: AT spd 0 tl 00, ffc0 -> ffc1, 
ack_pending , QR req, fffff0000400
[ 6981.185837] firewire_ohci 0000:0c:06.0: AR spd 2 tl 00, ffc1 -> ffc0, 
ack_complete, QR resp = 04208724
...
[ 6981.329685] firewire_core 0000:0c:06.0: refreshed device fw1

And I sometimes experienced 'giving up on refresh of device'.

This is just an report, not request.


Takashi Sakamoto
o-takashi@sakamocchi.jp




