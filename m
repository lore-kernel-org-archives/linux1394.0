Message-ID: <44FD71D6.9060408@s5r6.in-berlin.de>
Date: Tue, 05 Sep 2006 14:47:18 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [Bug 6290] Re: use /dev/video1394, not /dev/raw1394
References: <20051229210749.29373.10214.malonedeb@gangotri.ubuntu.com>
	<200609031154.23602.dan@dennedy.org>
	<44FB5ECC.8010708@s5r6.in-berlin.de>
	<200609042351.16962.dan@dennedy.org>
In-Reply-To: <200609042351.16962.dan@dennedy.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Dan Dennedy wrote:
> On Sunday 03 September 2006 16:01, Stefan Richter wrote:

First another note to your patch: IMO it should also include a
modification of include/linux/capabilities.h. CAP_SYS_RAWIO and
CAP_SYS_ADMIN should get comments about their effect to raw1394.

BTW, when I set my plan in motion to add Documentation/ieee1394/ in a
distant future, we will certainly also address security topics there.

[...]
>> That said, I personally don't worry much about security of SBP-2 targets
>> as long as our SBP-2 initiator driver, on the local side, opens a wide
>> security hole due to its dependence on physical DMA. (To fix that for
> 
> But that is a separate issue, and we can at least protect local access to 
> memory through a capability requirement.

Agreed.

>> > @@ -701,6 +702,11 @@ static int handle_async_request(struct f
>> >         struct hpsb_packet *packet = NULL;
>> >         u64 addr = req->req.address & 0xffffffffffffULL;
>> >
>> > +       if (req->req.type != RAW1394_REQ_ASYNC_STREAM &&
>> > +           (addr - CSR_REGISTER_BASE) > CSR_SPEED_MAP_END &&
>> > +           !capable(CAP_SYS_RAWIO))
>> > +               return -EPERM;
>> > +
>> >         switch (req->req.type) {
>> >         case RAW1394_REQ_ASYNC_READ:
>> >                 DBGMSG("read_request called");
>>
>> Hmm. Correct me if I'm wrong, but without CAP_SYS_RAWIO,
>> [0 ... CSR1212_PRIVATE_SPACE_BASE) should be denied.
> 
> it is, right?
> 0xffffe0000000 - 0xfffff0000000 = 0xFFFFFFFFF0000000, which is greater than 
> 0x3000 and therefore denied.
> But if we want to allow access up to CSR1212_REGISTER_SPACE_END..

Hmm. Math is too hard; I am always helpless without pocket calculator or
python console in reach... So you are intentionally doing tricks with
underflowing uint_64. Given that this is security related code, I'd
prefer an expression that is more obvious to dummies like me. E.g.
	(addr < CSR_REGISTER_BASE ||
	 addr >= CSR_REGISTER_BASE + CSR_SPEED_MAP_END)

Plus further expressions if desired to other areas, like IIDC.

As mentioned, raw1394 could check if nodemgr knows about a certain unit
directory at the target node, then offer broader access. But:
[...]
> I was striving for something minimal. In that case, protecting integrity of 
> state is nice, but not the security issue that brings us here today. Also, I 
> want to be sensitive to performance impact of rule checks.

Fully agreed. With request for simple to read code though. Of course
device state may be considered security relevant too. But let us proceed
with actual improvements over what we had until now.

[...]
>> This is a gray area between CAP_SYS_ADMIN and CAP_SYS_RAWIO.
[...]
> I originally was thinking just CAP_SYS_RAWIO, but then I thought it might be 
> nice to separate I/O access issues from activities a daemon might perform 
> such as creating an AV/C subunit and using ARM for IEC 61883 plugs ala 
> ddr1394. Therefore, I see two tiers of restricted operations, so such an 
> application does not have to have broad access to addresses.

OK.

[...]
>> As a total newbie to Linux Capabilities I just learned the
>> following: Linux, in absence of fancy security extensions like SELinux,
>> requires something to run as root, than lets it voluntary drop
>> capabilities. 
> 
> That's one way that fits in with typical userspace environment.
> 
>> OTOH capabilities cannot be raised. So, 
> 
> realtime-lsm raises capabilities 

This counts as "fancy security extension". ;-)

>>  - /dev/raw1394 would be, for example, owned by root:root and had 600
>>    as permissions.
>>  - Kino would be installed suid root, or had to be run as root. Kino
>>    would be programmed to drop all capabilities right after it started.
>>  - Same with a bunch of other apps, typically in the audio/video field.
> 
> That is NOT what I want.

Yes, it would be very awkward and probably not acceptable to many
distributors and admins.

> I want /dev/raw1394 to be read/write to users by 
> default and work with AV/C and IIDC cameras and audio interfaces without any 
> capabilities. The capabilities in raw1394 then create a sandbox for these 
> users and restrict their field of play. What you describe would be something 
> required by, e.g., SBP-2 target (Endpoint) or ddr1394. The idea is to drop 
> all capabilities except CAP_SYS_ADMIN, so the app does not have all the 
> capabilities of root.
[...]

I surely got it totally wrong how capabilities work. Do non-root users'
processes run with all capability flags off, and only root's processes
with all (inherited) capability flags on? Kino and Co. would of course
not be installed suid-root then, nor would they have to be modified to
explicitly drop capabilities.

Thanks,
-- 
Stefan Richter
-=====-=-==- =--= --=-=
http://arcgraph.de/sr/



