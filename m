Message-ID: <3DDC07E0.50501@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: Re: sendiso and ohci hangs.
References: <JLEJKDDDJJPLMPDKAIMOEEPECAAA.kuebler@ira.uka.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Nov 20 14:10:04 2002
Content-Type: text/plain; charset="ISO-8859-1"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Carsten_K=FCbler?= <kuebler@ira.uka.de>
Cc: linux1394-devel@lists.sourceforge.net

Carsten K=FCbler wrote:
> Now sendiso "works" fine, if I don't call raw1394_iso_write. If I call
> raw1394_iso_write linux freeze and I had to reset the computer. I'm not
> familar with debugging kernel-modules and I don't know how to find the
> error. I use ieee1394 694 and libraw 94.

Well, I experienced similar problems some time ago.IIRC my computer=20
froze, when I terminated sendiso using CRTL-C. But I did not dig deeper=20
into that problem. I think, it worked much better using my pcilynx card,=20
than using my ohci card.
Maybe it is worth having a closer look at that problem ... ;-)

Manfred




