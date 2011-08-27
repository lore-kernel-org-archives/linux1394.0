MIME-Version: 1.0
Date: Sat, 27 Aug 2011 15:54:28 -0700
Message-ID: <CAKjFQhuFpN4sjgce-ANtGtLO9MXANJE5w2J7tscJg0QSTodtcw@mail.gmail.com>
Subject: Unstable connection using JMicron controller
From: Chase Douglas <chasedouglas@gmail.com>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

I am trying to use a PACE RNG-110 cable receiver for MythTV using a
JMicron firewire card [1]. Unfortunately, whenever I try to use the
firewire card through MythTV it usually freezes, causing me to rmmod
firewire-ohci. Sometimes the rmmod deadlocks, requiring me to reboot.

I have tested Ubuntu 10.10 and 11.04 kernels (2.6.35 and 2.6.38
-stable series) and the mainline kernel as of today. Normally nothing
is output in the syslog when the bug occurs, but using the mainline
kernel I got the following:

firewire_ohci: DMA context IR0 has stopped, error code: evt_descriptor_read

I am a regular kernel developer, though not in this area, so I would
be happy to help find a resolution to this bug.

Thanks!

-- Chase

[1]
04:00.0 FireWire (IEEE 1394): JMicron Technology Corp. IEEE 1394 Host
Controller (prog-if 10)
=A0 =A0 =A0 =A0 Subsystem: JMicron Technology Corp. IEEE 1394 Host Controll=
er
=A0 =A0 =A0 =A0 Control: I/O+ Mem+ BusMaster+ SpecCycle- MemWINV- VGASnoop-
ParErr- Stepping- SERR- FastB2B- DisINTx-
=A0 =A0 =A0 =A0 Status: Cap+ 66MHz- UDF- FastB2B- ParErr- DEVSEL=3Dfast >TA=
bort-
<TAbort- <MAbort- >SERR- <PERR- INTx-
=A0 =A0 =A0 =A0 Latency: 0, Cache Line Size: 64 bytes
=A0 =A0 =A0 =A0 Interrupt: pin A routed to IRQ 10
=A0 =A0 =A0 =A0 Region 0: Memory at f3dff800 (32-bit, non-prefetchable) [si=
ze=3D2K]
=A0 =A0 =A0 =A0 Region 1: Memory at f3dff400 (32-bit, non-prefetchable) [si=
ze=3D128]
=A0 =A0 =A0 =A0 Region 4: Memory at f3dff000 (32-bit, non-prefetchable) [si=
ze=3D128]
=A0 =A0 =A0 =A0 Region 5: Memory at f3dfec00 (32-bit, non-prefetchable) [si=
ze=3D128]
=A0 =A0 =A0 =A0 Capabilities: <access denied>
=A0 =A0 =A0 =A0 Kernel driver in use: firewire_ohci
=A0 =A0 =A0 =A0 Kernel modules: firewire-ohci



