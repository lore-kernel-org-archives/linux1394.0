Message-ID: <fd8d0180601250714w3a9ddee7q@mail.gmail.com>
From: Francois Barre <francois.barre@gmail.com>
Subject: CPU and system load on high sbp2 activity
In-Reply-To: <fd8d0180601250050g42b60db1t@mail.gmail.com>
MIME-Version: 1.0
Content-Type: multipart/mixed; 
	boundary="----=_Part_14746_27675626.1138202048198"
References: <fd8d0180601250050g42b60db1t@mail.gmail.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jan 25 07:15:06 2006
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

------=_Part_14746_27675626.1138202048198
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

(original post to linux1394-user, but may be a -devel topic afterall...)

Hello all,

Running two sbp2 drives (IDE via Firewire with a Oxford 91x chipset),
I notice a high cpu load.
My motherboard is a VIA M10K Nehemiah running at 1Ghz.
Attached are lspci and a dump of iostat showing nearly 50% system
activity and 50% iowait on a disk-to-disk copy (at fs level, maybe I
shall have done a dd...). Average copy rate is 10MB/s.
I guess the 50% iowait is quite normal, according to the fact that
latency is high on such systems.
But what about the high system load ? Is it due to ieee1394 or sbp2
layer ? Does it come from the (I must confess) desastrous usage of RAM
bandwidth in such motherboards ?
How could I profile driver ?
If you have any clues, I would be glad,

Regards,

F.-E.B.

------=_Part_14746_27675626.1138202048198
Content-Type: text/plain; name=iostat.txt; charset=us-ascii
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="iostat.txt"

Linux 2.6.13.4 (cerby) 	01/25/06

Time: 08:10:32
avg-cpu:  %user   %nice %system %iowait  %steal   %idle
           9.09    0.04    1.50    0.70    0.00   88.67

Device:            tps    kB_read/s    kB_wrtn/s    kB_read    kB_wrtn
sda               3.43        75.20        24.92    9847492    3263356
sdb               0.54         0.36        54.45      46771    7129882

Time: 08:10:33
avg-cpu:  %user   %nice %system %iowait  %steal   %idle
           2.00    0.00   50.00   48.00    0.00    0.00

Device:            tps    kB_read/s    kB_wrtn/s    kB_read    kB_wrtn
sda             161.00     10060.00         4.00      10060          4
sdb             105.00         0.00     11672.00          0      11672

Time: 08:10:34
avg-cpu:  %user   %nice %system %iowait  %steal   %idle
           2.97    0.00   47.52   49.50    0.00    0.00

Device:            tps    kB_read/s    kB_wrtn/s    kB_read    kB_wrtn
sda             163.37     10277.23         3.96      10380          4
sdb             106.93         0.00     11912.87          0      12032

Time: 08:10:35
avg-cpu:  %user   %nice %system %iowait  %steal   %idle
           1.00    0.00   38.00   61.00    0.00    0.00

Device:            tps    kB_read/s    kB_wrtn/s    kB_read    kB_wrtn
sda             144.00      9000.00         4.00       9000          4
sdb             111.00         0.00     12512.00          0      12512

Time: 08:10:36
avg-cpu:  %user   %nice %system %iowait  %steal   %idle
           4.00    0.00   42.00   54.00    0.00    0.00

Device:            tps    kB_read/s    kB_wrtn/s    kB_read    kB_wrtn
sda             138.00      8168.00         4.00       8168          4
sdb             113.00         4.00     19608.00          4      19608

Time: 08:10:37
avg-cpu:  %user   %nice %system %iowait  %steal   %idle
           0.99    0.00   11.88   87.13    0.00    0.00

Device:            tps    kB_read/s    kB_wrtn/s    kB_read    kB_wrtn
sda              28.71      1774.26         3.96       1792          4
sdb             137.62         0.00     16578.22          0      16744

Time: 08:10:38
avg-cpu:  %user   %nice %system %iowait  %steal   %idle
           2.97    0.00   43.56   53.47    0.00    0.00

Device:            tps    kB_read/s    kB_wrtn/s    kB_read    kB_wrtn
sda             152.48      9568.32         3.96       9664          4
sdb              95.05         0.00      3794.06          0       3832

