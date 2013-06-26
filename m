From: =?utf-8?q?Jan_Spurn=C3=BD?= <JSpurny@seznam.cz>
Subject: problems with firewire_ohci
Date: Wed, 26 Jun 2013 11:50:42 +0200 (CEST)
Message-Id: <1j4G.2Gls.71xjx58iYAS.1Hohbo@seznam.cz>
Mime-Version: 1.0 (szn-mime-1.0.89)
Content-Type: multipart/alternative;
	boundary="=_1064cbee3af52a290dbb3a0d=f3db9a19-2d9a-5941-a228-2082ccc21db1_="
List-Id: <linux1394-devel.lists.sf.net>
To: linux1394-devel@lists.sf.net

--=_1064cbee3af52a290dbb3a0d=f3db9a19-2d9a-5941-a228-2082ccc21db1_=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Hi,

my notebook is experiencing problems when "waking" from hibernation - it=20
completely freezes, caps lock LED is blinking, on screen there are several=
=20
messages (text mode) about firewire_ohci failure and something with drm.
Unfortunately, I didn't found them in any logs, probably because the only=20
possible action was to turn the computer off by holding power switch.=20

I do not use any firewire devices.

There seems to be some trouble even after "clean" boot (grep-ed from dmesg):

[=C2=A0=C2=A0=C2=A0 1.826830] firewire_ohci 0000:09:00.0: PCI INT A -> GSI =
17 (level, low)=20
-> IRQ 17
[=C2=A0=C2=A0=C2=A0 1.826849] firewire_ohci 0000:09:00.0: setting latency t=
imer to 64
[=C2=A0=C2=A0=C2=A0 1.882515] firewire_ohci: Added fw-ohci device 0000:09:0=
0.0, OHCI v1.10,
8 IR + 8 IT contexts, quirks 0x10
[=C2=A0=C2=A0=C2=A0 1.882546] firewire_ohci: Register access failure - plea=
se notify linux
1394-devel@lists.sf.net
[=C2=A0=C2=A0=C2=A0 2.381764] firewire_core: created device fw0: GUID 054d9=
701334fc000, S
400


My notebook is dell latitude 5420, i7-2640M CPU,
linux version: 3.2.0-0.bpo.2-amd64 #1 SMP Sun Jun 3 21:40:57 UTC 2012 x86_64
GNU/Linux
and I'm using debian 6.0.5


I hope I provided enough information


sincerely,
Jan Spurny

=3D=

--=_1064cbee3af52a290dbb3a0d=f3db9a19-2d9a-5941-a228-2082ccc21db1_=
Content-Transfer-Encoding: 7bit
MIME-Version: 1.0
Content-Type: text/plain

<html><body>Hi,<br><br>my notebook is experiencing problems when "waking" from
 hibernation - it completely freezes, caps lock LED is blinking, on screen 
there are several messages (text mode) about firewire_ohci failure and 
something with drm.<br>Unfortunately, I didn't found them in any logs, 
probably because the only possible action was to turn the computer off by 
holding power switch. <br><br>I do not use any firewire devices.<br><br>There 
seems to be some trouble even after "clean" boot (grep-ed from 
dmesg):<br><br>[&nbsp;&nbsp;&nbsp; 1.826830] firewire_ohci 0000:09:00.0: PCI 
INT A -&gt; GSI 17 (level, low) -&gt; IRQ 17<br>[&nbsp;&nbsp;&nbsp; 1.826849] 
firewire_ohci 0000:09:00.0: setting latency timer to 64<br>[&nbsp;&nbsp;&nbsp;
 1.882515] firewire_ohci: Added fw-ohci device 0000:09:00.0, OHCI v1.10, 8 IR 
+ 8 IT contexts, quirks 0x10<br>[&nbsp;&nbsp;&nbsp; 1.882546] firewire_ohci: 
Register access failure - please notify 
linux1394-devel@lists.sf.net<br>[&nbsp;&nbsp;&nbsp; 2.381764] firewire_core: 
created device fw0: GUID 054d9701334fc000, S400<br><br><br>My notebook is dell
 latitude 5420, i7-2640M CPU,<br>linux version: 3.2.0-0.bpo.2-amd64 #1 SMP Sun
 Jun 3 21:40:57 UTC 2012 x86_64 GNU/Linux<br>and I'm using debian 
6.0.5<br><br><br>I hope I provided enough 
information<br><br><br>sincerely,<br>Jan Spurny<br><br></body></html>
--=_1064cbee3af52a290dbb3a0d=f3db9a19-2d9a-5941-a228-2082ccc21db1_=--


