MIME-Version: 1.0
Message-ID: <c0d47426-0ce3-4e29-a32c-a23cc1c31a23@default>
Date: Tue, 24 Jun 2008 09:54:30 -0700 (PDT)
From: BRUCE.CARTER@oracle.com
Subject: RE: Kernel panic on boot.
References: <69dbfb0e-e917-43dd-a3f9-26374df62db3@default
	48612401.2070202@s5r6.in-berlin.de>
In-Reply-To: <48612401.2070202@s5r6.in-berlin.de>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Thanks Stefan for a very prompt and comprehensive reply.
I will transfer the thread to the mail list.
Oracle don't tamper with the kernel so the source should be a vanilla 2.6.1=
8 kernel.

So the source should be the same as Red Hat 5 Update 1.

Regards

Bruce

=20=20

-----Original Message-----
From: Stefan Richter [mailto:stefanr@s5r6.in-berlin.de]=20
Sent: 24 June 2008 17:43
To: BRUCE.CARTER@ORACLE.COM
Subject: Re: Kernel panic on boot.

> Hi Stefan
>=20=20
> I have an extended Oracle cluster with one half of the storage on an iSCS=
I server and the other half on firewire.
> Previously working was Oracle Enterprise Linux 64 bit U5 (2.6.9=20
> Kernel) I had to recompile the source with the firwire support.
> That works fine for shared access from Oracle RAC with sbp2_exclusive_log=
in set to 0 in modprobe.conf.
>=20=20
> Now I have installed Oracle Enterprise Linux 5 update 1  (32 bit) 2.6.18 =
kernel.

Please point me to a source RPM of this kernel and which kernel config you =
are using.

Or/and try a recent vanilla kernel.

> I went through the same build process but now intermittently I get=20
> this error on boot (see attached screenshot)
>=20=20
> The final error is
>=20=20
> EIP: [<c057d648>] hpsb_get_tlabel +0x61/0xf3 SS:ESP 0068: f7de3eb8 <0>=20
> Kernel panic - not syncing : fatal exception.
>=20=20
> Top of the stack is:
>=20=20
> [<c057c956>] hpsb_allock_packet +0x1b/0x7f
>=20=20
> I googled around for this and you are about the only reference I can find.
>=20=20
> Now it maybe that I have exceeded the max concurrent logins for the drive=
 (Western Digital MyBook 750Gb).
> That's possible but with the 2.6.9 kernel it continued to boot you just d=
idn't get to login to the drive.

No, the bug is unrelated to what the drive does.

> So
>=20=20
> Is there anything I can do to workaround this?

The drivers need to be fixed.  But right now I have no idea where the bug c=
omes from.  Could also be that I simply have forgotten what was up with the=
 drivers from the 2.6.18 timeframe.  Vanilla 2.6.18 was released with a sin=
gle known problem which is unrelated to what you are seeing:
http://wiki.linux1394.org/ReleaseNotesKernel

> Also are there any options I can set to force a logout from the drive on =
a programmed reboot?
> Would setting the driver up as a module rather than having it in the kern=
el help?

In older kernels, explicit logout can be only achieved by unloading the
sbp2 driver (which requires it to be a module of course).

Newer kernels have an "unbind" sysfs attribute for each driver which can be=
 used like this:
# echo -n 0050770e01305f6a-0 > /sys/bus/ieee1394/drivers/sbp2/unbind
I heard Linux 2.6.18 doesn't have this attribute.

But all this shouldn't be necessary.  As I said, the bug is much lower leve=
l than SBP-2 login.  Also, the login status from before reboot should be lo=
st long before sbp2 tries to log in after reboot.  The sbp2 driver specific=
ally waits before login so that former logins can expire.=20
  If the disk would not drop the login by then, it would be a firmware flaw.

> Sorry if I am addressing this at too high level.
>=20=20
> Regards and thanks in advance.
>=20=20
> Bruce
>=20=20
>=20=20
>=20

PS:
I prefer linux1394-devel@lists.sf.net over personal mail for discussions in L=
inux FireWire matters.  If you don't mind using the mailinglist, please Cc:=
 it in your reply (and quote in full for the list to get the background).  =
Subscription is not required to post to the list.
--
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D--- -=3D=3D- =3D=3D---
http://arcgraph.de/sr/



