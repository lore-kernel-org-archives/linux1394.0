Message-ID: <45B5D90A.7040807@s5r6.in-berlin.de>
Date: Tue, 23 Jan 2007 10:44:42 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 0/7] firewire: amended patch series
References: <tkrat.f8892943ba94d712@s5r6.in-berlin.de>	
	<59ad55d30701221408v75c5d851xb7ba33f42877ca14@mail.gmail.com>	
	<45B542C3.3030108@s5r6.in-berlin.de>
	<59ad55d30701221601h256ef54cs151517cb871264d5@mail.gmail.com>
In-Reply-To: <59ad55d30701221601h256ef54cs151517cb871264d5@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?UTF-8?B?S3Jpc3RpYW4gSMO4Z3NiZXJn?= <krh@bitplanet.net>
Cc: linux1394-devel@lists.sourceforge.net

Kristian H=C3=B8gsberg wrote:
> On 1/22/07, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
>> then throws a few
>>   fw_sbp2: agent died, issuing agent reset
>>   fw_sbp2: agent reset write rcode=3D0
>> and can't read the partition table.
...
> I've seen this with one of the iPod revisions, but haven't tracked it
> down yet.  I'm planning to try to snoop the OS X connect/read
> partition table sequence and try to figure out what kind of work-arond
> they use.

The disk, an OXUF922 based MacPower Icecube 800+, worked flawlessly when
last tested on sbp2. Looks like we just need to sync sbp2 and fw-sbp2:
	sdev->use_10_for_rw =3D 1 for all,
	sdev->use_10_for_ms =3D 1 for MMC.
(These command set preferences should IMO go into the SCSI command set
drivers. I will probably send a patch to linux-scsi ML eventually.)
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D=3D=3D ---=3D =3D-=3D=3D=3D
http://arcgraph.de/sr/