Time: 08:10:39
avg-cpu:  %user   %nice %system %iowait  %steal   %idle
           2.97    0.00   54.46   42.57    0.00    0.00

Device:            tps    kB_read/s    kB_wrtn/s    kB_read    kB_wrtn
sda             198.02     12253.47         3.96      12376          4
sdb              95.05         0.00     11267.33          0      11380

Time: 08:10:40
avg-cpu:  %user   %nice %system %iowait  %steal   %idle
           3.03    0.00   43.43   53.54    0.00    0.00

Device:            tps    kB_read/s    kB_wrtn/s    kB_read    kB_wrtn
sda             160.61      9874.75         4.04       9776          4
sdb             102.02         0.00     10549.49          0      10444

Time: 08:10:41
avg-cpu:  %user   %nice %system %iowait  %steal   %idle
           2.00    0.00   35.00   63.00    0.00    0.00

Device:            tps    kB_read/s    kB_wrtn/s    kB_read    kB_wrtn
sda             128.00      7936.00         4.00       7936          4
sdb             112.00         0.00     13288.00          0      13288

Time: 08:10:42
avg-cpu:  %user   %nice %system %iowait  %steal   %idle
           4.95    0.00   35.64   59.41    0.00    0.00

Device:            tps    kB_read/s    kB_wrtn/s    kB_read    kB_wrtn
sda             133.66      7227.72         3.96       7300          4
sdb             116.83         0.00      9140.59          0       9232

Time: 08:10:43
avg-cpu:  %user   %nice %system %iowait  %steal   %idle
           1.98    0.00   68.32   29.70    0.00    0.00

Device:            tps    kB_read/s    kB_wrtn/s    kB_read    kB_wrtn
sda             220.79     13861.39         3.96      14000          4
sdb              89.11         0.00       213.86          0        216

Time: 08:10:44
avg-cpu:  %user   %nice %system %iowait  %steal   %idle
           2.02    0.00   59.60   38.38    0.00    0.00

Device:            tps    kB_read/s    kB_wrtn/s    kB_read    kB_wrtn
sda             226.26     13947.47         0.00      13808          0
sdb              70.71         0.00       985.86          0        976

Time: 08:10:45
avg-cpu:  %user   %nice %system %iowait  %steal   %idle
           2.00    0.00   60.00   38.00    0.00    0.00

Device:            tps    kB_read/s    kB_wrtn/s    kB_read    kB_wrtn
sda             240.00     15220.00         0.00      15220          0
sdb              26.00         0.00       692.00          0        692

Time: 08:10:46
avg-cpu:  %user   %nice %system %iowait  %steal   %idle
           1.98    0.00   60.40   37.62    0.00    0.00

Device:            tps    kB_read/s    kB_wrtn/s    kB_read    kB_wrtn
sda             246.53     15037.62         0.00      15188          0
sdb              13.86         0.00       403.96          0        408

Time: 08:10:47
avg-cpu:  %user   %nice %system %iowait  %steal   %idle
           0.99    0.00   64.36   34.65    0.00    0.00

Device:            tps    kB_read/s    kB_wrtn/s    kB_read    kB_wrtn
sda             248.51     15588.12         0.00      15744          0
sdb              13.86         0.00       297.03          0        300

Time: 08:10:49
avg-cpu:  %user   %nice %system %iowait  %steal   %idle
           2.97    0.00   43.56   53.47    0.00    0.00

Device:            tps    kB_read/s    kB_wrtn/s    kB_read    kB_wrtn
sda             158.42      9584.16         7.92       9680          8
sdb              79.21         0.00     28906.93          0      29196

Time: 08:10:50
avg-cpu:  %user   %nice %system %iowait  %steal   %idle
           3.00    0.00   33.00   64.00    0.00    0.00

Device:            tps    kB_read/s    kB_wrtn/s    kB_read    kB_wrtn
sda             128.00      8068.00         4.00       8068          4
sdb             118.00         0.00      9872.00          0       9872

Time: 08:10:51
avg-cpu:  %user   %nice %system %iowait  %steal   %idle
           2.00    0.00   58.00   40.00    0.00    0.00

