Message-ID: <003601c2e348$ae408690$6500a8c0@Sotec01>
From: "Roman Kab" <rkab@optimumcomputing.com>
Subject: Western Digital 200GB Firewire and multihost access
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar  5 10:56:04 2003
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Folks,  I am trying to setup to hosts with Asus MB using VIA 1394 build in .
Firewire drive by WesternDigital 200GB.

Kernel 2.4.20-rc2
sbp2.c modified sbp2_exclusive_login=0 on both systems
Both machines kernel has been rebuilt.  Works fine. Each machine can load
ieee1394, ohci1394 ( it load sbp2 as well ).  I can format the drive and
place and remove files.

Trying to load on both machine one will find the drive and the second will
not.

any suggestions?



Roman Kab
rkab@optimumcomputing.com
o: 919-363-5136
m: 919-961-0386
---------------------------------------------------------





