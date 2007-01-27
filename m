Message-ID: <45BB3382.1010906@s5r6.in-berlin.de>
Date: Sat, 27 Jan 2007 12:12:02 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 0/10] New patch series
References: <20070126053742.GA3651@dinky.bitplanet.net>
In-Reply-To: <20070126053742.GA3651@dinky.bitplanet.net>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@localhost.localdomain>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

Kristian H=F8gsberg wrote:
> Here's a new patch series.  I went through the old patches and tidied
> them up a bit=20

Committed to linux1394-2.6.git. I also took the liberty to commit
"firewire: fw-sbp2: set command set related device flags" because it is
needed for firmwares that stick to the standardized command sets (unlike
Linux' SCSI highlevel which needs to be fixed...).

I will be offline from Sunday to Wednesday, assuming that nobody runs
atomic power plants off linux1394-2.6.git.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D=3D=3D ---=3D =3D=3D-=3D=3D
http://arcgraph.de/sr/



