Message-ID: <44FB5ECC.8010708@s5r6.in-berlin.de>
Date: Mon, 04 Sep 2006 01:01:32 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [Bug 6290] Re: use /dev/video1394, not /dev/raw1394
References: <20051229210749.29373.10214.malonedeb@gangotri.ubuntu.com>
	<20060903092431.30936.1947.malone@gandwana.ubuntu.com>
	<200609031154.23602.dan@dennedy.org>
In-Reply-To: <200609031154.23602.dan@dennedy.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Dan Dennedy wrote:
[...]
> As I looked into details of proper sanctioning of register address space for 
> SBP-2 (not safe) and IIDC (safe), I see the need for this because their 
> configrom defines their register base. 
> 
> Do you think it is correct to say, for asynch transations, anything greater 
> than or equal to CSR_REGISTER_BASE except if SBP-2 node is safe?

I have to check. But I actually don't have other application-level specs
than what is openly available online, which is AFAIK just SBP-2, SBP-3,
and RFC-2734 alias IPv4 over 1394. (I haven't read the latter yet.)

I see roughly two approaches to async read/write/lock requests:
 - Lax security towards devices. Have a basic set of restrictions
   independently of which applications are present on devices.
 - High security towards devices. Deny all per default (except for
   privileged users of course). Allow certain requests if the
   destination node exposes certain well-known units.

I think an in-between approach which would deny certain requests if
certain well-known units are recognized (IOW would allow such requests
if such units were not recognized) does not make too much sense from the
security POV.

That said, I personally don't worry much about security of SBP-2 targets
as long as our SBP-2 initiator driver, on the local side, opens a wide
security hole due to its dependence on physical DMA. (To fix that for
x86 and PPC32, we have to debug some hard lockups. To fix it for all
architectures, we have to implement an engine that tracks DMA mappings
of the request buffers. The better performing but less secure
alternative of dynamically per-node-filtered physical DMA seems easier
to implement. Having both alternatives available would be best.)

Whatever. SBP-2 target security looks like one of the more theoretical
security issues.

> What I have right now is simple:

Nice. I didn't know it could be this straightforward.

[...]
> @@ -701,6 +702,11 @@ static int handle_async_request(struct f
>         struct hpsb_packet *packet = NULL;
>         u64 addr = req->req.address & 0xffffffffffffULL;
> 
> +       if (req->req.type != RAW1394_REQ_ASYNC_STREAM &&
> +           (addr - CSR_REGISTER_BASE) > CSR_SPEED_MAP_END &&
> +           !capable(CAP_SYS_RAWIO))
> +               return -EPERM;
> +
>         switch (req->req.type) {
>         case RAW1394_REQ_ASYNC_READ:
>                 DBGMSG("read_request called");

Hmm. Correct me if I'm wrong, but without CAP_SYS_RAWIO,
[0 ... CSR1212_PRIVATE_SPACE_BASE) should be denied.

CSR_REGISTER_BASE + [CSR_STATE_CLEAR ... CSR_CONFIG_ROM) may be
readable, except for
CSR_REGISTER_BASE + [CSR_BANDWIDTH_AVAILABLE ...
CSR_CHANNELS_AVAILABLE+8) which may be fully accessible.

I am not sure about CSR_REGISTER_BASE + [CSR_BROADCAST_CHANNEL ...
CSR_BROADCAST_CHANNEL+4). Some pre-1394a firmwares are known to lock up
if a write request goes to this 1394a register. Read access should be
harmless.

[CSR_REGISTER_BASE + CSR_CONFIG_ROM ... CSR_SPEED_MAP_END) look like
they could be made fully accessible, although I don't know if there are
protocols which put sensitive registers in there.

I am not sure about [CSR1212_PRIVATE_SPACE_BASE ... CSR_REGISTER_BASE)
and of CSR_REGISTER_BASE + CSR_SPEED_MAP_END ... CSR1212_ALL_SPACE_END).
Within the latter, SBP-2 and SBP-3 targets locate the sensitive
management agent registers and command block agent registers from
CSR_REGISTER_BASE + 0x0000_0001_0000 onwards.

The sbp2 initiator driver currently puts its status FIFO somewhere above
the "low address space" (OHCI lingo). Everything else is exposed in
(0...0x0000_ffff_ffff], i.e. 32bit DMA range. The latter is usually
backed by physical DMA; some OHCI chips allow for a wider range than
that. We could change sbp2 to put the status FIFO beneath CSR space. Of
course it does so already unless something else allocated everything
below the CSRs.

I have to check eth1394.

[...]
>         case RAW1394_REQ_PHYPACKET:
> +               if (!capable(CAP_SYS_ADMIN))
> +                       return -EPERM;

This is a gray area between CAP_SYS_ADMIN and CAP_SYS_RAWIO. Given how
broadly used CAP_SYS_ADMIN already is, CAP_SYS_RAWIO may be preferable.

In light of that, what about using CAP_SYS_RAWIO for all other dangerous
ops too, i.e. for local ROM manipulation and ARM?

RAW1394_REQ_RESET_BUS should be restricted too.

[...]
> The biggest drawback to capabilities is lack of usability for running 
> something with a capability when not root.

OK. As a total newbie to Linux Capabilities I just learned the
following: Linux, in absence of fancy security extensions like SELinux,
requires something to run as root, than lets it voluntary drop
capabilities. OTOH capabilities cannot be raised. So,
 - /dev/raw1394 would be, for example, owned by root:root and had 600
   as permissions.
 - Kino would be installed suid root, or had to be run as root. Kino
   would be programmed to drop all capabilities right after it started.
 - Same with a bunch of other apps, typically in the audio/video field.
 - Gscanbus would be run as root.
That's what a desktop-oriented distribution on top of plain Linux could
look like, out of the box. Admins might prefer to change that, e.g. work
with group ownership of raw1394, then loosing the benefit of
capabilities based filtering of operations through raw1394. Right?
Wrong? --- This is of course a severely limited concept. So...

> Here is what the pro audio community is doing to accomodate it:
> http://realtime-lsm.cvs.sourceforge.net/realtime-lsm/realtime-lsm/

...what we would like to have for raw1394 would be a
CAP_HARMLESS_1394_OPS and an interface like realtime-lsm which grants
this capability to selected non-root users or groups...?
-- 
Stefan Richter
-=====-=-==- =--= ---==
http://arcgraph.de/sr/