Device:            tps    kB_read/s    kB_wrtn/s    kB_read    kB_wrtn
sda             209.00     12924.00         4.00      12924          4
sdb              93.00         0.00      6548.00          0       6548

Time: 08:10:52
avg-cpu:  %user   %nice %system %iowait  %steal   %idle
           3.96    0.00   52.48   43.56    0.00    0.00

Device:            tps    kB_read/s    kB_wrtn/s    kB_read    kB_wrtn
sda             179.21     11247.52         3.96      11360          4
sdb              93.07         0.00      7857.43          0       7936

Time: 08:10:53
avg-cpu:  %user   %nice %system %iowait  %steal   %idle
           3.00    0.00   34.00   63.00    0.00    0.00

Device:            tps    kB_read/s    kB_wrtn/s    kB_read    kB_wrtn
sda             140.00      8764.00         4.00       8764          4
sdb             114.00         0.00     12064.00          0      12064

Time: 08:10:54
avg-cpu:  %user   %nice %system %iowait  %steal   %idle
           2.97    0.00   42.57   54.46    0.00    0.00

Device:            tps    kB_read/s    kB_wrtn/s    kB_read    kB_wrtn
sda             159.41      9897.03         3.96       9996          4
sdb              99.01         0.00     10451.49          0      10556

Time: 08:10:55
avg-cpu:  %user   %nice %system %iowait  %steal   %idle
           3.96    0.00   58.42   37.62    0.00    0.00

Device:            tps    kB_read/s    kB_wrtn/s    kB_read    kB_wrtn
sda             211.88     12855.45         3.96      12984          4
sdb              91.09         0.00      8966.34          0       9056

Time: 08:10:56
avg-cpu:  %user   %nice %system %iowait  %steal   %idle
           2.04    0.00   54.08   43.88    0.00    0.00

Device:            tps    kB_read/s    kB_wrtn/s    kB_read    kB_wrtn
sda             187.76     11746.94         4.08      11512          4
sdb              94.90         0.00      9702.04          0       9508

Time: 08:10:57
avg-cpu:  %user   %nice %system %iowait  %steal   %idle
           0.98    0.00   41.18   57.84    0.00    0.00

Device:            tps    kB_read/s    kB_wrtn/s    kB_read    kB_wrtn
sda             193.14      7870.59       607.84       8028        620
sdb              68.63         0.00     13403.92          0      13672







------=_Part_14746_27675626.1138202048198
Content-Type: text/plain; name=lspci.txt; charset=us-ascii
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="lspci.txt"

0000:00:00.0 Host bridge: VIA Technologies, Inc. VT8623 [Apollo CLE266]
	Subsystem: VIA Technologies, Inc.: Unknown device aa01
	Flags: bus master, 66MHz, medium devsel, latency 8
	Memory at e0000000 (32-bit, prefetchable) [size=64M]
	Capabilities: [a0] AGP version 2.0
	Capabilities: [c0] Power Management version 2

0000:00:01.0 PCI bridge: VIA Technologies, Inc. VT8633 [Apollo Pro266 AGP] (prog-if 00 [Normal decode])
	Flags: bus master, 66MHz, medium devsel, latency 0
	Bus: primary=00, secondary=01, subordinate=01, sec-latency=0
	Memory behind bridge: e8000000-e9ffffff
	Prefetchable memory behind bridge: e4000000-e7ffffff
	Capabilities: [80] Power Management version 2

0000:00:0d.0 FireWire (IEEE 1394): VIA Technologies, Inc. IEEE 1394 Host Controller (rev 80) (prog-if 10 [OHCI])
	Subsystem: VIA Technologies, Inc. IEEE 1394 Host Controller
	Flags: bus master, medium devsel, latency 32, IRQ 10
	Memory at ea023000 (32-bit, non-prefetchable) [size=2K]
	I/O ports at d000 [size=128]
	Capabilities: [50] Power Management version 2

0000:00:10.0 USB Controller: VIA Technologies, Inc. VT82xxxxx UHCI USB 1.1 Controller (rev 80) (prog-if 00 [UHCI])
	Subsystem: VIA Technologies, Inc. VT82xxxxx UHCI USB 1.1 Controller
	Flags: bus master, medium devsel, latency 32, IRQ 11
	I/O ports at d400 [size=32]
	Capabilities: [80] Power Management version 2

