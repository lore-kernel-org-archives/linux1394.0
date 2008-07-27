Message-ID: <b1d8b0a70807270032r61611509sea89d5bbe80859dc@mail.gmail.com>
Date: Sun, 27 Jul 2008 07:32:02 +0000
From: "Daniel Jircik" <djircik@gmail.com>
Subject: 1394 not initialized on Gentoo
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_6248_25236750.1217143922204"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

------=_Part_6248_25236750.1217143922204
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi
Stefan was helping me with this on kino-dev . Sugestions welcome.
MSI Mobo K9A2 CF 790X chipset  Quad Core
Sabayon 3.5 (Gentoo)
4G ram
Ohci1394 and ieee1394 not inialized at boot
I can load dv1394 raw1394 and video1394

localhost Desktop # modprobe raw1394 && modprobe dv1394 && modprobe
video1394
localhost Desktop # lsmod | grep 1394 && lsmod | grep firewire
video1394              20592  0
dv1394                 21504  0
raw1394                28416  0
localhost Desktop # dvgrab
Error: no camera exists
localhost Desktop # dvcont play
Could not find any AV/C devices on the 1394 bus.

Here is a diagnostic script per Stefans help:

#bin sh
echo "==============================================="
echo "1394 Diagnostic"
echo "==============================================="
uname -r
lsmod | grep firewire
lsmod | grep 1394
cat /proc/interrupts
ls /sys/bus/{firewire,ieee1394}/devices/
dmesg | grep -e firewire -e 1394
#emerge --search libraw1394  #Gentoo
#euse -i juju  #Gentoo
echo "================================================"
echo "1394 Diagnostic Complete"
echo "================================================"

And the output:


localhost Desktop # sh 1394test.sh
===============================================
1394 Diagnostic
===============================================
2.6.25-sabayon-r1
video1394              20592  0
dv1394                 21504  0
raw1394                28416  0
           CPU0       CPU1       CPU2       CPU3
  0:         91          0          0          0   IO-APIC-edge      timer
  1:          0          0          0          4   IO-APIC-edge      i8042
  4:          0          0          0          2   IO-APIC-edge
  6:          0          0          0          4   IO-APIC-edge      floppy
  8:          0          0          0          0   IO-APIC-edge      rtc
  9:          0          0          0          1   IO-APIC-fasteoi   acpi
 12:          0          9       6242    1369115   IO-APIC-edge      i8042
 14:          0          5       1925     596646   IO-APIC-edge
pata_atiixp
 15:          0          0          0          0   IO-APIC-edge
pata_atiixp
 16:          0          1       4974    2260680   IO-APIC-fasteoi
ohci_hcd:usb2, HDA Intel
 17:          0          0         37       9383   IO-APIC-fasteoi
ohci_hcd:usb3, ohci_hcd:usb5
 18:          0         52      12063   18284923   IO-APIC-fasteoi
ohci_hcd:usb4, ohci_hcd:usb6, nvidia
 19:          0          0         14       1467   IO-APIC-fasteoi
ehci_hcd:usb1
 21:          0          0          0          2   IO-APIC-fasteoi
ohci1394
 22:          0          0        474     136360   IO-APIC-fasteoi   ahci
509:          0          4       1785     378436   PCI-MSI-edge      eth0
NMI:          0          0          0          0   Non-maskable interrupts
LOC:   16575532    9753125    5472433   18853998   Local timer interrupts
RES:    3027694    2632681    2065507    1554249   Rescheduling interrupts
CAL:      18487      19781      19063       2951   function call interrupts
TLB:      19299      15743      13965      16576   TLB shootdowns
TRM:          0          0          0          0   Thermal event interrupts
THR:          0          0          0          0   Threshold APIC interrupts
SPU:          0          0          0          0   Spurious interrupts
ERR:          0
ls: cannot access /sys/bus/firewire/devices/: No such file or directory
/sys/bus/ieee1394/devices/:
ff2584e39b078a2e  fw-host0
[    3.863952] ohci1394: fw-host0: OHCI-1394 1.0 (PCI): IRQ=[21]
MMIO=[febff800-febfffff]  Max Packet=[256]  IR/IT contexts=[4/8]
[    3.870933] ohci1394: fw-host0: Serial EEPROM has suspicious values,
attempting to set max_packet_size to 512 bytes
[    5.347042] ieee1394: Host added: ID:BUS[0-00:1023]
GUID[ff2584e39b078a2e]
[200160.100249] ieee1394: raw1394: /dev/raw1394 device initialized
[200160.115444] NOTE: The dv1394 driver is unsupported and may be removed in
a future Linux release. Use raw1394 instead.
[200160.123216] video1394: Installed video1394 module
Searching...
[ Results for search key : libraw1394 ]
[ Applications found : 1 ]

