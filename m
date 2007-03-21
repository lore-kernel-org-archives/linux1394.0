Date: Wed, 21 Mar 2007 01:16:10 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH 2.6.21-rc4] ieee1394: fix oops on "modprobe -r ohci1394"
	after network class_device conversion
In-Reply-To: <20070320233432.GA20228@kroah.com>
Message-ID: <tkrat.f2e7e842cff5a275@s5r6.in-berlin.de>
References: <200703140642.28390.ismail@pardus.org.tr>
	<200703150051.29945.ismail@pardus.org.tr>
	<45F88E8B.90403@s5r6.in-berlin.de>
	<200703150249.04169.ismail@pardus.org.tr>
	<tkrat.5965dca5154c0fa2@s5r6.in-berlin.de>
	<20070320233432.GA20228@kroah.com>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=iso-8859-1; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Greg KH <greg@kroah.com>
Cc: Tobias Diedrich <ranma@tdiedrich.de>, Ismail D?nmez <ismail@pardus.org.tr>, linux-kernel@vger.kernel.org, Adrian Bunk <bunk@stusta.de>, linux1394-devel@lists.sourceforge.net, Thomas Meyer <thomas@m3y3r.de>

On 20 Mar, Greg KH wrote:
> On Tue, Mar 20, 2007 at 10:43:22PM +0100, Stefan Richter wrote:
>> @@ -586,7 +586,10 @@ static void ether1394_add_host (struct h
>>          }
>>=20=20
>>  	SET_MODULE_OWNER(dev);
>> +#if 0
>> +	/* FIXME - Is this the correct parent device anyway? */
>>  	SET_NETDEV_DEV(dev, &host->device);
>> +#endif
>=20
> That's interesting.  What does 'tree /sys/class/net/' look like with
> this patch applied?  Does the eth1394 device now live off in
> /sys/device/virtual?

Yes.

lrwxrwxrwx  1 root root 0 M=E4r 21 01:02 eth0 -> ../../devices/pci0000:00/0=
000:00:0b.0/eth0/
lrwxrwxrwx  1 root root 0 M=E4r 21 01:02 eth1 -> ../../devices/virtual/net/=
eth1/
lrwxrwxrwx  1 root root 0 M=E4r 21 01:02 lo -> ../../devices/virtual/net/lo/

(eth1 is IP over 1394 alias eth1394. eth0 is an actual ethernet
interface.)

And eth1/device (ex -> ../../../devices/pci*___*/fw-host*) is now gone.
Would anybody miss it?

> If so, I guess this is ok for now as we can wait for the rewrite of the
> ieee1394 subsystem to get the linking done correctly :)

That's my hope too.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D=3D=3D --=3D=3D =3D-=3D-=3D
http://arcgraph.de/sr/





