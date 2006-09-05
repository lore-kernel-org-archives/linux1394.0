From: Dan Dennedy <dan@dennedy.org>
Subject: Re: [Bug 6290] Re: use /dev/video1394, not /dev/raw1394
Date: Mon, 4 Sep 2006 23:51:16 -0700
References: <20051229210749.29373.10214.malonedeb@gangotri.ubuntu.com>
	<200609031154.23602.dan@dennedy.org>
	<44FB5ECC.8010708@s5r6.in-berlin.de>
In-Reply-To: <44FB5ECC.8010708@s5r6.in-berlin.de>
MIME-Version: 1.0
Message-Id: <200609042351.16962.dan@dennedy.org>
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Sunday 03 September 2006 16:01, Stefan Richter wrote:
> Dan Dennedy wrote:
> I see roughly two approaches to async read/write/lock requests:
>  - Lax security towards devices. Have a basic set of restrictions
>    independently of which applications are present on devices.

This is the way I was leaning until I started reviewing details of SBP-2 and 
IIDC.

>  - High security towards devices. Deny all per default (except for
>    privileged users of course). Allow certain requests if the
>    destination node exposes certain well-known units.
>
> I think an in-between approach which would deny certain requests if
> certain well-known units are recognized (IOW would allow such requests
> if such units were not recognized) does not make too much sense from the
> security POV.

I don't mind denying all non-fs access to SBP-2, but IIDC follows a similar 
pattern of using an offset address defined in config ROM. It would be nice 
not to require certain capability to use IIDC.