*  sys-libs/libraw1394
      Latest version available: 1.2.1
      Latest version installed: 1.2.1
      Size of files: 374 kB
      Homepage:      http://www.linux1394.org/
      Description:   library that provides direct access to the IEEE 1394
bus
      License:       LGPL-2.1


global use flags (searching: juju)
************************************************************
no matching entries found

local use flags (searching: juju)
************************************************************
[-    ] juju (media-libs/libdc1394):
Use the new juju firewire stack in the Linux kernel

[-    ] juju (sys-libs/libraw1394):
Use the new juju firewire stack in the Linux kernel

================================================
1394 Diagnostic Complete
================================================

Kind Regards
Daniel Jircik
http://reggaecobras.com

------=_Part_6248_25236750.1217143922204
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
MIME-Version: 1.0
Content-Type: text/plain; charset="ISO-8859-1"

<div dir="ltr">Hi<br>Stefan was helping me with this on kino-dev . Sugestions welcome.<br>MSI Mobo K9A2 CF 790X chipset&nbsp; Quad Core<br>Sabayon 3.5 (Gentoo)<br>4G ram<br>Ohci1394 and ieee1394 not inialized at boot<br>I can load dv1394 raw1394 and video1394<br>
<br>localhost Desktop # modprobe raw1394 &amp;&amp; modprobe dv1394 &amp;&amp; modprobe video1394<br>localhost Desktop # lsmod | grep 1394 &amp;&amp; lsmod | grep firewire<br>video1394&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 20592&nbsp; 0<br>dv1394&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 21504&nbsp; 0<br>
raw1394&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 28416&nbsp; 0<br>localhost Desktop # dvgrab<br>Error: no camera exists<br>localhost Desktop # dvcont play<br>Could not find any AV/C devices on the 1394 bus.<br><br>Here is a diagnostic script per Stefans help:<br>
<br>#bin sh<br>echo &quot;===============================================&quot;<br>echo &quot;1394 Diagnostic&quot;<br>echo &quot;===============================================&quot;<br>uname -r<br>lsmod | grep firewire<br>
lsmod | grep 1394<br>cat /proc/interrupts<br>ls /sys/bus/{firewire,ieee1394}/devices/<br>dmesg | grep -e firewire -e 1394<br>#emerge --search libraw1394&nbsp; #Gentoo<br>#euse -i juju&nbsp; #Gentoo<br>echo &quot;================================================&quot;<br>
echo &quot;1394 Diagnostic Complete&quot;<br>echo &quot;================================================&quot;<br><br>And the output:<br><br><br>localhost Desktop # sh 1394test.sh<br>===============================================<br>
1394 Diagnostic<br>===============================================<br>2.6.25-sabayon-r1<br>video1394&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 20592&nbsp; 0<br>dv1394&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 21504&nbsp; 0<br>raw1394&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 28416&nbsp; 0<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; CPU0&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; CPU1&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; CPU2&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; CPU3<br>
&nbsp; 0:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 91&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0&nbsp;&nbsp; IO-APIC-edge&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; timer<br>&nbsp; 1:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 4&nbsp;&nbsp; IO-APIC-edge&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; i8042<br>&nbsp; 4:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 2&nbsp;&nbsp; IO-APIC-edge<br>
&nbsp; 6:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 4&nbsp;&nbsp; IO-APIC-edge&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; floppy<br>&nbsp; 8:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0&nbsp;&nbsp; IO-APIC-edge&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; rtc<br>&nbsp; 9:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 1&nbsp;&nbsp; IO-APIC-fasteoi&nbsp;&nbsp; acpi<br>
&nbsp;12:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 9&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 6242&nbsp;&nbsp;&nbsp; 1369115&nbsp;&nbsp; IO-APIC-edge&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; i8042<br>&nbsp;14:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 5&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 1925&nbsp;&nbsp;&nbsp;&nbsp; 596646&nbsp;&nbsp; IO-APIC-edge&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; pata_atiixp<br>&nbsp;15:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0&nbsp;&nbsp; IO-APIC-edge&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; pata_atiixp<br>
&nbsp;16:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 1&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 4974&nbsp;&nbsp;&nbsp; 2260680&nbsp;&nbsp; IO-APIC-fasteoi&nbsp;&nbsp; ohci_hcd:usb2, HDA Intel<br>&nbsp;17:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 37&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 9383&nbsp;&nbsp; IO-APIC-fasteoi&nbsp;&nbsp; ohci_hcd:usb3, ohci_hcd:usb5<br>&nbsp;18:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 52&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 12063&nbsp;&nbsp; 18284923&nbsp;&nbsp; IO-APIC-fasteoi&nbsp;&nbsp; ohci_hcd:usb4, ohci_hcd:usb6, nvidia<br>
&nbsp;19:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 14&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 1467&nbsp;&nbsp; IO-APIC-fasteoi&nbsp;&nbsp; ehci_hcd:usb1<br>&nbsp;21:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 2&nbsp;&nbsp; IO-APIC-fasteoi&nbsp;&nbsp; ohci1394<br>&nbsp;22:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 474&nbsp;&nbsp;&nbsp;&nbsp; 136360&nbsp;&nbsp; IO-APIC-fasteoi&nbsp;&nbsp; ahci<br>
509:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 4&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 1785&nbsp;&nbsp;&nbsp;&nbsp; 378436&nbsp;&nbsp; PCI-MSI-edge&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; eth0<br>NMI:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0&nbsp;&nbsp; Non-maskable interrupts<br>LOC:&nbsp;&nbsp; 16575532&nbsp;&nbsp;&nbsp; 9753125&nbsp;&nbsp;&nbsp; 5472433&nbsp;&nbsp; 18853998&nbsp;&nbsp; Local timer interrupts<br>
RES:&nbsp;&nbsp;&nbsp; 3027694&nbsp;&nbsp;&nbsp; 2632681&nbsp;&nbsp;&nbsp; 2065507&nbsp;&nbsp;&nbsp; 1554249&nbsp;&nbsp; Rescheduling interrupts<br>CAL:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 18487&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 19781&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 19063&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 2951&nbsp;&nbsp; function call interrupts<br>TLB:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 19299&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 15743&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 13965&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 16576&nbsp;&nbsp; TLB shootdowns<br>
TRM:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0&nbsp;&nbsp; Thermal event interrupts<br>THR:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0&nbsp;&nbsp; Threshold APIC interrupts<br>SPU:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0&nbsp;&nbsp; Spurious interrupts<br>
ERR:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 0<br>ls: cannot access /sys/bus/firewire/devices/: No such file or directory<br>/sys/bus/ieee1394/devices/:<br>ff2584e39b078a2e&nbsp; fw-host0<br>[&nbsp;&nbsp;&nbsp; 3.863952] ohci1394: fw-host0: OHCI-1394 1.0 (PCI): IRQ=[21]&nbsp; MMIO=[febff800-febfffff]&nbsp; Max Packet=[256]&nbsp; IR/IT contexts=[4/8]<br>
[&nbsp;&nbsp;&nbsp; 3.870933] ohci1394: fw-host0: Serial EEPROM has suspicious values, attempting to set max_packet_size to 512 bytes<br>[&nbsp;&nbsp;&nbsp; 5.347042] ieee1394: Host added: ID:BUS[0-00:1023]&nbsp; GUID[ff2584e39b078a2e]<br>[200160.100249] ieee1394: raw1394: /dev/raw1394 device initialized<br>
[200160.115444] NOTE: The dv1394 driver is unsupported and may be removed in a future Linux release. Use raw1394 instead.<br>[200160.123216] video1394: Installed video1394 module<br>Searching...<br>[ Results for search key : libraw1394 ]<br>
[ Applications found : 1 ]<br><br>*&nbsp; sys-libs/libraw1394<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Latest version available: 1.2.1<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Latest version installed: 1.2.1<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Size of files: 374 kB<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Homepage:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <a href="http://www.linux1394.org/">http://www.linux1394.org/</a><br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Description:&nbsp;&nbsp; library that provides direct access to the IEEE 1394 bus<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; License:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; LGPL-2.1<br><br><br>global use flags (searching: juju)<br>************************************************************<br>
no matching entries found<br><br>local use flags (searching: juju)<br>************************************************************<br>[-&nbsp;&nbsp;&nbsp; ] juju (media-libs/libdc1394):<br>Use the new juju firewire stack in the Linux kernel<br>
<br>[-&nbsp;&nbsp;&nbsp; ] juju (sys-libs/libraw1394):<br>Use the new juju firewire stack in the Linux kernel<br><br>================================================<br>1394 Diagnostic Complete<br>================================================<br>
<br>Kind Regards<br>Daniel Jircik<br><a href="http://reggaecobras.com">http://reggaecobras.com</a><br><br><br><br></div>

------=_Part_6248_25236750.1217143922204--



