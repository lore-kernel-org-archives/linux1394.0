Subject: Re: Minimize the latancy of DVTS
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20030221190743.A12123@morpheus>
References: <OF3B2DC6E7.069B6AE2-ONC1256CD4.00805032@guardianit.se>
	 <20030221190743.A12123@morpheus>
Message-Id: <1045933051.7852.290.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Feb 22 09:11:02 2003
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Mathias Sundman <Mathias.Sundman@sungard.se>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Fri, 2003-02-21 at 19:07, Dan Maas wrote:
> * Mathias Sundman (Mathias.Sundman@sungard.se) wrote:
> > I=B4m wondering what I can do to make the 2 busses as synchronised
> > as possible. I suppose that it=B4s the node that is cycle master
> > that is responsible for the frequency of the bus, right? So, can
> > I force my system to become cycle master?
>=20
> You can pass the "attempt_root=3D1" option to the ohci1394 driver; that
> may allow you to become cycle master... But I would hope that you can
> find a solution that doesn't require the Linux box to be cycl emaster.

There is no need to force one node over another to be cycle master. The
parameter Dan described no longer exists. It existed as a hack around an
old limitation within ohci1394 that would allow a non-cycle master
capable node to become root. All that is important is that whatever is
root node is acting as cycle master and you synchronize off the cycle
values provided in the rawiso callbacks.





