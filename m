Message-ID: <3E941579.7060206@soft.uni-linz.ac.at>
From: Simon Vogl <vogl@soft.uni-linz.ac.at>
MIME-Version: 1.0
Subject: Re: devfs bug
References: <3E92B9D3.3000707@soft.uni-linz.ac.at> <20030408152108.GN30397@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr  9 05:44:05 2003
Content-Type: text/plain; charset="ISO-8859-1"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

well, fine -- I tried 2.4.21-pre7 and it works again... So this is settled.
thanks,
Simon

Ben Collins wrote:
>>Where should I start looking for trouble? is sd_mod the right place
>>to start?
>>
>=20
>=20
> Doesn't sound like a devfs bug. Are both of them showing as the same
> scsi device (e.g. sda)? If so, I'd definitely look at the scsi
> subsystem. Could be that the usb-storage and/or sbp2 devices are not
> doing something right, but I kind of doubt it.
>=20



--=20
------------------------------------------------
Dr. Simon Vogl
Department  of   Computer  Science
Johannes Kepler University of Linz
Altenberger Stra=DFe 69
A-4040 Linz - Austria

Tel: +43 70 2468 8517  vogl@soft.uni-linz.ac.at
Fax: +43 70 2468 8426   www.soft.uni-linz.ac.at




