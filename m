Message-ID: <4E538C0A.4030807@bootc.net>
Date: Tue, 23 Aug 2011 12:16:26 +0100
From: Chris Boot <bootc@bootc.net>
MIME-Version: 1.0
Subject: sbp2.c and Unit_Characteristics / ORB_size
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi folks,

As you may gather from my previous emails I'm starting to work on an=20
SBP-2 target driver that should slot into the new SCSI target framework=20
that's coming in 3.1. As part of this I've immersed myself in the=20
existing sbp2 initiator code, the SBP-2 spec (I have working draft Rev 4=20
- is there newer?), and various other bits and pieces.

Section 7.4.8 - "Unit_Characteristics entry" - describes two fields, one=20
is the mgt_ORB_timeout which is pulled in at sbp2.c:1053, but the=20
ORB_size field is ignored. The spec has this to say about it:

"The ORB_size field shall specify, in quadlets, the fetch size used by=20
the target to obtain ORB=E2=80=99s from initiator memory. The initiator sha=
ll=20
allocate, on a quadlet aligned boundary, at least this much memory for=20
each ORB signaled to the target."

Out of 3 targets I currently own (one OXFW911 bridge, one WD My Book 1TB=20
drive, and my old PowerBook in Target Disk Mode), two specify a fetch=20
size of 8 quadlets and one of 0, so the current values in the driver are=20
fine, but if a target were to come along with a fetch size of, say, 32=20
quadlets, we might run into trouble.

Has this been ignored for any reason? Is there something I'm missing here?

Thanks,
Chris



