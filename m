Message-ID: <46a038f90505290629249a53d2@mail.gmail.com>
From: Martin Langhoff <martin.langhoff@gmail.com>
Reply-To: Martin Langhoff <martin.langhoff@gmail.com>
Subject: Re: PL3507 and testing Al Viro's patch
In-Reply-To: <46a038f9050528042830d7d535@mail.gmail.com>
Mime-Version: 1.0
References: <46a038f9050528042830d7d535@mail.gmail.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun May 29 06:29:57 2005
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Thanks for the quick reply Stefan! My notes follow...

> Seems all quite arbitrary to me.

Agreed.=20

>  - Try to verify that it is not a hardware problem (noisy connectors,
>   cables, boards; overheating enclosure...) Linux' sbp2/scsi couple has
>    weak capabilities of error recovery, so you need flawless hardware.

Hmmm. I don't have another PL3507. I do have access to a different
drive enclosure that I suspect is using the Oxford chipset.

>  - Look for decent firmware for the PL3507. Maybe you find pointers in
>    the linux1394-user or -devel list archive.

I did find an archive with firmware downloads, offered by Prolific
themselves. Unfortunately, I don't know how to apply them from my Mac
-- they come with a nice Windows utility for that. The drive works
A-OK under USB so I can patch it via usb if anyone could point me to a
linux or osx utility.

The other thing is... I don't know how to query the enclosure for the
version string of the firmware.

>  - Narrow down at which level problems begin: Are ieee1394/ohci1394
>   logging anything suspicious? Is sbp2 reporting aborted commands? Or
>   are the problems beginning at the SCSI commands' and responses'
>    level?

Definitely sbp2 command aborted, followed by the scasi layer reporting
that it can't read the disk partition table, and then the device is
offlined. One thing that would be just perfect is a log of a *correct*
session. Right now I am not sure how a successful session looks in the
(verbose) logs, so it's pretty hard to tell where we deviate.

>  - How does it work under Linux 2.4? Many distributions still offer
>    optional kernel 2.4 packages, so you might be able to test this
>    without much trouble. Interaction between sbp2 and scsi under Linux
>    2.4 is messy, but it seems not to be that horrible mess it is under
>    Linux 2.6. (This would be another clue whether it is Linux' fault or
>    PL3507 weirdness.)

I'll try 2.4 in a couple of days. There are a few bits of this
hardware that seem to like 2.6 better, AFAIK, so I have a good
incentive to test bits and pieces on 2.6 ;)

> I am afraid there are so little resources here for maintenance of sbp2=20
> that getting it to work with such flawed products, as many Prolific=20
> based ones are, is utopian. Linux is not the only OS which struggles=20
> whith many of these devices. (I have a PL3507 based enclosure myself but=
=20
> it worked well so far. Seems I got one with proper firmware.)

Can you tell me more about what firmware you've got, and what kernel
versions you've been successful with? The device is working perfectly
with MacOSX -- and it seems that the SBP2 driver is part of Darwin. Is
that useful?

Now... following to your 2nd email...

> 1.) Depending on the firmware of the SBP-2 bridge, the=20
> ...
> Thus you should be able to determine whether you need the parameter or no=
t.

I saw nothing related to the force inquiry_hack in the logs. I'll
recheck the source and see if it's consistent with what you're
describing.

> 2.) Similar to force_inquiry_hack, the serialize_io parameter is meant=20
> for interoperation with some faulty firmwares. However it became evident=
=20
> that this parameter may also mask bugs in the drivers. Some time ago=20
> there were one or two driver revisions at which this parameter "fixed"=20
> the driver --- absolutely, not gradually like you wrote. Is your=20
> assessment that serialize_io=3D1 improves the situation based on repeated=
=20
> tests or may it have been mere coincidence?

Well... I never got to mount the drive, so I can't really tell you
that much. With serialize_io I do get further on the 2nd attempt (1st
attempt always fails). The most I got was to actually have /dev/sda
registered, and then soon offlined. This happened with vanilla
2.6.11.1, newer code and Al Viro's patch looked better in the logs,
but I never got to have /dev/sda.

I did go through the code in SBP2, trying to follow the patches to
understand whether things made sense, and whether there were any more
tunable parameters I could try. But I'm not familiar with the protocol
at all. Is it useful if I post the logs for different attempts
somewhere?

Thanks a lot for your time. I'd really like to get this going -- and
at least document what firmware/driver combinations are workable.
Shouldn't be this hard ;)

cheers,


martin
BTW, I'm not subscribed to the list. CC'ing me would be a great
courtesy, thanks!



