MIME-Version: 1.0
In-Reply-To: <20110828111954.6661f012@stein>
References: <CAKjFQhuFpN4sjgce-ANtGtLO9MXANJE5w2J7tscJg0QSTodtcw@mail.gmail.com>
	<20110828111954.6661f012@stein>
Date: Sun, 28 Aug 2011 09:59:42 -0700
Message-ID: <CAKjFQht24Ev1uA8E7gO7Fjps9vVRRrjVnFifxfrXyt7vCg5j9Q@mail.gmail.com>
Subject: Re: Unstable connection using JMicron controller
From: Chase Douglas <chasedouglas@gmail.com>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Sun, Aug 28, 2011 at 2:19 AM, Stefan Richter
<stefanr@s5r6.in-berlin.de> wrote:
> On Aug 27 Chase Douglas wrote:
>> I am trying to use a PACE RNG-110 cable receiver for MythTV using a
>> JMicron firewire card [1]. Unfortunately, whenever I try to use the
>> firewire card through MythTV it usually freezes, causing me to rmmod
>> firewire-ohci. Sometimes the rmmod deadlocks, requiring me to reboot.
>
> This is all normal and expected with JMicron controllers. =A0These
> controller hangs happen less frequently if isochronous and asynchronous
> traffic are not mixed, but they ultimately cannot be avoided. =A0The solu=
tion
> is to use a real FireWire controller instead. =A0MS Windows users experie=
nce
> similar issues with JMicron controllers, by the way.
>
> rmmod or modprobe -r being stuck is because fw_core_remove_card() sleeps
> until all references to the fw_card instance are given up by upper layers.
> If the controller malfunctions, references may be around forever under
> some circumstances. =A0fw_core_remove_card() should be rewritten to conti=
nue
> with card shutdown, only keeping the fw_card structure in memory if there
> are still references. =A0Then, firewire-ohci can be unloaded, though usua=
lly
> not firewire-core. =A0This requires that (a) struct fw_card deallocation =
is
> done in firewire-core instead of firewire-ohci, (b) fw_core_remove_card
> cancels all card work items, (c) we come up with a workable scheme to shut
> down isochronous I/O contexts.

That sounds like more work than I am interested in attempting right
now :(, given that I have found a workaround (below).

>> I have tested Ubuntu 10.10 and 11.04 kernels (2.6.35 and 2.6.38
>> -stable series) and the mainline kernel as of today. Normally nothing
>> is output in the syslog when the bug occurs, but using the mainline
>> kernel I got the following:
>>
>> firewire_ohci: DMA context IR0 has stopped, error code:
>> evt_descriptor_read
>
> Interesting. =A0I don't remember anybody to have reported a log message w=
hen
> a JMicron controller locked up or to have seen it myself with my JMB381.
> This message was added only recently though, in kernel 2.6.39, and I may
> have not paid close attention to how my JMB381 misbehaves in detail (gets
> old very fast, and I have a bunch of other controllers which I use much
> more often than the JMicron one). =A0ContextControl.eventCode =3D
> evt_descriptor_read means "An unrecoverable error occurred while the Host
> Controller was reading a descriptor block."
> (https://ieee1394.wiki.kernel.org/index.php/Specifications#1394_Open_Host=
_Controller_Interface_Specification)

I tested out the old 1394 stack in the Maverick kernel (2.6.35 -stable
series) and it emitted an error message to that effect. Something like
"unrecoverable error". So this doesn't seem to be a new error, just an
error that wasn't noticed in the new stack.

> Perhaps we can come up with some kind of watchdog that performs a software
> reset of JMB38x when there is reason to believe that it has locked up
> again. =A0E.g., periodically read ContextControl of the asynchronous DMAs
> and of the currently used isochronous DMAs, and act on any unrecoverable
> error. =A0I don't know though whether a lockup will always be accompanied=
 by
> an error value in ContextControl.eventCode.

The current code already detects the error event, but it has a TODO
comment to actually do something useful with the information :). If
it's easy to reset the state of the hardware, I'd be happy to try
adding it to that path.

Now the somewhat good part: I noticed that test-mpeg2 from libiec61883
always worked without any issues. Then I noticed that I was having
issues if the MythTV firewire thread was held up due to some extra
code I've been working on to generate MPEG2-TS PSI packets on the fly.
I experimented by adding a one second delay in the recv loop in
test-mpeg2 and the card hung immediately. I then bumped the default
number of buffered packets so that there was enough to buffer more
than one second of the stream and the card was fine. Finally, I hacked
MythTV to use a larger buffer and now things are much more stable. I
can now watch tv, and it hasn't died on me again in the past few
hours.

Maybe somewhere we need to drain some packet buffer if it gets filled?
I've tried to look through libraw1394 and the firewire stack in the
kernel, but I haven't had enough time to figure it out yet. Any ideas?

Thanks!

-- Chase



