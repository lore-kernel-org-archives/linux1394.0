MIME-Version: 1.0
From: "Vladimir Chernyshov" <greengrass@writeme.com>
Subject: eth1394 in 2.4.27 is not interoperable with 2.6.7
Message-Id: <20040901094904.CA9D81C5F07@ws1-2a.us4.outblaze.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Sep  1 02:50:04 2004
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Greetings to linux1394 developers,

Ethernet over IEEE1394 implementation in 2.4.27 kernels is not interoprable=
 with 2.6.7 kernels. The latter nowadays requires its peer to have a unit d=
irectory in its config ROM advertising ethernet capability, but the former =
is still missing it.

There was a patch to add the ethernet unit directory to ohci1394.c some tim=
e ago in this list. Although it is not a proper way to solve the problem, i=
t does work. Are there any plans to fix this interoperability problem in th=
is or another, proper, way in the official 2.4 kernels?

regards,
Vladimir




