Message-ID: <4A79C87F.5060303@s5r6.in-berlin.de>
Date: Wed, 05 Aug 2009 19:59:27 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: New Stack or Old Stack on PPC
References: <5E83C7A2-A17E-4B03-A794-89210C2FC652@mhlabs.com>
	<20090805125345.GZ10404@ltw.loris.tv>
In-Reply-To: <20090805125345.GZ10404@ltw.loris.tv>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Adrian Knoth <adi@drcomp.erfurt.thur.de>
Cc: linux1394-devel@lists.sourceforge.net

Adrian Knoth wrote:
> On Tue, Aug 04, 2009 at 05:38:50PM -0400, B.J. Buchalter wrote:
> 
>> Hi folks,
> 
> Hi!
> 
>> I reported a bug on the list with a patch for libraw1394 w.r.t.  
>> firewire-core, but received no comment about it.
> 
> Huu? I just checked my archive, and I only see one other message from
> you ("Problem on bus topology change in 2.6.30/juju/libraw1394 on PPC"),

Yes, I have this post still in my inbox and want to look into it.

> but none with a patch.
> 
> I don't see a bug report, either.
> 
> Normally, if you post a bug report (to the kernel's bug tracker or
> probably even to this list, it's low traffic), s5s6 comes along and
> fixes it. ;)

Well, processing time has been going up lately.

> In case of libraw1394 patches, somebody, i.e. s5r6, would review it and
> forward it to Dan Dennedy who runs the libraw1394 repository.
> 
> I did this some months ago, no problems back then.
> 
> 
> Perhaps your mail got lost on the way. If reposting doesn't help, feel
> free to send the patch to me directly. I can test it, forward it to the
> list and so on.

There is always a good deal of spam being caught in sf.net's filters and 
held up for moderation.  Occasionally a good mail is held up too (in 
fact, the grandparent post was held up due to postmaster address 
verification failure).  I try to take care to spot occasional good mail 
in sf.net's held-for-approval queue; but I suppose accidents could happen.

>> I have been trying to mount a 1394 HD on my dev board with the new  
>> stack, and the device fails to mount. If I load the old stack, the  
>> device mounts and I am able to use the filesystem.
> 
> Cleary, the new stack should be able to mount the disk.

Yes; could we see the dmesg in order to get this fixed?

IME, the new stack is actually more robust WRT SBP-2 login and somewhat 
more friendly to buggy SBP-2 firmwares than the old stack nowadays. 
However, the new stack surely hasn't been subjected to the whole lot of 
different device combinations as the old one, so there may still be 
surprises.  (Although at least SBP-2 device coverage should be quite 
broad by now.)

>> It is not clear to me if this is just a problem with the new stack's  
>> SBP2 in general, or if it is more specifically an endian problem  
>> (since I am running this on PPC and not intel).
> 
> We'd need to find out.

The guys at Red Hat ran the new stack on PPC boxes too; also, the source 
code of the new stack is completely annotated regarding which data are 
CPU endian, big endian, or little endian, while the old stack is not 
annotated in this regard.  This makes reading and statically checking 
the new stack for endianess bugs a lot easier.  Still, we could have 
missed something.

>> I guess my question is -- where should I be putting my efforts -- into  
>> trying to work with the new stack (because it is the future), or using  
>> the old stack (because it basically works).
> 
> Depends on your needs. If you just need it now, you'd obviously use the
> old stack. However, the new stack is the future and mounting a disk
> should be possible, also on PPC.

If the new stack would be able to mount B.J.'s disk, then the new stack 
would offer
   - bigger transfer rates on FireWire 400,
   - better host security (filtered physical DMA) and better device
     security (per-node device files, type-dependent permissions policy
     possible).

There are also general benefits like more correct bus reset handling and 
more compliant + interoperable IRM/BM implementation, and there are a 
few nice features for userspace application programming --- alas the 
latter can't be fully leveraged with libraw1394 since libraw1394's API 
is a bit too low-level.  But the higher-level library libdc1394 makes 
use of the extra features.

> So if you like to help sorting this out, we'd happily give it a whirl.
> 
>> Are there any specific downsides to the new stack?
> 
>    http://ieee1394.wiki.kernel.org/index.php/Juju_Migration#Compatibility_and_stability
> 
> 
>> Are bug reports appreciated and acted upon, or is FireWire sort of on  
>> hold here?
> 
> No, absolutely not. Please post. ;)
> 
> 
> HTH
> 

Indeed.
-- 
Stefan Richter
-=====-==--= =--- --=-=
http://arcgraph.de/sr/



