Message-ID: <20040314194044.71922.qmail@web21407.mail.yahoo.com>
From: Secure Z <securez1984@yahoo.com>
Subject: Toshiba Satellite 5105 Support
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Mar 14 11:41:05 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: bcollins@debian.org
Cc: stefanr@s5r6.in-berlin.de, linux1394-devel@lists.sourceforge.net, linux1394-user@lists.sourceforge.net

Ben,

Support for the 1394a TI chipset, TSB43AB22/A, still
does not work with the latest kernels. The external
firewire disk ADS Technologies DLX-185 works fine on
WinXP on the other bootable side of the same laptop.

I've not been able to get the older kernels (2.4.19 -
2.4.20) to compile on Fedora FC1. 

Has anyone else been able to fix the driver problem?

LSPCI:
 
02:07.0 FireWire (IEEE 1394): Texas Instruments
TSB43AB22/A IEEE-1394a-2000 Controller (PHY/Link)
                                                      
                                                      
                                                      
                                                      
                                                   
LSMOD:
 
raw1394                33516  0
sbp2                   23944  0
ohci1394               35204  0
ieee1394              317876  3 raw1394,sbp2,ohci1394
 
###########################################################################################
 
DMESG kernel 2.6.4-rc2 w ieee1394 svn 1181:
 
ohci1394: $Rev: 1181 $ Ben Collins
<bcollins@debian.org>
ohci1394: fw-host0: Set PHY Reg timeout
[0xffffffff/0x00004000/100]
ohci1394: fw-host0: Runaway loop while stopping
context: ...
ohci1394: fw-host0: Runaway loop while stopping
context: ...
ohci1394: fw-host0: Runaway loop while stopping
context: ...
ohci1394: fw-host0: Runaway loop while stopping
context: ...
ohci1394: fw-host0: OHCI-1394 165.165 (PCI): IRQ=[11] 
MMIO=[30000800-30000fff]  Max Packet=[65536]
ohci1394: fw-host0: Set PHY Reg timeout
[0xffffffff/0x00004000/100]
ohci1394: fw-host0: Set PHY Reg timeout
[0xffffffff/0x00004000/100]
ohci1394: fw-host0: Serial EEPROM has suspicious
values, attempting to setting max_packet_size to 512
bytes
ohci1394: fw-host0: Set PHY Reg timeout
[0xffffffff/0x00004000/100]
sbp2: $Rev: 1170 $ Ben Collins <bcollins@debian.org>
ieee1394: raw1394: /dev/raw1394 device initialized
 
###########################################################################################
 
DMESG kernel 2.6.4:
 
ohci1394: $Rev: 1181 $ Ben Collins
<bcollins@debian.org>
ohci1394: fw-host0: Set PHY Reg timeout
[0xffffffff/0x00004000/100]
ohci1394: fw-host0: Runaway loop while stopping
context: ...
ohci1394: fw-host0: Runaway loop while stopping
context: ...
ohci1394: fw-host0: Runaway loop while stopping
context: ...
ohci1394: fw-host0: Runaway loop while stopping
context: ...
ohci1394: fw-host0: OHCI-1394 165.165 (PCI): IRQ=[11] 
MMIO=[30000800-30000fff]  Max Packet=[65536]
ohci1394: fw-host0: Set PHY Reg timeout
[0xffffffff/0x00004000/100] (repeated 30 times)
ohci1394: fw-host0: Serial EEPROM has suspicious
values, attempting to setting max_packet_size to 512
bytes
ohci1394: fw-host0: Set PHY Reg timeout
[0xffffffff/0x00004000/100]
sbp2: $Rev: 1170 $ Ben Collins <bcollins@debian.org>
ieee1394: raw1394: /dev/raw1394 device initialized
 
###########################################################################################
 
DMESG kernel 2.6.4 w ieee1394 svn 1190:
 
ohci1394: $Rev: 1181 $ Ben Collins
<bcollins@debian.org>
ohci1394: fw-host0: Set PHY Reg timeout
[0xffffffff/0x00004000/100]
ohci1394: fw-host0: Runaway loop while stopping
context: ...
ohci1394: fw-host0: Runaway loop while stopping
context: ...
ohci1394: fw-host0: Runaway loop while stopping
context: ...
ohci1394: fw-host0: Runaway loop while stopping
context: ...
ohci1394: fw-host0: OHCI-1394 165.165 (PCI): IRQ=[11] 
MMIO=[30000800-30000fff]  Max Packet=[65536]
ohci1394: fw-host0: Set PHY Reg timeout
[0xffffffff/0x00004000/100] (repeated 30 times)
ohci1394: fw-host0: Serial EEPROM has suspicious
values, attempting to setting max_packet_size to 512
bytes
ohci1394: fw-host0: Set PHY Reg timeout
[0xffffffff/0x00004000/100]
sbp2: $Rev: 1183 $ Ben Collins <bcollins@debian.org>
ieee1394: raw1394: /dev/raw1394 device initialized
 
###########################################################################################

Thanks
Secure Z

__________________________________
Do you Yahoo!?
Yahoo! Mail - More reliable, more storage, less spam
http://mail.yahoo.com



