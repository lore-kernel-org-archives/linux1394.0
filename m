Message-ID: <3E92B9D3.3000707@soft.uni-linz.ac.at>
From: Simon Vogl <vogl@soft.uni-linz.ac.at>
MIME-Version: 1.0
Subject: devfs bug 
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Apr  8 05:01:05 2003
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

hi,
We found a bug using a clean 2.4.20 kernel using both usb 2.0 and
1394 harddisks in conjunction with devfs:

following steps lead to the problem
0) load ohci, sbp2, sd_mod, usb 2.0 stuff

1) plug in 1394 hdd, which leads to
	/dev/scsi/host0/bus0/target0/lun0
	and the correct partitions.

2) plug in usb 2.0 hdd, which overwrites the entry of
	/dev/scsi/host0/bus0/target0/lun0
	with its own set of information.

tried the other way round (after a stack trace while removing and
a reboot), with the same effect: 1394 overrides usb device settings.

Where should I start looking for trouble? is sd_mod the right place
to start?

thanks,
Simon

P.S. a colleague, rene mayrhofer, posted a longer version (w/ syslog
etc.) to lkml last week, but no response. If anyone is interested, I
can forward extensive debug output :)

--=20
------------------------------------------------
Dr. Simon Vogl
Department  of   Computer  Science
Johannes Kepler University of Linz
Altenberger Stra=C3=9Fe 69
A-4040 Linz - Austria

Tel: +43 70 2468 8517  vogl@soft.uni-linz.ac.at
Fax: +43 70 2468 8426   www.soft.uni-linz.ac.at




