Message-ID: <46a038f9050530005472a0f452@mail.gmail.com>
From: Martin Langhoff <martin.langhoff@gmail.com>
Reply-To: Martin Langhoff <martin.langhoff@gmail.com>
Subject: Re: PL3507 and testing Al Viro's patch
In-Reply-To: <4299E931.8030406@s5r6.in-berlin.de>
Mime-Version: 1.0
References: <46a038f9050528042830d7d535@mail.gmail.com>
	 <46a038f90505290629249a53d2@mail.gmail.com>
	 <4299E931.8030406@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon May 30 00:55:10 2005
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

> sbp2's sbp2_parse_unit_directory() parses the config ROM and prints a
> firmware revision value if debug logging is enabled or
> force_inquiry_hack=3D1 was given. Whether this value helps for this
> specific problem is another question.
>=20
> BTW, there is also a ROM field that should identify the command set that
> is implemented by a unit. Units which implement RBC (and are therefore
> affected by Al Viro's patch) should feature a sbp2_command_set of
> 0x104D8. But I am not sure whether this value is unique to RBC. AFAIU,
> the command set is identified later by the scsi driver from the response
> to the inquiry command, i.e. not by evaluating the config ROM.

Haven't spotted either in the logs but may well be that I'm thick.=20

I'm generating a bunch of extracts of my kern.log showing a few
sessions with 2.6.11 with latest ieee plus patches, and a separate set
with latest 2.6.11.9 (vanilla) and 2.6.11.9 w latest ieee if I have
time.

I'll post them and provide links.

> >> (I have a PL3507 based enclosure myself but
> >> it worked well so far. Seems I got one with proper firmware.)

I just stole a Win32 machine from a cow-orker and did the firmware
dance. Seems I had a really old firmware (2003/04) and now I have the
latest I could find -- 2004/12/09. Took a bit of fiddling. You have to
use an older updater to get it to a particular revision, and only then
you can use the current updater to get it to a current revision.

The rom update protocol has obviously changed.=20

> Maybe I give the
> ieee1394diag utility a try next week.

ieee1394diag has some weird configure scripts that tell me that my cpp
is broken. Bah.

> I am running kernel.org's Linux 2.6.11.5 with 1394 drivers at revision
> 1284. It works quite well with a few different SBP-2 devices except for
> the usual problems of nodemgr to handle bus resets, the unnerving
> inability of sbp2 and the scsi drivers to manage device removals, and
> rare data transfer problems (but not whith the Prefect II so far) which
> were very problably hardware related.

Cool. I'm shooting for 2.6.11.9, but may downgrade to match your revision.=
=20

> It's a preemptible uni-processor kernel on an AMD Athlon PC.

Interesting. I'm compiling with preemptible as well now. Won't try and
run an AMD kernel on this box though.

> > The device is working perfectly
> > with MacOSX -- and it seems that the SBP2 driver is part of Darwin. Is
> > that useful?
>=20
> I assume you tried OS X on the same machine. That would mean the
> hardware/ firmware is OK or OS X is able to cope with any hardware/
> firmware flaws.

Yep. I dual boot quite a bit. Performance under OSX is good.=20
=20
more to come...


martin