> That said, I personally don't worry much about security of SBP-2 targets
> as long as our SBP-2 initiator driver, on the local side, opens a wide
> security hole due to its dependence on physical DMA. (To fix that for

But that is a separate issue, and we can at least protect local access to 
memory through a capability requirement.

> > @@ -701,6 +702,11 @@ static int handle_async_request(struct f
> >         struct hpsb_packet *packet = NULL;
> >         u64 addr = req->req.address & 0xffffffffffffULL;
> >
> > +       if (req->req.type != RAW1394_REQ_ASYNC_STREAM &&
> > +           (addr - CSR_REGISTER_BASE) > CSR_SPEED_MAP_END &&
> > +           !capable(CAP_SYS_RAWIO))
> > +               return -EPERM;
> > +
> >         switch (req->req.type) {
> >         case RAW1394_REQ_ASYNC_READ:
> >                 DBGMSG("read_request called");
>
> Hmm. Correct me if I'm wrong, but without CAP_SYS_RAWIO,
> [0 ... CSR1212_PRIVATE_SPACE_BASE) should be denied.

it is, right?
0xffffe0000000 - 0xfffff0000000 = 0xFFFFFFFFF0000000, which is greater than 
0x3000 and therefore denied.
But if we want to allow access up to CSR1212_REGISTER_SPACE_END..

> CSR_REGISTER_BASE + [CSR_STATE_CLEAR ... CSR_CONFIG_ROM) may be
> readable, except for
> CSR_REGISTER_BASE + [CSR_BANDWIDTH_AVAILABLE ...
> CSR_CHANNELS_AVAILABLE+8) which may be fully accessible.

ideally, for protecting integrity

> I am not sure about CSR_REGISTER_BASE + [CSR_BROADCAST_CHANNEL ...
> CSR_BROADCAST_CHANNEL+4). Some pre-1394a firmwares are known to lock up
> if a write request goes to this 1394a register. Read access should be
> harmless.

ok

> [CSR_REGISTER_BASE + CSR_CONFIG_ROM ... CSR_SPEED_MAP_END) look like
> they could be made fully accessible, although I don't know if there are
> protocols which put sensitive registers in there.

IEC 61883-1 plugs map in at offset 0x900

> I am not sure about [CSR1212_PRIVATE_SPACE_BASE ... CSR_REGISTER_BASE)
> and of CSR_REGISTER_BASE + CSR_SPEED_MAP_END ... CSR1212_ALL_SPACE_END).

IIDC maps into CSR1212_UNITS_SPACE, e.g. offset 0xf00000 to register base

> Within the latter, SBP-2 and SBP-3 targets locate the sensitive
> management agent registers and command block agent registers from
> CSR_REGISTER_BASE + 0x0000_0001_0000 onwards.

I was striving for something minimal. In that case, protecting integrity of 
state is nice, but not the security issue that brings us here today. Also, I 
want to be sensitive to performance impact of rule checks.

> >         case RAW1394_REQ_PHYPACKET:
> > +               if (!capable(CAP_SYS_ADMIN))
> > +                       return -EPERM;
>
> This is a gray area between CAP_SYS_ADMIN and CAP_SYS_RAWIO. Given how
> broadly used CAP_SYS_ADMIN already is, CAP_SYS_RAWIO may be preferable.
> In light of that, what about using CAP_SYS_RAWIO for all other dangerous
> ops too, i.e. for local ROM manipulation and ARM?

What you point out is a shortcoming of the granularity of capabilities. Some 
have described them as granular, when they are in fact not granular enough.

I originally was thinking just CAP_SYS_RAWIO, but then I thought it might be 
nice to separate I/O access issues from activities a daemon might perform 
such as creating an AV/C subunit and using ARM for IEC 61883 plugs ala 
ddr1394. Therefore, I see two tiers of restricted operations, so such an 
application does not have to have broad access to addresses.

> RAW1394_REQ_RESET_BUS should be restricted too.

agreed, as CAP_SYS_ADMIN

> > The biggest drawback to capabilities is lack of usability for running
> > something with a capability when not root.
>
> OK. As a total newbie to Linux Capabilities I just learned the
> following: Linux, in absence of fancy security extensions like SELinux,
> requires something to run as root, than lets it voluntary drop
> capabilities. 

That's one way that fits in with typical userspace environment.

> OTOH capabilities cannot be raised. So, 

realtime-lsm raises capabilities 

>  - /dev/raw1394 would be, for example, owned by root:root and had 600
>    as permissions.
>  - Kino would be installed suid root, or had to be run as root. Kino
>    would be programmed to drop all capabilities right after it started.
>  - Same with a bunch of other apps, typically in the audio/video field.

That is NOT what I want. I want /dev/raw1394 to be read/write to users by 
default and work with AV/C and IIDC cameras and audio interfaces without any 
capabilities. The capabilities in raw1394 then create a sandbox for these 
users and restrict their field of play. What you describe would be something 
required by, e.g., SBP-2 target (Endpoint) or ddr1394. The idea is to drop 
all capabilities except CAP_SYS_ADMIN, so the app does not have all the 
capabilities of root. (I am learning about this too, so correct me if you 
think I am wrong.)

>  - Gscanbus would be run as root.

Um, for certain things to work, yes, but a lot should work without the 
capabilities that root has.

> That's what a desktop-oriented distribution on top of plain Linux could
> look like, out of the box. Admins might prefer to change that, e.g. work
> with group ownership of raw1394, then loosing the benefit of
> capabilities based filtering of operations through raw1394. Right?
> Wrong? --- This is of course a severely limited concept. So...

Wrong, if I understand you correctly, because capabilities controls are always 
active regardless of /dev/raw1394 permissions and who is accessing it. Just 
some users have a certain capability and others don't.

> > Here is what the pro audio community is doing to accomodate it:
> > http://realtime-lsm.cvs.sourceforge.net/realtime-lsm/realtime-lsm/
>
> ...what we would like to have for raw1394 would be a
> CAP_HARMLESS_1394_OPS and an interface like realtime-lsm which grants
> this capability to selected non-root users or groups...?

Since capabilities use a bitmap, the set of capabilities is intentionally 
limited. 
As for realtime-lsm, that was purely an example. The userspace administration 
interfaces for capabilities policies are controversial and nothing has 
established itself as the defacto standard. The applications that require 
these capabilities and raw1394 will have to figure out what to do if they do 
not want to require running as root.




