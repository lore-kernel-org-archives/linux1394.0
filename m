From: <garlicbread@ntlworld.com>
Subject: issues with TSB43AB22
MIME-Version: 1.0
Message-Id: <20040508190055.JDRT27639.mta01-svc.ntlworld.com@[62.253.162.61]>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat May  8 12:02:00 2004
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hello, this is my first post here
I've been having similar problems to some other users here regarding the Texas Instruments TSB43AB22/A chipset (OHCI)
and firewire under linux

The hardware this is being used with is a Toshiba Satalite S5100-603 Laptop
latest Gentoo with a kernel 2.6.6-rc3-love4
I've spotted some posts within the archives suggesting that this may be a Bios / hardware issue, but I don't think this is the case

1. I've tested the host controller on the laptop with a Genesys Firewire enclosure (DVDR-A07 drive) within win XP with no problems

2. the same enclosure has been tested on a desktop PC that has a different firewire chipset (Audigy 2) which does appear to work under Linux because it's a different chipset
(hence there's is nothing wrong with the enclosure under Linux)

3. It's true that the toshiba Laptops do not have a bios as such, they are called Legacy free systems, which means that they have none of the old PS/2 Parallel ports etc
(everything is done via USB / PCI etc)
There is a lump of code that displays the toshiba logo on bootup and allows you to select the bootup device,
but everything else (passwords / Bluetooth enable) is controlled from within the OS

There are Toshiba Kernel module drivers to "switch on" certain bits of hardware, but this is mostly for special devices such as Toshiba specific acpi (manually triggering the fan etc) and for special devices such as the LCD mousepad or a bluetooth controller.
since the firewire controller is on the PCI bus and everything else on this bus is switched "on" by default
I doubt this is something that needs to be "enabled" first of all unless it's some form of acpi issue,
(I don't know that much about the PCI bus)
but I'm guessing that it's not a toshiba issue

4. I've spotted some other posts via google relating to the same Chipset but for a seperate PCI card
which would also seem to suggest that it's not a Toshiba issue

5. I've attempted to use the current Subversion CVS drivers, but this also has the same result

6. I've spotted this in the archives http://sourceforge.net/mailarchive/message.php?msg_id=1458191
this appears to be a patch that was merged into the main tree at some point, the only difference between this patch and the current code appears to be a mdelay statement
adding this makes no difference however, and I think the problem is prior to this perhaps in ohci_irq_handler anyway
considering that the first problem (runaway context) shown appears to originate from ohci1394_stop_context which is called further up in the code

without the drivers loaded

lspci -s 02:07.0 -vvv
0000:02:07.0 FireWire (IEEE 1394): Texas Instruments TSB43AB22/A IEEE-1394a-2000 Controller (PHY/Link) (prog-if 10 [OHCI])
        Subsystem: Toshiba America Info Systems: Unknown device 0001
        Control: I/O- Mem- BusMaster- SpecCycle- MemWINV- VGASnoop- ParErr- Stepping- SERR- FastB2B-
        Status: Cap+ 66Mhz- UDF- FastB2B- ParErr- DEVSEL=medium >TAbort- <TAbort- <MAbort- >SERR- <PERR-
        Interrupt: pin A routed to IRQ 11
        Region 0: Memory at 20000800 (32-bit, non-prefetchable) [disabled]
        Region 1: Memory at 20004000 (32-bit, non-prefetchable) [disabled] [size=16K]
        Capabilities: [44] Power Management version 2
                Flags: PMEClk- DSI- D1+ D2+ AuxCurrent=55mA PME(D0+,D1+,D2+,D3hot+,D3cold+)
                Status: D3 PME-Enable- DSel=0 DScale=0 PME-

lspci -s 02:07.0 -xxx
0000:02:07.0 FireWire (IEEE 1394): Texas Instruments TSB43AB22/A IEEE-1394a-2000 Controller (PHY/Link)
00: 4c 10 23 80 00 00 10 02 00 10 00 0c 08 40 00 00
10: 00 08 00 20 00 40 00 20 00 00 00 00 00 00 00 00
20: 00 00 00 00 00 00 00 00 00 00 00 00 79 11 01 00
30: 00 00 00 00 44 00 00 00 00 00 00 00 ff 01 02 04
40: 00 00 00 00 01 00 42 fe 03 00 00 00 00 00 00 00
50: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
60: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
70: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
80: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
90: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
a0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
b0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
c0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
d0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
e0: 00 00 00 00 00 00 00 00 00 00 00 00 08 00 00 00
f0: 10 80 00 00 82 10 00 00 79 11 01 00 00 00 00 00


after inserting ieee1394 and ohci1394

lspci -s 02:07.0 -vvv
0000:02:07.0 FireWire (IEEE 1394): Texas Instruments TSB43AB22/A IEEE-1394a-2000 Controller (PHY/Link) (prog-if 10 [OHCI])
        Subsystem: Toshiba America Info Systems: Unknown device 0001
        Control: I/O- Mem+ BusMaster+ SpecCycle- MemWINV- VGASnoop- ParErr- Stepping- SERR- FastB2B-
        Status: Cap+ 66Mhz- UDF- FastB2B- ParErr- DEVSEL=medium >TAbort- <TAbort- <MAbort- >SERR- <PERR-
        Latency: 64 (500ns min, 1000ns max)
        Interrupt: pin A routed to IRQ 11
        Region 0: [virtual] Memory at 20000800 (32-bit, non-prefetchable)
        Region 1: [virtual] Memory at 20004000 (32-bit, non-prefetchable) [size=16K]
        Capabilities: [44] Power Management version 2
                Flags: PMEClk- DSI- D1+ D2+ AuxCurrent=55mA PME(D0+,D1+,D2+,D3hot+,D3cold+)
                Status: D0 PME-Enable- DSel=0 DScale=0 PME-

lspci -s 02:07.0 -xxx
0000:02:07.0 FireWire (IEEE 1394): Texas Instruments TSB43AB22/A IEEE-1394a-2000 Controller (PHY/Link)
00: 4c 10 23 80 06 00 10 02 00 10 00 0c 00 40 00 00
10: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
20: 00 00 00 00 00 00 00 00 00 00 00 00 79 11 01 00
30: 00 00 00 00 44 00 00 00 00 00 00 00 00 01 02 04
40: 00 00 00 00 01 00 42 fe 00 00 00 00 00 00 00 00
50: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
60: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
70: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
80: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
90: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
a0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
b0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
c0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
d0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
e0: 00 00 00 00 00 00 00 00 00 00 00 00 08 00 00 00
f0: 10 80 00 00 82 10 00 00 79 11 01 00 00 00 00 00



log output with debug set to on:

ieee1394: Initialized config rom entry `ip1394'
ieee1394: raw1394: /dev/raw1394 device initialized
ohci1394: $Rev: 1203 $ Ben Collins <bcollins@debian.org>
PCI: Enabling device 0000:02:07.0 (0000 -> 0002)
PCI: Setting latency timer of device 0000:02:07.0 to 64
ohci1394: fw-host0: Remapped memory spaces reg 0xe117c800
ieee1394.agent[8768]: ... no drivers for IEEE1394 product 0x/0x/0x
ohci1394: fw-host0: Soft reset finished
ohci1394: fw-host0: Iso contexts reg: 000000a8 implemented: ffffffff
ohci1394: fw-host0: 32 iso receive contexts available
ohci1394: fw-host0: Iso contexts reg: 00000098 implemented: ffffffff
ohci1394: fw-host0: 32 iso transmit contexts available
ohci1394: fw-host0: Set PHY Reg timeout [0xffffffff/0x00004000/100]
ohci1394: fw-host0: Runaway loop while stopping context: ...
ohci1394: fw-host0: Receive DMA ctx=0 initialized
ohci1394: fw-host0: Runaway loop while stopping context: ...
ohci1394: fw-host0: Receive DMA ctx=0 initialized
ohci1394: fw-host0: Runaway loop while stopping context: ...
ohci1394: fw-host0: Transmit DMA ctx=0 initialized
ohci1394: fw-host0: Runaway loop while stopping context: ...
ohci1394: fw-host0: Transmit DMA ctx=1 initialized
ohci1394: fw-host0: OHCI-1394 165.165 (PCI): IRQ=[11]  MMIO=[20000800-20000fff]  Max Packet=[65536]
ohci1394: fw-host0: Set PHY Reg timeout [0xffffffff/0x00004000/100]
ohci1394: fw-host0: Set PHY Reg timeout [0xffffffff/0x00004000/100]
ohci1394: fw-host0: Set PHY Reg timeout [0xffffffff/0x00004000/100]
ohci1394: fw-host0: Set PHY Reg timeout [0xffffffff/0x00004000/100]
ohci1394: fw-host0: Set PHY Reg timeout [0xffffffff/0x00004000/100]
ohci1394: fw-host0: Set PHY Reg timeout [0xffffffff/0x00004000/100]
ohci1394: fw-host0: Set PHY Reg timeout [0xffffffff/0x00004000/100]
ohci1394: fw-host0: Set PHY Reg timeout [0xffffffff/0x00004000/100]
ohci1394: fw-host0: Set PHY Reg timeout [0xffffffff/0x00004000/100]
ohci1394: fw-host0: Set PHY Reg timeout [0xffffffff/0x00004000/100]
ohci1394: fw-host0: Set PHY Reg timeout [0xffffffff/0x00004000/100]
ohci1394: fw-host0: Set PHY Reg timeout [0xffffffff/0x00004000/100]
ohci1394: fw-host0: Set PHY Reg timeout [0xffffffff/0x00004000/100]
ohci1394: fw-host0: Set PHY Reg timeout [0xffffffff/0x00004000/100]
ohci1394: fw-host0: Set PHY Reg timeout [0xffffffff/0x00004000/100]
ohci1394: fw-host0: Set PHY Reg timeout [0xffffffff/0x00004000/100]
ohci1394: fw-host0: Set PHY Reg timeout [0xffffffff/0x00004000/100]
ohci1394: fw-host0: Set PHY Reg timeout [0xffffffff/0x00004000/100]
ohci1394: fw-host0: Set PHY Reg timeout [0xffffffff/0x00004000/100]
ohci1394: fw-host0: Set PHY Reg timeout [0xffffffff/0x00004000/100]
ohci1394: fw-host0: Set PHY Reg timeout [0xffffffff/0x00004000/100]
ohci1394: fw-host0: Set PHY Reg timeout [0xffffffff/0x00004000/100]
ohci1394: fw-host0: Set PHY Reg timeout [0xffffffff/0x00004000/100]
ohci1394: fw-host0: Set PHY Reg timeout [0xffffffff/0x00004000/100]
ohci1394: fw-host0: Set PHY Reg timeout [0xffffffff/0x00004000/100]
ohci1394: fw-host0: Set PHY Reg timeout [0xffffffff/0x00004000/100]
ohci1394: fw-host0: Set PHY Reg timeout [0xffffffff/0x00004000/100]
ohci1394: fw-host0: Set PHY Reg timeout [0xffffffff/0x00004000/100]
ohci1394: fw-host0: Set PHY Reg timeout [0xffffffff/0x00004000/100]
ohci1394: fw-host0: Set PHY Reg timeout [0xffffffff/0x00004000/100]
ohci1394: fw-host0: Serial EEPROM has suspicious values, attempting to setting max_packet_size to 512 bytes
ohci1394: fw-host0:     EEPROM Present: 1
ohci1394: fw-host0:     EEPROM 00: ff
ohci1394: fw-host0:     EEPROM 01: ff
ohci1394: fw-host0:     EEPROM 02: ff
ohci1394: fw-host0:     EEPROM 03: ff
ohci1394: fw-host0:     EEPROM 04: ff
ohci1394: fw-host0:     EEPROM 05: ff
ohci1394: fw-host0:     EEPROM 06: ff
ohci1394: fw-host0:     EEPROM 07: ff
ohci1394: fw-host0:     EEPROM 08: ff
ohci1394: fw-host0:     EEPROM 09: ff
ohci1394: fw-host0:     EEPROM 0a: ff
ohci1394: fw-host0:     EEPROM 0b: ff
ohci1394: fw-host0:     EEPROM 0c: ff
ohci1394: fw-host0:     EEPROM 0d: ff
ohci1394: fw-host0:     EEPROM 0e: ff
ohci1394: fw-host0:     EEPROM 0f: ff
ohci1394: fw-host0:     EEPROM 10: ff
ohci1394: fw-host0:     EEPROM 11: ff
ohci1394: fw-host0:     EEPROM 12: ff
ohci1394: fw-host0:     EEPROM 13: ff
ohci1394: fw-host0:     EEPROM 14: ff
ohci1394: fw-host0:     EEPROM 15: ff
ohci1394: fw-host0:     EEPROM 16: ff
ohci1394: fw-host0:     EEPROM 17: ff
ohci1394: fw-host0:     EEPROM 18: ff
ohci1394: fw-host0:     EEPROM 19: ff
ohci1394: fw-host0:     EEPROM 1a: ff
ohci1394: fw-host0:     EEPROM 1b: ff
ohci1394: fw-host0:     EEPROM 1c: ff
ohci1394: fw-host0:     EEPROM 1d: ff
ohci1394: fw-host0:     EEPROM 1e: ff
ohci1394: fw-host0:     EEPROM 1f: ff
ieee1394: CSR: setting expire to 98, HZ=1000
ohci1394: fw-host0: Set PHY Reg timeout [0xffffffff/0x00004000/100]
ohci1394: fw-host0: Device removed.
ohci1394: fw-host0: Device removed.
ohci1394: fw-host0: Device removed.
ohci1394: fw-host0: Device removed.


-----------------------------------------
Email provided by http://www.ntlhome.com/





