Message-ID: <43FA321F.50100@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: ieee1394 failed to work after S3 resume.
References: <8b12046a0602191137n12997938kd8404814f7c8e2ba@mail.gmail.com> <43F9E70C.5030809@s5r6.in-berlin.de> <1140454826.30310.6.camel@prometheus.glx>
In-Reply-To: <1140454826.30310.6.camel@prometheus.glx>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Feb 20 13:20:01 2006
Content-Type: text/plain; charset="ISO-8859-1"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Matthias_Bl=E4sing?= <matthias.blaesing@rwth-aachen.de>
Cc: Subodh Shrivastava <subodh.shrivastava@gmail.com>, linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org, bcollins@debian.org, scjody@modernduck.com

Matthias Bl=E4sing wrote:
>>Subodh Shrivastava wrote:
>>>Suspend to Ram works fine here with 2.6.16-rc3 kernel except ieee1394
>>>fails to resume properly.
...
> A workaround till then is the usage of a script (I use hibernate and
> have blacklisted ohci1394), that unloads ohci1394 prior to suspending
> and reloading the module after resume.

Note, -mm contains a patch which lets sbp2 raise ohci1394's use count=20
while it is logged in to a target.
http://www.kernel.org/git/?p=3Dlinux/kernel/git/scjody/ieee1394.git;a=3Dcom=
mitdiff;h=3Dd415a9a9685578058800f2677bfeb8090fc212a1

If you run -mm or once this patch is merged, you have to adapt your=20
script to either unload sbp2 before ohci1394, or you have to detach sbp2=20
via sysfs before attempting to unload ohci1394:
# echo 1 > /sys/bus/ieee1394/drivers/sbp2/${guid}-${ud}/ignore_driver
(for each device)
The corresponding sequence after reloading ohci1394 would be
# echo 0 > /sys/bus/ieee1394/devices/${guid}-${ud}/ignore_driver
(for each device)
# echo 1 > /sys/bus/ieee1394/rescan
(once)
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D=3D- --=3D- =3D-=3D--
http://arcgraph.de/sr/



