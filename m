From: Michael Brade <brade@informatik.uni-muenchen.de>
Subject: Re: sbp2: sbp2util_node_write_no_wait failed
References: <200510241451.27320.brade@informatik.uni-muenchen.de> <200511050136.36245.brade@informatik.uni-muenchen.de> <436CAC30.4070804@s5r6.in-berlin.de>
In-Reply-To: <436CAC30.4070804@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: multipart/signed;
  boundary="nextPart2641530.tdrn9qBUAg";
  protocol="application/pgp-signature";
  micalg=pgp-sha1
Content-Transfer-Encoding: 7bit
Message-Id: <200511051657.04491.brade@informatik.uni-muenchen.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Nov  5 07:55:50 2005
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-user@lists.sourceforge.net, linux1394-devel@lists.sourceforge.net

--nextPart2641530.tdrn9qBUAg
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

On Saturday 05 November 2005 13:57, you wrote:
> Michael Brade wrote:
> > Ok, fair enough, however, you didn't tell me yet what to do next...
>
> I hope my lack of insight didn't come across as lack of manners. :-)
LOL, not in the least.

> It is mysterious though why it happens only with writes, not with reads.
Ok, I will try to do some more aggressive reading then, let's see if I can=
=20
reproduce this error then as well.

> BTW, when you replaced the Prolific based enclosure by an Oxford 911
> based one, did you check what's actually on the bridge board? Some
> Prolific firmwares show strings in their config ROM that look similar to
> what a OXFW911 firmware would show.
Yup, I checked, there was a PL-3507 chip on it, no Oxford(compatible) chips=
.=20
If that's not what you mean, I still have the firmware image around and I c=
an=20
send it to you if you want.

> Google shows 158 hits for "aborting sbp2 command" +
> "sbp2util_node_write_no_wait failed" but 1370 hits for "aborting sbp2
> command" alone.
Mmh. I guess I should have tried that as well :-} I skimmed through a few o=
f=20
them, and it seems either it's an older report (< 2.6.14) and/or=20
serialize_io=3D1 cured the problem. I actually tried it with 2.6.13 at firs=
t=20
and got the exact same messages as well (only "aborting sbp2 command", no=20
write_no_wait errors). I didn't report them though since I saw that there w=
as=20
a new kernel with some changes in the sbp2 at that time. After the upgrade=
=20
the error changed and that's where we are now. So I'd tend to think those o=
ld=20
reports without the write_no_wait failure might not be valid anymore.

> At least the particular problem that tlables may be exhausted when sbp2
> tries to ring the doorbell is now a well-known problem, thanks to your
> really good debugging work. You are right, we should try the best to
> solve this problem right now, given that you and your system are now
> available for testing. What I said above was because I am afraid of the
> consequences of my idea of a solution. Maybe a more relaxed attitude
> would be more productive. :-)
Hehe, if you say so ;-)

> I will work on the workqueue idea during 2nd half of next week. (At
> least I hope to be able to do so.)=20
Great, take your time! I'm looking forward to trying your solution.

> Of course if you or anybody else has=20
> something to contribute or has an idea for a better approach, the better.
I wish I had... I have problems understanding the tlabel code and its=20
connections already, I really lack too much of the basics regarding kernel=
=20
development and SCSI/IEEE1394/SBP2 :-(

Cheers,
--=20
Michael Brade;                 KDE Developer, Student of Computer Science
  |-mail: echo brade !#|tr -d "c oh"|s\e\d 's/e/\@/2;s/$/.org/;s/bra/k/2'
  =B0--web: http://www.kde.org/people/michaelb.html

KDE 3: The Next Generation in Desktop Experience

--nextPart2641530.tdrn9qBUAg
Content-Type: application/pgp-signature

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.2 (GNU/Linux)

iD8DBQBDbNZQdK2tAWD5bo0RAkUYAKCtzdz/E9XBcTOr57gLRJlP0icqugCg3Qlw
pPGVYdWasumpyM9dU8iJwTE=
=eapx
-----END PGP SIGNATURE-----

--nextPart2641530.tdrn9qBUAg--



