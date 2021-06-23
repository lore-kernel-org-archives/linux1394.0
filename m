From: "Yoder, Lukas P" <lukas.yoder@gatech.edu>
Subject: FireWire OHCI Driver Issue
Date: Wed, 23 Jun 2021 00:14:00 +0000
Message-ID: <MN2PR07MB724736CDFE0D13C83CFEC7A797099@MN2PR07MB7247.namprd07.prod.outlook.com>
Content-Language: en-US
Content-Type: multipart/alternative;
 boundary="_000_MN2PR07MB724736CDFE0D13C83CFEC7A797099MN2PR07MB7247namp_"
MIME-Version: 1.0
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>

--_000_MN2PR07MB724736CDFE0D13C83CFEC7A797099MN2PR07MB7247namp_
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

Hello,

I'm using the vanilla Linux kernel version 5.10.27, and I'm encountering an=
 issue with the firewire-ohci driver when interfacing with my OHCI-complian=
t Texas Instruments TSB12LV26 IEEE-1394 Controller (over PCI).

Devices show up under "/dev/fw0" and "/dev/fw1". In the kernel's sysfs unde=
r "/sys/bus/firewire/devices/", I see "fw0", "fw1", and "fw1.0".

If I build the OHCI driver into my kernel, I get nonsensical values in "/sy=
s/bus/firewire/devices/fw0/config_rom". If I instead build it as a module a=
nd manually run "modprobe firewire-ohci" after boot, when I read "/sys/bus/=
firewire/devices/fw0/config_rom", I get the name of the Juju stack spelled =
backwards alongside garbled text: https://pastebin.com/hm7Y6SBr

Regardless of whether I build the OHCI driver into my kernel or as a module=
, if I try to get information about the "fw1" device at "/sys/bus/firewire/=
devices/fw1/config_rom", I get the device name spelled strangely as well: h=
ttps://pastebin.com/raw/dsHuWrzM

I believe fw1's "config_rom" should read "QImaging Retiga Digital Camera (v=
100)".

This does not appear to be a problem with my card because it doesn't know a=
nything about the Linux "Juju" stack.

Here is my kernel config: https://pastebin.com/raw/dw9w3KtN

Here is the relevant portion of my `lspci` output: https://pastebin.com/raw=
/9QFugen9

Here is output of `tree /sys/bus/firewire/devices/`: https://pastebin.com/r=
aw/TMaW1S0T

Here is output of `grep -R . *` in "/sys/bus/firewire/devices/": https://pa=
stebin.com/raw/6ZGW7fD1

It's very strange that the strings in the config_rom's are backwards and ou=
t of order. Could this be an issue of endianness?

(I need to use this exact computer to replicate some existing research, so =
I can't switch to another firewire device, alas. It works on Windows, but u=
sing Windows is off the table as well.) If any of you can suggest a patch w=
ithin the next week that allows me to use my firewire devices, I'll buy you=
 dinner.

Best Regards,

Lukas Yoder




--_000_MN2PR07MB724736CDFE0D13C83CFEC7A797099MN2PR07MB7247namp_
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
Content-Type: text/plain; charset="iso-8859-1"

<html>
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Diso-8859-=
1">
<style type=3D"text/css" style=3D"display:none;"> P {margin-top:0;margin-bo=
ttom:0;} </style>
</head>
<body dir=3D"ltr">
<div style=3D"font-family: Calibri, Arial, Helvetica, sans-serif; font-size=
: 12pt; color: rgb(0, 0, 0); background-color: rgb(255, 255, 255);">
Hello,</div>
<div style=3D"font-family: Calibri, Arial, Helvetica, sans-serif; font-size=
: 12pt; color: rgb(0, 0, 0); background-color: rgb(255, 255, 255);">
<br>
</div>
<div style=3D"font-family: Calibri, Arial, Helvetica, sans-serif; font-size=
: 12pt; color: rgb(0, 0, 0); background-color: rgb(255, 255, 255);">
I'm using the vanilla Linux kernel version 5.10.27, and I'm encountering an=
 issue with the firewire-ohci driver when interfacing with my OHCI-complian=