0000:00:10.1 USB Controller: VIA Technologies, Inc. VT82xxxxx UHCI USB 1.1 Controller (rev 80) (prog-if 00 [UHCI])
	Subsystem: VIA Technologies, Inc. VT82xxxxx UHCI USB 1.1 Controller
	Flags: bus master, medium devsel, latency 32, IRQ 10
	I/O ports at d800 [size=32]
	Capabilities: [80] Power Management version 2

0000:00:10.2 USB Controller: VIA Technologies, Inc. VT82xxxxx UHCI USB 1.1 Controller (rev 80) (prog-if 00 [UHCI])
	Subsystem: VIA Technologies, Inc. VT82xxxxx UHCI USB 1.1 Controller
	Flags: bus master, medium devsel, latency 32, IRQ 12
	I/O ports at dc00 [size=32]
	Capabilities: [80] Power Management version 2

0000:00:10.3 USB Controller: VIA Technologies, Inc. USB 2.0 (rev 82) (prog-if 20 [EHCI])
	Subsystem: VIA Technologies, Inc. USB 2.0
	Flags: bus master, medium devsel, latency 32, IRQ 5
	Memory at ea024000 (32-bit, non-prefetchable) [size=256]
	Capabilities: [80] Power Management version 2

0000:00:11.0 ISA bridge: VIA Technologies, Inc. VT8235 ISA Bridge
	Subsystem: VIA Technologies, Inc.: Unknown device aa01
	Flags: bus master, stepping, medium devsel, latency 0
	Capabilities: [c0] Power Management version 2

0000:00:11.1 IDE interface: VIA Technologies, Inc. VT82C586A/B/VT82C686/A/B/VT823x/A/C PIPC Bus Master IDE (rev 06) (prog-if 8a [Master SecP PriP])
	Subsystem: VIA Technologies, Inc.: Unknown device aa01
	Flags: bus master, medium devsel, latency 32, IRQ 255
	I/O ports at e000 [size=16]
	Capabilities: [c0] Power Management version 2

0000:00:11.5 Multimedia audio controller: VIA Technologies, Inc. VT8233/A/8235/8237 AC97 Audio Controller (rev 50)
	Subsystem: VIA Technologies, Inc.: Unknown device aa01
	Flags: medium devsel, IRQ 12
	I/O ports at e400 [size=256]
	Capabilities: [c0] Power Management version 2

0000:00:12.0 Ethernet controller: VIA Technologies, Inc. VT6102 [Rhine-II] (rev 74)
	Subsystem: VIA Technologies, Inc. VT6102 [Rhine II] Embeded Ethernet Controller on VT8235
	Flags: bus master, medium devsel, latency 32, IRQ 11
	I/O ports at ec00 [size=256]
	Memory at ea022000 (32-bit, non-prefetchable) [size=256]
	Capabilities: [40] Power Management version 2

0000:00:14.0 Network controller: Texas Instruments ACX 111 54Mbps Wireless Interface
	Subsystem: Netgear: Unknown device 4c00
	Flags: bus master, medium devsel, latency 32, IRQ 10
	Memory at ea020000 (32-bit, non-prefetchable) [size=8K]
	Memory at ea000000 (32-bit, non-prefetchable) [size=128K]
	Capabilities: [40] Power Management version 2

0000:01:00.0 VGA compatible controller: VIA Technologies, Inc. VT8623 [Apollo CLE266] integrated CastleRock graphics (rev 03) (prog-if 00 [VGA])
	Subsystem: VIA Technologies, Inc. VT8623 [Apollo CLE266] integrated CastleRock graphics
	Flags: bus master, medium devsel, latency 32, IRQ 11
	Memory at e4000000 (32-bit, prefetchable) [size=64M]
	Memory at e8000000 (32-bit, non-prefetchable) [size=16M]
	Expansion ROM at e9000000 [disabled] [size=64K]
	Capabilities: [60] Power Management version 2
	Capabilities: [70] AGP version 2.0







------=_Part_14746_27675626.1138202048198--



