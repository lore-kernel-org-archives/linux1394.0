From: Arne Caspari <arnem@informatik.uni-bremen.de>
Subject: Re: raw1394 bandwidth allocation
Message-ID: <20040128161957.GD11640@localhost>
Reply-To: linux1394 devel <linux1394-devel@lists.sourceforge.net>
References: <20040128095808.GA8625@localhost> <1075305091.3832.12.camel@dell.kberg.us>
Mime-Version: 1.0
Content-Type: text/plain-8bit
Content-Disposition: inline
In-Reply-To: <1075305091.3832.12.camel@dell.kberg.us>
Content-Transfer-Encoding: quoted-printable
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jan 28 15:06:44 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394 devel <linux1394-devel@lists.sourceforge.net>

Reply to the mail from Steve Kinneberg (kberg@[66.93.44.164]):

> Arne,
> That's an interesting idea, however, the drawback you bring up I think
> would be a reason to not do this.  Is it possible to do a couple querys
> to determine if the bandwidth is already allocated and the remote node
> is streaming data?  If it is, then I'd suggest that the user space
> application do this rather than raw1394 just blindly free up bandwidth
> allocation.

Steve,=20

You can not determine whether the allocate bandwidth belongs to the devic=
e you=20
are looking at or whether an application has allocated it for a completel=
y other=20
reason.=20

raw1394 would not blindly free up the bandwidth. It just releases the ban=
dwidth for=20
the fd it is allocated for. This would be ok.=20

There is another reason why putting BW allocation code in the module woul=
d be a good=20
idea:=20

The application would have to reallocate the bandwidth within 1 second af=
ter a bus reset ( this=20
is a 1394 spec requirement ). The raw1394 module could easily achieve thi=
s if it reallocates=20
the BW in the busreset interrupt handler ( it has one, hasn=B4t it? ). Th=
e app instead would have to
make sure the bus reset handler is called within a second after the bus r=
eset. This will not always=20
work ( imagine the app is suspended ).=20

 -Arne




>=20
> Just my 2 cents,
> Steve
>=20
>=20