t Texas Instruments TSB12LV26 IEEE-1394 Controller (over PCI).</div>
<div style=3D"font-family: Calibri, Arial, Helvetica, sans-serif; font-size=
: 12pt; color: rgb(0, 0, 0); background-color: rgb(255, 255, 255);">
<br>
</div>
<div style=3D"font-family: Calibri, Arial, Helvetica, sans-serif; font-size=
: 12pt; color: rgb(0, 0, 0); background-color: rgb(255, 255, 255);">
Devices show up under &quot;/dev/fw0&quot; and &quot;/dev/fw1&quot;. In the=
 kernel's sysfs under &quot;/sys/bus/firewire/devices/&quot;, I see &quot;f=
w0&quot;, &quot;fw1&quot;, and &quot;fw1.0&quot;.</div>
<div style=3D"font-family: Calibri, Arial, Helvetica, sans-serif; font-size=
: 12pt; color: rgb(0, 0, 0); background-color: rgb(255, 255, 255);">
<br>
</div>
<div style=3D"font-family: Calibri, Arial, Helvetica, sans-serif; font-size=
: 12pt; color: rgb(0, 0, 0); background-color: rgb(255, 255, 255);">
If I build the OHCI driver into my kernel, I get nonsensical values in &quo=
t;/sys/bus/firewire/devices/fw0/config_rom&quot;. If I instead build it as =
a module and manually run &quot;modprobe firewire-ohci&quot; after boot, wh=
en I read &quot;/sys/bus/firewire/devices/fw0/config_rom&quot;,
 I get the name of the Juju stack spelled backwards alongside garbled text:=
 <a href=3D"https://pastebin.com/hm7Y6SBr" id=3D"LPlnk">
https://pastebin.com/hm7Y6SBr</a><br>
</div>
<div style=3D"font-family: Calibri, Arial, Helvetica, sans-serif; font-size=
: 12pt; color: rgb(0, 0, 0); background-color: rgb(255, 255, 255);">
<br>
</div>
<div style=3D"font-family: Calibri, Arial, Helvetica, sans-serif; font-size=
: 12pt; color: rgb(0, 0, 0); background-color: rgb(255, 255, 255);">
Regardless of whether I build the OHCI driver into my kernel or as a module=
, if I try to get information about the &quot;fw1&quot; device at &quot;/sy=
s/bus/firewire/devices/fw1/config_rom&quot;, I get the device name spelled =
strangely as well:
<a href=3D"https://pastebin.com/raw/dsHuWrzM" id=3D"LPlnk385994">https://pa=
stebin.com/raw/dsHuWrzM</a><br>
</div>
<div style=3D"font-family: Calibri, Arial, Helvetica, sans-serif; font-size=
: 12pt; color: rgb(0, 0, 0); background-color: rgb(255, 255, 255);">
<br>
</div>
<div style=3D"font-family: Calibri, Arial, Helvetica, sans-serif; font-size=
: 12pt; color: rgb(0, 0, 0); background-color: rgb(255, 255, 255);">
I believe fw1's &quot;config_rom&quot; should read &quot;QImaging Retiga Di=
gital Camera (v100)&quot;.</div>
<div style=3D"font-family: Calibri, Arial, Helvetica, sans-serif; font-size=
: 12pt; color: rgb(0, 0, 0); background-color: rgb(255, 255, 255);">
<br>
</div>
<div style=3D"font-family: Calibri, Arial, Helvetica, sans-serif; font-size=
: 12pt; color: rgb(0, 0, 0); background-color: rgb(255, 255, 255);">
This does not appear to be a problem with my card because it doesn't know a=
nything about the Linux &quot;Juju&quot; stack.</div>
<div style=3D"font-family: Calibri, Arial, Helvetica, sans-serif; font-size=
: 12pt; color: rgb(0, 0, 0); background-color: rgb(255, 255, 255);">
<br>
</div>
<div style=3D"font-family: Calibri, Arial, Helvetica, sans-serif; font-size=
: 12pt; color: rgb(0, 0, 0); background-color: rgb(255, 255, 255);">
Here is my kernel config: <a href=3D"https://pastebin.com/raw/dw9w3KtN" id=
=3D"LPlnk755205">
https://pastebin.com/raw/dw9w3KtN</a><br>
</div>
<div style=3D"font-family: Calibri, Arial, Helvetica, sans-serif; font-size=
: 12pt; color: rgb(0, 0, 0); background-color: rgb(255, 255, 255);">
<br>
</div>
<div style=3D"font-family: Calibri, Arial, Helvetica, sans-serif; font-size=
: 12pt; color: rgb(0, 0, 0); background-color: rgb(255, 255, 255);">
Here is the relevant portion of my `lspci` output: <a href=3D"https://paste=
bin.com/raw/9QFugen9" id=3D"LPlnk593635">
https://pastebin.com/raw/9QFugen9</a><br>
</div>
<div style=3D"font-family: Calibri, Arial, Helvetica, sans-serif; font-size=
: 12pt; color: rgb(0, 0, 0); background-color: rgb(255, 255, 255);">
<br>
</div>
<div style=3D"font-family: Calibri, Arial, Helvetica, sans-serif; font-size=
: 12pt; color: rgb(0, 0, 0); background-color: rgb(255, 255, 255);">
Here is output of `tree /sys/bus/firewire/devices/`: <a href=3D"https://pas=
tebin.com/raw/TMaW1S0T" id=3D"LPlnk401109">
https://pastebin.com/raw/TMaW1S0T</a></div>
<div style=3D"font-family: Calibri, Arial, Helvetica, sans-serif; font-size=
: 12pt; color: rgb(0, 0, 0); background-color: rgb(255, 255, 255);">
<br>
</div>
<div style=3D"font-family: Calibri, Arial, Helvetica, sans-serif; font-size=
: 12pt; color: rgb(0, 0, 0); background-color: rgb(255, 255, 255);">
Here is output of `grep -R . *` in &quot;/sys/bus/firewire/devices/&quot;: =
<a href=3D"https://pastebin.com/raw/6ZGW7fD1" id=3D"LPlnk714496">
https://pastebin.com/raw/6ZGW7fD1</a><br>
</div>
<div style=3D"font-family: Calibri, Arial, Helvetica, sans-serif; font-size=
: 12pt; color: rgb(0, 0, 0); background-color: rgb(255, 255, 255);">
<br>
</div>
<div style=3D"font-family: Calibri, Arial, Helvetica, sans-serif; font-size=
: 12pt; color: rgb(0, 0, 0); background-color: rgb(255, 255, 255);">
It's very strange that the strings in the config_rom's are backwards and ou=
t of order. Could this be an issue of endianness?<br>
</div>
<div style=3D"font-family: Calibri, Arial, Helvetica, sans-serif; font-size=
: 12pt; color: rgb(0, 0, 0); background-color: rgb(255, 255, 255);">
<br>
</div>
<div style=3D"font-family: Calibri, Arial, Helvetica, sans-serif; font-size=
: 12pt; color: rgb(0, 0, 0); background-color: rgb(255, 255, 255);">
(I need to use this exact computer to replicate some existing research, so =
I can't switch to another firewire device, alas. It works on Windows, but u=
sing Windows is off the table as well.) If any of you can suggest a patch w=
ithin the next week that allows
 me to use my firewire devices, I'll buy you dinner.</div>
