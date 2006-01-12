From: Jeff Hansen <x@jeffhansen.com>
Reply-To: Jeff Hansen <x@jeffhansen.com>
Subject: Re: PL3507 and 2.6.14
In-Reply-To: <43C55B94.1040905@s5r6.in-berlin.de>
Message-ID: <Pine.LNX.4.64.0601122323330.8762@ren>
References: <Pine.LNX.4.64.0601102048320.8624@ren> <43C55B94.1040905@s5r6.in-berlin.de>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jan 12 22:26:04 2006
Content-Type: TEXT/PLAIN; charset=US-ASCII; format=flowed
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Thank you for your detailed response.  I turned off pre-emption in the 
kernel, and now the SelfID works every single time.  However, the drive 
only gets loaded as an sbp2 device half of time... but at least it does 
get enumerated as a SCSI device at all.  It actually works very well when 
it does detect it as a hard drive.

-Jeff Hansen

On Wed, 11 Jan 2006, Stefan Richter wrote:

> Jeff Hansen wrote:
>>  I just bought an IO Gear ION External Hard Drive, and unfortunately it
>>  uses the PL3507 chip for its USB and Firewire interfaces.  I upgraded the
>>  firmware on the chip to the latest (it has a date of November 2005), but
>>  to no avail on the IEEE 1394 interface.  It works fine with USB 2, but I
>>  get the following messages when using IEEE 1394.
>>
>>  If anyone could give any pointers or any particular firmware versions that
>>  work, I'd really appreciate it.
>
> The messages indicate a problem at the physical layer of the bus, not at the 
> so-called application layer or transaction layer of the disk. IOW, the 
> firmware is most certainly not the culprit.
>
>>  I'd love to help, but I've never delved into the ieee1394 code, just USB
>>  code mostly.  I started to debug it, but my system does a hard lock up
>>  (i.e. caps lock stops working) half of the time when I plug the drive in.
>>
>>  I'm using Gentoo with Linux 2.6.14.2 and Low-Latency Desktop Pre-emption.
>>  Does turning off pre-emption help when talking to this chip?
>
> Does Gentoo's kernel contain special patches?
>
> I am using Linus' kernel (usually with development versions of the 1394 
> drivers) with "Preemptible Kernel (Low-Latency Desktop)" option enabled and 
> did not become aware of any issue with it yet. OTOH I never really tested 
> another option. BTW one of my devices is based on a Prolific chip too, but it 
> is a DVD-RW, not a HDD.
>
> But back to the system lock up. This should of course not happen, even if 
> there are communications problems or firmware bugs. However I know that at 
> least up until some 2.6.13 prerelease, the SCSI drivers tended to oops, 
> freeze, or reboot the system if they had to deal with problematic devices. It 
> seemed to have been fixed when I briefly tested with a problematic device 
> again lately.
>
> If you run klogd on a text console (not an X terminal) and have this console 
> in front of you when you connect the drive, maybe you could catch a little 
> bit more kernel messages right before the freeze, so that we get a picture 
> where the freeze actually occurs.
>
> ...
>> ohci1394:  fw-host0: SelfID is inconsistent [0x817f8036/0x3f803fc9]
>> ohci1394:  fw-host0: SelfID complete
>> ohci1394:  fw-host0: PhyReqFilter=ffffffffffffffff
>> ieee1394:  SelfIDs failed root check
>> ieee1394:  Error in SelfID stage, resetting
>
> SelfID generation is done by hardware; in the physical bus interface chip 
> (PHY) in particular. Nothing what a firmware update could help with.
>
> ...
>>  ieee1394: selfid_complete called with successful SelfID stage ... 
> ...
>>  ieee1394: impossible ack_data_error from node 65473 (tcode 4)
>
> A quadlet read request (tcode 4) does not have a data field, therefore the 
> acknowledge code coming back from the disk must not be an ack_data_error. 
> This is another sign of a problem at the physical level.
>
>>  ieee1394: The root node is not cycle master capable; selecting a new root
>>  node and resetting...
>>  ieee1394: send packet at S100: 00800000 ff7fffff
>>  ohci1394: fw-host0: Inserting packet for node 0-00:0000, tlabel=0,
>>  tcode=0x0, speed=0
> ...
>
> The rest of the messages look OK until...
>
> ...
>>  ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=17 ack=0x12
>>  spd=0 data=0x00000000 ctx=0
> ...
>>  ohci1394: fw-host0: Packet received from node 0 ack=0x11 spd=2 tcode=0x6
>>  length=20 ctx=0 tlabel=17
> ...
>>  ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=18 ack=0x12
>>  spd=0 data=0x00000000 ctx=0
> ...
>>  ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=19 ack=0x12
>>  spd=0 data=0x00000000 ctx=0
> ...
>>  ohci1394: fw-host0: Packet sent to node 0 tcode=0x4 tLabel=20 ack=0x12
>>  spd=0 data=0x00000000 ctx=0
>>  ieee1394: Error parsing configrom for node 0-00:1023
> ...
>
> ... after the 18th row of data (tLabel 17) was successfully fetched from the 
> device, it suddenly ceases to answer further read requests. (They are 
> acknowledged by the disk but not completed with a response.) Thus the 
> "parsing" error and ieee1394's inability to attach a protocol driver like 
> sbp2 to the device.
>
> The lack of response could be caused by a crash of the firmware, but I doubt 
> it. Why would the firmware crash in a rather basic operation when it worked 
> for the first part of the config ROM...?
>
> You should thoroughly check the hardware. If possible, check also what's 
> inside the disk enclosure _and_ in the PC, especially whether cables and 
> connectors are firmly seated and properly oriented. Even connectors which are 
> unrelated to FireWire could degrade electrical stability of the FireWire bus 
> if improperly attached. Also, don't use a too long FireWire cable. The 
> FireWire specification suggests a maximum cable length of 4.5m, but depending 
> on manufacturing quality and conditions of use, a cable of such length may 
> already be too noisy. Badly designed circuit boards may introduce noise too.
> -- 
> Stefan Richter
> -=====-=-==- ---= -=-==
> http://arcgraph.de/sr/
>



