From: Arne Caspari <arnem@informatik.uni-bremen.de>
Subject: Re: OHCI 1394 module usage count
Message-ID: <20030910091809.GB26408@localhost>
References: <Pine.A41.4.56.0309100951010.25310@os.inf.tu-dresden.de> <20030910082141.GA26408@localhost> <Pine.A41.4.56.0309101045400.41614@os.inf.tu-dresden.de>
Mime-Version: 1.0
Content-Type: text/plain-8bit
Content-Disposition: inline
In-Reply-To: <Pine.A41.4.56.0309101045400.41614@os.inf.tu-dresden.de>
Content-Transfer-Encoding: quoted-printable
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Sep 10 02:26:12 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Reply to the mail from jork-linux1394-devel@os.inf.tu-dresden.de (jork-li=
nux1394-devel@os.inf.tu-dresden.de):

> Arne,
>=20
> > > I am using the ohci 1394 module in Linux 2.4.22 together with an ex=
ternal
> > > firewire IDE disk. Upon mounting the device, the usage count of the=
 module
> > > is not increased (in contrast to the sbp2 block device module). Is =
this
> > > really the intended behaviour?
> >
> > The usage count is ok, because it only counts the number of open() ca=
lls
> > to the driver. As ohci1394 is not controlled by an application, there=
 is
> > no open() call to this driver and therefore the reference count is no=
t
> > increased.
>=20
> Well, then there is a problem to the whole usage system: ohci is "used"=
,
> when the device is mounted, hence its usage count should (however) be
> increased. Currently, I can remove the module while the device is mount=
ed,
> with the result one would expect --- crashing the machine sooner or lat=
er.

No, you can=B4t. Let us take ieee1394 and sbp2 as an example.=20

You can not unload the ieee1394 module as long as the sbp2 module is load=
ed because=20
there is a reference from sbp2 to ieee1394 ( you can see that in lsmod un=
der=20
"used by" ).=20

But the sbp2 module can only be unloaded if the use count drops to 0.=20

If you can remove one driver while another driver relies on it, it is the=
 bug of=20
the referencing driver.=20

 -Arne




>=20



