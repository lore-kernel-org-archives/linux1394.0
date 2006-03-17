From: Jean-Baptiste MUR <jeanbaptiste@maunakeatech.com>
Subject: Re: Patch proposal ("cycle too long" problem)
References: <200603131929.06692.jeanbaptiste@maunakeatech.com> <4415D9BE.8070400@s5r6.in-berlin.de>
In-Reply-To: <4415D9BE.8070400@s5r6.in-berlin.de>
MIME-Version: 1.0
Message-Id: <200603171436.28772.jeanbaptiste@maunakeatech.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Mar 17 05:37:11 2006
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Thanks a lot for your response and guidelines.
I will do as you said.

> Perhaps the total time of isochronous traffic during a cycle exceeded
> the maximum allowed amount. All isochronous talkers together must not
> utilize the bus longer than 100=B5s per cycle. This can only be assured by
> all applications voluntarily performing the bandwidth allocation procedur=
e.
>
> However there may be other causes besides exceeded bandwidth. Were there
> bus resets right before "cycle too long" events happened?
I have made more tests and no there's no bus reset before this event.=20
Moreover, I have only one device on the bus which sends 2240 bytes long=20
isochronous packets (+12 bytes for header and CRCs). This means that only=20
about 45 us of the 100 us allowed time slice are used at 400 MHz.

> This won't apply as-is to the latest linux1394 development code.
> Although this can be rather easily resolved by manual intervention when
> applying the patch, it would certainly be helpful if you generate the
> diff against Jody's development tree from
> http://www.kernel.org/git/?p=3Dlinux/kernel/git/scjody/ieee1394.git or
> against the latest -mm patched kernel. BTW, something very close to the
> latest 1394 drivers but embeddable into "older" kernels is available at
> http://me.in-berlin.de/~s5r6/linux1394/updates/.
I will post a patch against Jody's tree right after.

Thanks again for your time.

Jean-Baptiste



