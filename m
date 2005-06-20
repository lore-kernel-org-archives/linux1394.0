content-class: urn:content-classes:message
MIME-Version: 1.0
Subject: RE: xmit isoch hangs
Message-ID: <EDA0386667E99A4CAC673109B023D2B65E135C@exnswn2-syd.nexus.csiro.au>
From: <Keith.Bengston@csiro.au>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jun 20 22:06:23 2005
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: tgriggs@key.net
Cc: linux1394-devel@lists.sourceforge.net, dan@dennedy.org

>=20
> I am thinking DMA may be going into an inactive state when=20
> the rawiso ring buffer is full. ohci1394 only awakes DMA when=20
> it enqueues the next buffer, but it does not enqueue=20
> additional buffers when its queue is full. Give me some to=20
> try to reproduce or to think of what to suggest.
>=20

When looking for a similar "iso receive just stops" problem, the most
useful things I found were:
1 	add a /proc filesystem entry so it's see the status of each of
the buffers in the ring, and=20
2	reduce the size of the buffer ring (choice of libraw1394
parameters), to make the problem happen quickly.

It's possible you'll only ever see the problem on your heavily loaded
system - my receive problem only  occurred on particular hardware with
an intense load.



