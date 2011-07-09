Date: Sat, 9 Jul 2011 23:39:31 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: list of PHY device IDs (was Re: Read phy registers in tasklet)
Message-ID: <20110709233931.0bc9accd@stein>
In-Reply-To: <4E018D4B.9090607@ladisch.de>
References: <4DFF9E85.1070201@gatzka.org> <20110621100637.7e8b0017@stein>
	<4E005B0D.3080703@ladisch.de> <4E00E271.1030109@gatzka.org>
	<20110621225031.2533b3d9@stein> <4E018D4B.9090607@ladisch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

On Jun 22 Clemens Ladisch wrote:
> Thanks; added to <http://code.google.com/p/jujuutils/wiki/PhyIds>.
[...]
> Stefan, you have a big pile of PHYs; could you find out the list of
> actual IDs when you find the time?

Here you go.

PHY IDs		Chip						Device
-------------------------------------------------------------------------------------------------------------------
00000e:086613	Pinnacle custom chip, link: [11bd:0015]		Pinnacle Studio MovieBoard 12 Ultimate (PC)
00053d:06430a	Agere FW643-e,	link: [11c1:5901] (rev 07)	Unibrain Fireboard800-e Pro Dual
001163:306001	VIA VT6306,	link: [1106:3044] (rev 46)	noname CardBus card
001b8c:038100	JMicron JMB381,	link: [197b:2380]		Asus M3A78-EM
00601d:032361	Agere FW323 or 322, link: [11c1:5811] (rev 61)	Apple Mac mini 1,1
00601d:080201	Agere FW802A					Dvico Momobay CX-1
00601d:080201	Agere FW802B					Dvico Momobay FX-3A
00601d:080201	Agere FW802B					MacPower Prefect II
080028:42308a	TI TSB41LV02A					Formac CD-RW
080028:424296	TI TSB41AB1					Focusrite Saffire PRO 24
080028:424296	TI TSB41AB2					LaCie FireWire Speakers
080028:424296	TI TSB41AB2					MacPower Icecube
080028:424296	TI TSB41AB2					Unibrain Fire-i
080028:424499	TI TSB43AB22/A, link: [104c:8023]		EXSYS EX-6600E
080028:424729	TI XIO2200 or -A, link: [104c:8235] (rev 01)	InLine ExpressCard 2x FireWire 400/ IEEE 1394a
080028:434195	TI TSB41AB3					Belkin F50508
080028:46318a	TI TSB41LV06A					Belkin FireWire 6-port hub
080028:831304	TI TSB81BA3					EXSYS EX-6684 HUB FireWire 1394B with 8 ports
080028:831304	TI TSB81BA3					MacPower Taurus
080028:831304	TI TSB81BA3A					AVLab 2.5" IDE enclosure
080028:831304	TI TSB81BA3A					IOI FWB-IDE01AB
080028:831304	TI TSB81BA3A					MacPower Icecube 800
080028:831306	TI TSB81BA3D					Unibrain FireRepeater-800 PRO 5 port 1394b repeater
080028:831306	TI TSB81BA3D					Unibrain FireRepeater-800, 3 port 1394b repeater
080028:831307	TI TSB81BA3E					IOI FWBU2DSATA12
080028:831307	TI XIO2213*, link: [104c:823f] (rev 01)		Delock 89153, lspci: XIO2213A, stamp: XIO2213BZAY


Devices which I did not want to crack open to look at chip stamps:

PHY IDs		Chip						Device
-------------------------------------------------------------------------------------------------------------------
00004c:000201	unknown, link [1033:00cd] (rev 03)		OrangeMicro OrangeLink PC Card (NEC based)
080028:424296	unknown						Digital Everywhere FireDTV C/CI and T/CI
080028:424296	unknown						Griffin FireWave
080028:424296	unknown						JVC GR-D725E
080028:424296	unknown						Terratec Phase X24FW
080028:46318a	unknown, probably TSB41LV06A or TSB41LV06	ufo shaped 6-port FireWire 400 + 4-port USB 1.1 hub
080028:831304	unknown						hama Traveldrive CF 1394b
080028:831304	unknown, probably TSB81BA3* earlier than D	LaCie FireWire 800 PC Card (TSB82AA2, p.n. 109945)
080028:831304	unknown, probably TSB81BA3* earlier than D	noname TSB82AA2 based CardBus card
080028:831306	unknown, probably TSB81BA3D			MacPower Hydra
timeout		unknown						Apple iSight
timeout		unknown						Canon MV5i MC
timeout		two unknown PHYs in the device			SmartDisk VST portable CD-RW FWCDRW-V8

Those time-outs happened even with poll(..., 12345).

I have got another TSB41AB3 on the Unibrain FireBoard 400 V:3.1 PCILynx
card but don't want to test it right now due to shortage of PCI slots.
-- 
Stefan Richter
-=====-==-== -=== -=--=
http://arcgraph.de/sr/



