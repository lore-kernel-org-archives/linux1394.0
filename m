Message-ID: <42860948.7000108@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Kind Attention : IEEE1394 Help needed
References: <20050513091852.13155.qmail@web42405.mail.yahoo.com> <200505131951.47111.matthias@php-site.de>
In-Reply-To: <200505131951.47111.matthias@php-site.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat May 14 07:21:26 2005
Content-Type: text/plain; charset="ISO-8859-1"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Matthias H=E4nel wrote:
> Hi Jhonson,
> Am Freitag, 13. Mai 2005 11:18 schrieb Jhonson Knight:
>>I am a beginner and start studying IEEE1394 but I cud
>>not find good articles and tutorials on this topic.
>=20
> You may read the ieee1394 standard you may find it on=20
> www.1394ta.org or you could read the Firewire book that=20
> is available from O'Reilley.

O'Reilly? I think you mean Don Anderson: FireWire System Architecture,=20
published by Addison Wesley. I don't know of any other book about IEEE=20
1394 than this.

I recommend to first study the book. If necessary, proceed to the IEEE=20
1394 and 1394a specs then (if you are into low-level stuff) and/or to=20
protocol specs from the field of your interest. The 1394 spec is not=20
well suited to actually learn something about FireWire, it is not very=20
accessibly written.

>>can you please point me some link where I can get
>>information and also the way I can learn Firewire from
>>scratch, from architecture to developing Device driver
>=20
> Why developing a firewire device driver while there is a=20
> generic driver that's called raw1394? There is a user space=20
> library (libraw1394), too. Everything you need to start=20
> interfacing your firewire device is available under=20
> www.linux1394.org.

Indeed, much can and should be done in userspace.

> If you indeed want to develop a device driver start reading=20
> Allesandro Rubini's "Linux Device Driver" book (O'Reilley too).=20
> It's somewhat of a standard book in the field of Linux device
> driver.

Make sure to get the 3rd edition (Feb 2005) which was updated for Linux=20
2.6. The book is also available under Creative Commons license.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D-=3D -=3D-=3D -=3D=3D=3D-
http://arcgraph.de/sr/



