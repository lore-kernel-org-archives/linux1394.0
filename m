Subject: Re: video1394 driver problems with DCAM camera (Basler)
From: Damien Douxchamps <d.douxchamps@tele.ucl.ac.be>
In-Reply-To: <006e01c2aa72$17344390$1f00a8c0@FujitsuLaptop>
References: <006e01c2aa72$17344390$1f00a8c0@FujitsuLaptop>
Message-Id: <1040648119.1164.6.camel@hobbes.tele.ucl.ac.be>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Dec 23 03:21:07 2002
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Rishi Viner <rishiviner@pavement.com.au>
Cc: linux1394-devel@lists.sourceforge.net

Hi Rishi,

Do you have more than 1GB memory on your machine? video1394 does not
work with 1GB+ memory.

Damien=20

On Mon, 2002-12-23 at 11:57, Rishi Viner wrote:
> I have posted this problem a while ago on the user list, but am still
> looking for a solution and want to cast the net a little wider and attract
> some developer interest.
>=20
> We are putting together a video logging system using Basler A301fc and
> A302fc IEEE1394 DCAM specification cameras (www.baslerweb.com) on a dual =
CPU
> AMD Athlon PC under RedHat Linux 8.0 (kernels up to 2.4.20SMP). More deta=
ils
> following.
>=20
> We are having trouble getting the cameras to work when using the video1394
> drivers (running latest drivers from Subversion repo). The scenario is
> usually; we connect the camera, fire up coriander, set-up the camera
> parameters, start receiving data, display the viewing window, receive ran=
dom
> noise and then usually various programs and often the kernel lock up.
> Occasionally (not doing anything obviously different) the set-up just wor=
ks
> and we can even run three cameras at once with no problems. We are finding
> it very difficult just nailing down what differences there are in the sys=
tem
> for when it works and when it doesn't work.
>=20
> Attached below are the various set-up and logs for a situation where the
> set-up failed and another set for a situation where it worked. The only
> difference we can note is that when the system fails, we see a lot of dme=
sg
> lines showing:
>=20
> video1394_0: Waking up iso dma ctx=3D1
>=20
> Does anybody have any ideas on this? We would dearly like to hear from
> anyone with knowledge / experience with the video1394 driver design/set-u=
p.
>=20
> (Also, just to be thorough, we have tried many different hardware set-ups
> such as cable configurations, hubs, cards, etc and are definitely powering
> the cameras correctly. The system does very occasionally work flawlessly).
>=20
> ############### Logs for camera NOT working ####################
>=20
> ------------------------------------------------------------------------
> 1394 Hardware: 1 Basler 302fc camera, and one Texas Instruments TSB12LV26
> firewire card.
>=20
> ------------------------------------------------------------------------
> Kernel: 2.4.20 #1 SMP Fri Dec 13 17:03:30 EST 2002 i686 athlon i386
> GNU/Linux
> IEEE1394 version: rev 719 from svn.
> libraw1394 version: rev 95 from svn.
> libdc1394 latest version from cvs (0.9.1).
>=20
>=20
> ----------------------------------------------------------------------
>   dmesg output
> ----------------------------------------------------------------------
> raw1394: /dev/raw1394 device initialized
> ohci1394: $Rev: 719 $ Ben Collins <bcollins@debian.org>
> ohci1394_0: OHCI-1394 1.0 (PCI): IRQ=3D[18]  MMIO=3D[e4800000-e48007ff]  =
Max
> Packet=3D[2048]
> video1394: Installed video1394 module
> ieee1394: Node added: ID:BUS[00:1023]  GUID[003053196d6cb043]  [Basler AG]
> (Unknown)
> ieee1394: Host added: ID:BUS[01:1023]  GUID[350050c500002895]  [XEROX
> CORPORATION] (Linux OHCI-1394)
> mask: 0000000000000001 usage: 0000000000000000
> video1394_0: Iso receive DMA: 4 buffers of size 913408 allocated for a fr=
ame
> size 909440, each with 224 prgs
> video1394_0: iso context 1 listen on channel 0
> video1394_0: Waking up iso dma ctx=3D1
> video1394_0: Waking up iso dma ctx=3D1
> video1394_0: Waking up iso dma ctx=3D1
> video1394_0: Waking up iso dma ctx=3D1
> .
> .
> .
>=20
>=20
> ------------------------------------------------------------------------
>    lspci output
> ------------------------------------------------------------------------
> 00:00.0 Host bridge: Advanced Micro Devices [AMD] AMD-760 MP [IGD4-2P]
> System Controller (rev 11)
> 00:01.0 PCI bridge: Advanced Micro Devices [AMD] AMD-760 MP [IGD4-2P] AGP
> Bridge00:07.0 ISA bridge: Advanced Micro Devices [AMD] AMD-768 [Opus] ISA
> (rev 05)
> 00:07.1 IDE interface: Advanced Micro Devices [AMD] AMD-768 [Opus] IDE (r=
ev
> 04)
> 00:07.3 Bridge: Advanced Micro Devices [AMD] AMD-768 [Opus] ACPI (rev 03)
> 00:09.0 Ethernet controller: Altima (nee Broadcom) AC1000 Gigabit Ethernet
> (rev 14)
> 00:10.0 PCI bridge: Advanced Micro Devices [AMD] AMD-768 [Opus] PCI (rev =
05)
> 01:05.0 VGA compatible controller: nVidia Corporation NV17 [GeForce4 MX44=
0]
> (rev a3)
> 02:00.0 USB Controller: Advanced Micro Devices [AMD] AMD-768 [Opus] USB (=
rev
> 07)02:04.0 Multimedia audio controller: C-Media Electronics Inc CM8738 (r=
ev
> 10)
> 02:05.0 FireWire (IEEE 1394): Texas Instruments TSB12LV26 IEEE-1394
> Controller (Link)
> 02:06.0 RAID bus controller: Triones Technologies, Inc. HPT374 (rev 07)
> 02:06.1 RAID bus controller: Triones Technologies, Inc. HPT374 (rev 07)
>=20
>=20
> ------------------------------------------------------------------------
>    /proc/bus/ieee1394/devices
> ------------------------------------------------------------------------
> Node[00:1023]  GUID[003053196d6cb043]:
>   Vendor ID   : `Basler AG' [0x003053]
>   Capabilities: 0x0083c0
>   Tlabel stats:
>     Free  : 64
>     Total : 184
>     Mask  : 0000000000000000
>   Bus Options :
>     IRMC(0) CMC(0) ISC(1) BMC(0) PMC(0) GEN(0)
>     LSPD(0) MAX_REC(128) CYC_CLK_ACC(255)
>   Unit Directory 0:
>     Software Spec ID : 00a02d
>     Software Version : 000101
>     Length (in quads): 0
> Node[01:1023]  GUID[350050c500002895]:
>   Vendor ID   : `XEROX CORPORATION' [0x000000]
>   Vendor text : `Linux OHCI-1394'
>   Capabilities: 0x0083c0
>   Tlabel stats:
>     Free  : 64
>     Total : 29
>     Mask  : 0000000000000000
>   Bus Options :
>     IRMC(1) CMC(1) ISC(1) BMC(0) PMC(0) GEN(0)
>     LSPD(2) MAX_REC(2048) CYC_CLK_ACC(0)
>   Host Node Status:
>     Host Driver     : ohci1394
>     Nodes connected : 2
>     Nodes active    : 2
>     SelfIDs received: 2
>     Irm ID          : [01:1023]
>     BusMgr ID       : [01:1023]
>     In Bus Reset    : no
>     Root            : yes
>     Cycle Master    : yes
>     IRM             : yes
>     Bus Manager     : yes
>=20
> ############### Logs for camera WORKING fine ####################
>=20
> ------------------------------------------------------------------------
> 1394 Hardware: 1 Basler 302fc camera, and one Texas Instruments TSB12LV26
> firewire card.
>=20
> ------------------------------------------------------------------------
> Kernel: 2.4.20 #1 SMP Fri Dec 13 17:03:30 EST 2002 i686 athlon i386
> GNU/Linux
> IEEE1394 version: rev 719 from svn.
> libraw1394 version: rev 95 from svn.
> libdc1394 latest version from cvs (0.9.1).
>=20
>=20
> ----------------------------------------------------------------------
>   dmesg output
> ----------------------------------------------------------------------
> raw1394: /dev/raw1394 device initialized
> ohci1394: $Rev: 719 $ Ben Collins <bcollins@debian.org>
> ohci1394_0: OHCI-1394 1.0 (PCI): IRQ=3D[18]  MMIO=3D[e4800000-e48007ff]  =
Max
> Packet=3D[2048]
> ieee1394: Host is IRM but not root, resetting
> video1394: Installed video1394 module
> ieee1394: Node added: ID:BUS[00:1023]  GUID[003053196d6cb043]  [Basler AG]
> (Unknown)
> ieee1394: Host added: ID:BUS[01:1023]  GUID[350050c500002895]  [XEROX
> CORPORATION] (Linux OHCI-1394)
> mask: 0000000000000001 usage: 0000000000000000
> video1394_0: Iso receive DMA: 4 buffers of size 913408 allocated for a fr=
ame
> size 909440, each with 224 prgs
> video1394_0: iso context 1 listen on channel 0
>=20
> ------------------------------------------------------------------------
>    lspci output
> ------------------------------------------------------------------------
> 00:00.0 Host bridge: Advanced Micro Devices [AMD] AMD-760 MP [IGD4-2P]
> System Controller (rev 11)
> 00:01.0 PCI bridge: Advanced Micro Devices [AMD] AMD-760 MP [IGD4-2P] AGP
> Bridge00:07.0 ISA bridge: Advanced Micro Devices [AMD] AMD-768 [Opus] ISA
> (rev 05)
> 00:07.1 IDE interface: Advanced Micro Devices [AMD] AMD-768 [Opus] IDE (r=
ev
> 04)
> 00:07.3 Bridge: Advanced Micro Devices [AMD] AMD-768 [Opus] ACPI (rev 03)
> 00:09.0 Ethernet controller: Altima (nee Broadcom) AC1000 Gigabit Ethernet
> (rev 14)
> 00:10.0 PCI bridge: Advanced Micro Devices [AMD] AMD-768 [Opus] PCI (rev =
05)
> 01:05.0 VGA compatible controller: nVidia Corporation NV17 [GeForce4 MX44=
0]
> (rev a3)
> 02:00.0 USB Controller: Advanced Micro Devices [AMD] AMD-768 [Opus] USB (=
rev
> 07)02:04.0 Multimedia audio controller: C-Media Electronics Inc CM8738 (r=
ev
> 10)
> 02:05.0 FireWire (IEEE 1394): Texas Instruments TSB12LV26 IEEE-1394
> Controller (Link)
> 02:06.0 RAID bus controller: Triones Technologies, Inc. HPT374 (rev 07)
> 02:06.1 RAID bus controller: Triones Technologies, Inc. HPT374 (rev 07)
>=20
>=20
> ------------------------------------------------------------------------
>    /proc/bus/ieee1394/devices
> ------------------------------------------------------------------------
> Node[00:1023]  GUID[003053196d6cb043]:
>   Vendor ID   : `Basler AG' [0x003053]
>   Capabilities: 0x0083c0
>   Tlabel stats:
>     Free  : 64
>     Total : 1161
>     Mask  : 0000000000000000
>   Bus Options :
>     IRMC(0) CMC(0) ISC(1) BMC(0) PMC(0) GEN(0)
>     LSPD(0) MAX_REC(128) CYC_CLK_ACC(255)
>   Unit Directory 0:
>     Software Spec ID : 00a02d
>     Software Version : 000101
>     Length (in quads): 0
> Node[01:1023]  GUID[350050c500002895]:
>   Vendor ID   : `XEROX CORPORATION' [0x000000]
>   Vendor text : `Linux OHCI-1394'
>   Capabilities: 0x0083c0
>   Tlabel stats:
>     Free  : 64
>     Total : 34
>     Mask  : 0000000000000000
>   Bus Options :
>     IRMC(1) CMC(1) ISC(1) BMC(0) PMC(0) GEN(0)
>     LSPD(2) MAX_REC(2048) CYC_CLK_ACC(0)
>   Host Node Status:
>     Host Driver     : ohci1394
>     Nodes connected : 2
>     Nodes active    : 2
>     SelfIDs received: 2
>     Irm ID          : [01:1023]
>     BusMgr ID       : [01:1023]
>     In Bus Reset    : no
>     Root            : yes
>     Cycle Master    : yes
>     IRM             : yes
>     Bus Manager     : yes
>=20
>=20
>=20
> Rishi Viner
> Pavement Management Services Victoria
> PO Box 2138
> East Ivanhoe
> Victoria 3079
>=20
> Phone: +61 3 9455 2711
> Fax:      +61 3 9455 2722
>=20
> www.pavement.com.au
>=20
>=20
>=20
> -------------------------------------------------------
> This sf.net email is sponsored by:ThinkGeek
> Welcome to geek heaven.
> http://thinkgeek.com/sf
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
--=20
  _    Damien Douxchamps
 (=B0-   PhD Student / Research Assistant
 //\   Image Processing Group, Telecom Laboratory, UCL, Belgium
 V_/_  http://www.tele.ucl.ac.be/MEMBERS/Douxchamps_Damien_e.html