<div style=3D"font-family: Calibri, Arial, Helvetica, sans-serif; font-size=
: 12pt; color: rgb(0, 0, 0); background-color: rgb(255, 255, 255);">
<br>
</div>
<div style=3D"font-family: Calibri, Arial, Helvetica, sans-serif; font-size=
: 12pt; color: rgb(0, 0, 0); background-color: rgb(255, 255, 255);">
Best Regards,</div>
<div style=3D"font-family: Calibri, Arial, Helvetica, sans-serif; font-size=
: 12pt; color: rgb(0, 0, 0); background-color: rgb(255, 255, 255);">
<br>
</div>
<div style=3D"font-family: Calibri, Arial, Helvetica, sans-serif; font-size=
: 12pt; color: rgb(0, 0, 0); background-color: rgb(255, 255, 255);">
Lukas Yoder<br>
</div>
<div style=3D"font-family: Calibri, Arial, Helvetica, sans-serif; font-size=
: 12pt; color: rgb(0, 0, 0); background-color: rgb(255, 255, 255);">
<br>
</div>
<div style=3D"font-family: Calibri, Arial, Helvetica, sans-serif; font-size=
: 12pt; color: rgb(0, 0, 0); background-color: rgb(255, 255, 255);">
<br>
</div>
<div class=3D"_Entity _EType_OWALinkPreview _EId_OWALinkPreview _EReadonly_=
1"></div>
<br>
</body>
</html>

--_000_MN2PR07MB724736CDFE0D13C83CFEC7A797099MN2PR07MB7247namp_--



