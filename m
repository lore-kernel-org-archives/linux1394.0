From: Sandra et Yannig <yannig.perre@laposte.net>
Reply-To: yannig.perre@laposte.net
Subject: Crash with a JVC gr-d23e dv cam
MIME-Version: 1.0
Message-Id: <200407181141.46579.yannig.perre@laposte.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jul 18 02:41:04 2004
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,
 
Recently, I bought a GR-D23E (JVC). So I decide to plug it on my Linux box (a 
mandrake 10 - uname -a = Linux robert 2.6.3-13mdk #1 Tue May 18 18:49:17 EDT 
2004 i686 unknown unknown GNU/Linux). Apparently, my Firewire card is working 
properly. Here is the lspci result :
 
 $ lspci
 00:00.0 Host bridge: VIA Technologies, Inc. VT8377 [KT400 AGP] Host Bridge 
(rev 80)
 00:01.0 PCI bridge: VIA Technologies, Inc. VT8237 PCI Bridge
 00:0b.0 FireWire (IEEE 1394): NEC Corporation: Unknown device 00f2 (rev 01)        
<<<< FIREWIRE CARD
 00:0e.0 Ethernet controller: VIA Technologies, Inc. VT6105 [Rhine-III] (rev 
86)
 00:0f.0 RAID bus controller: VIA Technologies, Inc.: Unknown device 3149 (rev 
80)
 00:0f.1 IDE interface: VIA Technologies, Inc. 
VT82C586A/B/VT82C686/A/B/VT8233/A/C/VT8235
PIPC Bus Master IDE (rev 06)
 00:10.0 USB Controller: VIA Technologies, Inc. USB (rev 81)
 00:10.1 USB Controller: VIA Technologies, Inc. USB (rev 81)
 00:10.2 USB Controller: VIA Technologies, Inc. USB (rev 81)
 00:10.3 USB Controller: VIA Technologies, Inc. USB (rev 81)
 00:10.4 USB Controller: VIA Technologies, Inc. USB 2.0 (rev 86)
 00:11.0 ISA bridge: VIA Technologies, Inc.: Unknown device 3227
 00:11.5 Multimedia audio controller: VIA Technologies, Inc. VT8233/A/8235 
AC97 Audio
Controller (rev 60)
 00:12.0 Ethernet controller: VIA Technologies, Inc. VT6102 [Rhine-II] (rev 
78)
 00:13.0 USB Controller: VIA Technologies, Inc. USB (rev 50)
 00:13.1 USB Controller: VIA Technologies, Inc. USB (rev 50)
 00:13.2 USB Controller: VIA Technologies, Inc. USB 2.0 (rev 51)
 01:00.0 VGA compatible controller: nVidia Corporation NV28 [GeForce4 Ti 4800 
SE] (rev a1)
 
Also, my kernel is loaded with all needed module (I guess ...). Here it is :
 
# lsmod | grep 1394
 video1394              18028  0
 dv1394                 19948  0
 ohci1394               33956  2 video1394,dv1394
 raw1394                27980  0
 ieee1394              287856  4 video1394,dv1394,ohci1394,raw1394
 
But when I try to use kino in order to grab something, kino prints a single 
frame and then ... nothing more. If i try to kill kino, my system freeze but 
if i unplug the camera, kino crash (but not my system) and i cannot access 
the dvcam anymore.
 
I try to upgrade my kernel to 2.6.7 (also libdv, libraw1394, libdc1394) but 
nothing change.
 
How can i contribute in order to make this cam working ?
 
Best Regards,
 
Yannig



