Message-ID: <20040219145226.2186.qmail@web21408.mail.yahoo.com>
From: Secure Z <securez1984@yahoo.com>
Subject: Supported External Firewire Disk Drive?
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 19 06:58:04 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net, linux1394-user@lists.sourceforge.net

I'm just wondering if anyone else has the following
hardware combination and has gotten them to work on
any linux kernel and distribution.

Toshiba Satellite 5105 S501 with 
FireWire (IEEE 1394): Texas Instruments TSB43AB22/A
IEEE-1394a-2000 Controller (PHY/Link)

ADS Technologies DLX-185 External Enclosure for Maxtor
120GB Drive

The combination works fine in Windows XP.

Here's the abbreviated dmesg output with Fedora Core 1
distribution, kernel 2.6.3-rc4, and ieee1394 SVN
02/16/04.

ohci1394: $Rev: 1131 $ Ben Collins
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
sbp2: $Rev: 1130 $ Ben Collins <bcollins@debian.org>
raw1394: /dev/raw1394 device initialized
ohci1394: fw-host0: Set PHY Reg timeout
[0xffffffff/0x00004000/100]

Thanks for any insight.
Secure Z


__________________________________
Do you Yahoo!?
Yahoo! Mail SpamGuard - Read only the mail you want.
http://antispam.yahoo.com/tools



