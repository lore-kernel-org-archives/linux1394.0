Message-Id: <708B1845-B945-43E1-A6EF-A20373AA8B71@mhlabs.com>
From: "B.J. Buchalter" <bj@mhlabs.com>
In-Reply-To: <4A79C87F.5060303@s5r6.in-berlin.de>
Mime-Version: 1.0 (Apple Message framework v935.3)
Subject: Re: New Stack or Old Stack on PPC
Date: Wed, 5 Aug 2009 17:18:41 -0400
References: <5E83C7A2-A17E-4B03-A794-89210C2FC652@mhlabs.com>
	<20090805125345.GZ10404@ltw.loris.tv>
	<4A79C87F.5060303@s5r6.in-berlin.de>
Content-Type: text/plain; charset=US-ASCII; format=flowed; delsp=yes
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net


On Aug 5, 2009, at 1:59 PM, Stefan Richter wrote:

> Adrian Knoth wrote:
>> On Tue, Aug 04, 2009 at 05:38:50PM -0400, B.J. Buchalter wrote:
>>> Hi folks,
>> Hi!
>>> I reported a bug on the list with a patch for libraw1394 w.r.t.   
>>> firewire-core, but received no comment about it.
>> Huu? I just checked my archive, and I only see one other message from
>> you ("Problem on bus topology change in 2.6.30/juju/libraw1394 on  
>> PPC"),
>
> Yes, I have this post still in my inbox and want to look into it.

Ok -- well, I found a bug in the libraw 2.0.4 code that deals with  
iterating the juju file descriptors. The second message (a reply to  
myself) included a patch to fix the problem in libraw; basically, the  
callback code was checking for the EPOLLHUP condition with a  
comparison that does not match what the kernel was returning.

>>
>
> There is always a good deal of spam being caught in sf.net's filters  
> and held up for moderation.  Occasionally a good mail is held up too  
> (in fact, the grandparent post was held up due to postmaster address  
> verification failure).  I try to take care to spot occasional good  
> mail in sf.net's held-for-approval queue; but I suppose accidents  
> could happen.


>>> I have been trying to mount a 1394 HD on my dev board with the  
>>> new  stack, and the device fails to mount. If I load the old  
>>> stack, the  device mounts and I am able to use the filesystem.
>> Cleary, the new stack should be able to mount the disk.
>
> Yes; could we see the dmesg in order to get this fixed?

Sure:

Here are my loaded modules:

$ lsmod
Module                  Size  Used by
firewire_sbp2          18276  0
firewire_ohci          27904  0
firewire_core          47620  2 firewire_sbp2,firewire_ohci
crc_itu_t               5148  1 firewire_core


and here is what happens in dmesg when I modprobe firewire_sbp2 with  
the drive attached:

[ 1649.108390] scsi4 : SBP-2 IEEE-1394
[ 1649.112112] firewire_sbp2: Workarounds for fw2.0: 0x2  
(firmware_revision 0x000223, model_id 0x000000)
[ 1649.323181] firewire_sbp2: fw2.0: logged in to LUN 0000 (0 retries)
[ 1655.594824] firewire_sbp2: fw2.0: sbp2_scsi_abort
[ 1665.598673] firewire_sbp2: fw2.0: sbp2_scsi_abort
[ 1665.603464] scsi 4:0:0:0: Device offlined - not ready after error  
recovery
[ 1667.606675] firewire_sbp2: fw2.0: orb reply timed out, rcode=0x11


If I then:

$ rmmod firewire_sbp2
$ rmmod firewire_ohci
$ rmmod firewire_core
$ rmmod crc_itu_t

and

$ modprobe ieee1394
$ modprobe sbp2
$ modprobe raw1394
$ modprobe ohci1394

I get:

[ 1867.679524] ohci1394: fw-host0: OHCI-1394 1.1 (PCI): IRQ=[21]   
MMIO=[90000000-900007ff]  Max Packet=[4096]  IR/IT contexts=[4/8]
[ 1868.983800] scsi5 : SBP-2 IEEE-1394
[ 1868.987514] ieee1394: sbp2: Workarounds for node 0-00:1023: 0x2  
(firmware_revision 0x000223, vendor_id 0x0090a9, model_id 0x000000)
[ 1870.002956] ieee1394: sbp2: Logged into SBP-2 device
[ 1870.008045] ieee1394: sbp2: Node 0-00:1023: Max speed [S400] - Max  
payload [2048]
[ 1870.017587] scsi 5:0:0:0: Direct-Access-RBC WD       1600JB  
External  2.23 PQ: 0 ANSI: 4
[ 1870.026514] sd 5:0:0:0: Attached scsi generic sg1 type 14
[ 1870.046397] sd 5:0:0:0: [sdb] 312581808 512-byte hardware sectors:  
(160 GB/149 GiB)
[ 1870.055720] sd 5:0:0:0: [sdb] Write Protect is off
[ 1870.063509] sd 5:0:0:0: [sdb] Write cache: enabled, read cache:  
enabled, doesn't support DPO or FUA
[ 1870.078991]  sdb: sdb1 sdb2
[ 1870.155292] sd 5:0:0:0: [sdb] Attached SCSI disk

and the device files are created and useable.

If you need any more information, or want me to check anything in  
specific, please let me know -- I'd be happy to do it. I am compiling  
the kernel for this machine, so I can add extra logging to sbp2 if  
required.

>
>>> I guess my question is -- where should I be putting my efforts --  
>>> into  trying to work with the new stack (because it is the  
>>> future), or using  the old stack (because it basically works).
>> Depends on your needs. If you just need it now, you'd obviously use  
>> the
>> old stack. However, the new stack is the future and mounting a disk
>> should be possible, also on PPC.
>
> If the new stack would be able to mount B.J.'s disk, then the new  
> stack would offer
>  - bigger transfer rates on FireWire 400,
>  - better host security (filtered physical DMA) and better device
>    security (per-node device files, type-dependent permissions policy
>    possible).
>
> There are also general benefits like more correct bus reset handling  
> and more compliant + interoperable IRM/BM implementation, and there  
> are a few nice features for userspace application programming ---  
> alas the latter can't be fully leveraged with libraw1394 since  
> libraw1394's API is a bit too low-level.  But the higher-level  
> library libdc1394 makes use of the extra features.

I noticed that the juju stack does not compute the Speed Map as bus  
master; ieee1394 does appear to do that. Is this something that is  
planned or desired.

Basically, my development is for an embedded solution, but a bunch of  
the work I am doing will probably eventually end up in FFADO, and may  
be more generically useful for folks. I would like to be working with  
the stuff that will be supported and developed in the future; of  
course, since my stuff is related to audio, I may run into some of the  
same issues that the FFADO folks are running into with the new stack  
as well. In any case, I am currently working with the new stack and  
will certainly do my best to ID and help fix any issues that I come  
across.

If there a specific procedures I should be following to make my  
communication more clear, please let me know.

Best regards,

B.J. Buchalter
	





