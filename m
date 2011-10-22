Date: Sat, 22 Oct 2011 11:55:23 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: ack-busy handling for old Panasonic-based camcorders
Message-ID: <20111022115523.18891f2d@stein>
In-Reply-To: <CABBVo1nx7Km4a5sgiOwPawiHFVn__M-db468+6QJDrVFWZi2Mw@mail.gmail.com>
References: <20111019132536.4aa84f05@stein>
	<CABBVo1nx7Km4a5sgiOwPawiHFVn__M-db468+6QJDrVFWZi2Mw@mail.gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net

On Oct 19 Dan Dennedy wrote:
> On Wed, Oct 19, 2011 at 4:25 AM, Stefan Richter
> <stefanr@s5r6.in-berlin.de> wrote:
> > Hi Dan,
> >
> > to follow-up on the discussion in August, I finally (a) refreshed the
> > earlier libraw1394 patch which adds ack-busy retries to all blocking
> > transaction APIs, (b) wrote alternative patches for libiec61883 and
> > libavc1394/librom1394 which only increase the retry delays that are
> > already present at these higher levels.
> >
> > I am sending these 1 versus 2 patches in replies to this posting. =C2=
=A0Shall I
> > commit the former patch to libraw1394, or would you rather take the lat=
ter
> > two into libiec61883 and libavc1394/librom1394?
>=20
> Heh, well, I already tested the libraw1394 patch and gave a positive
> report on that approach.

Right, I'm a bit slow on the uptake.  Wasn't sure how definite it was.

> So, let's just go with that. I think more
> distros will be inclined to update libraw1394 than the other two.
> However, it should be noted that this alone is not a cure-all for
> dvgrab and Kino with my ill-behaved device. Both of those poll the
> AV/C transport status and timecode more frequently that it likes - on
> the order of hundred ms.

I added a remark along these lines to the changelog of the commit and
pushed it out now (git://git.user.in-berlin.de/s5r6/libraw1394.git master).

On Aug 17 Dan Dennedy wrote:
| What did improve AV/C reliability was to disable (in code) transport
| status polling (every 125 ms) and transport status tests prior to
| issuing a command (prevents issues like play twice =3D play slow).
| Doubling the polling interval and inserting a 250ms sleep between test
| and command did not help.

I could look at the code, but asking you is easier:  Do any of these FCP
transactions overlap?  If yes:

  - The IEC 61883-1 FCP spec does not specify behavior WRT overlapping
    transactions, nor transaction time-out etc.

  - AV/C rev 1.0 (1996) says "If the target is already occupied with a
    previous command, it may ignore any AV/C command frames received. Note
    that the receipt of an AV/C command frame shall always be acknowledged
    by a target. The target ignores a command frame by a failure to return
    a response frame.
    NOTE: A controller that does not receive a response frame for an AV/C
    command frame within 100 milliseconds may retry the command by
    resending the same command frame."
    (These 100 ms are only the execution time in the target; the
    controller needs to allow for the transmission times of command and
    response frames in addition to these 100 ms.)

  - AV/C rev 4.2 (2004) says "Before sending a first response to a
    command, the number of AV/C commands that a target can process is
    implementation dependent. If the target cannot process an additional
    command, it should return a 1394 ack_busy, ack_conflict_error, or
    resp_conflict_error to the additional command.
    NOTE =E2=80=93 Some targets that are compliant to the previous version =
of this
    specification may ignore the additional command in the above case. The
    controller may send the additional command after receiving the first
    response for the previous command."
    (There are some more rules, notably regarding controller and target
    behavior after the target sent an interim response.)
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D-=3D=3D =3D-=3D- =3D-=3D=3D-
http://arcgraph.de/sr/



