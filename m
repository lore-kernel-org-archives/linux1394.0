Message-ID: <5533380F.8010502@sakamocchi.jp>
Date: Sun, 19 Apr 2015 14:07:27 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
MIME-Version: 1.0
Subject: better ways to get strings from descriptor/bus-dependent-info leaf
	in config-rom?
Content-Type: text/plain; charset="iso-2022-jp"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

Recently I'm working for the other ALSA drivers. Then I'd like to get
strings from below config-rom:

$ ./jujuutils-0.2/src/crpp < /sys/bus/firewire/devices/fw1/config_rom
               ROM header and bus information block

-----------------------------------------------------------------
400  040f8ab0  bus_info_length 4, crc_length 15, crc 35504 (should be 22502)
404  31333934  bus_name "1394"
408  20ff7002  irmc 0, cmc 0, isc 1, bmc 0, cyc_clk_acc 255, max_rec 7 (256)
40c  00022eff  company_id 00022e     |
410  10067860  device_id ff10067860  | EUI-64 00022eff10067860

               root directory

-----------------------------------------------------------------
414  0004bccc  directory_length 4, crc 48332
418  0300022e  vendor
41c  0c0083c0  node capabilities per IEEE 1394
420  8d000006  --> eui-64 leaf at 438
424  d1000001  --> unit directory at 428

               unit directory at 428

-----------------------------------------------------------------
428  0003a927  directory_length 3, crc 43303
42c  1200022e  specifier id
430  13800003  version
434  d4000004  --> dependent info directory at 444

               eui-64 leaf at 438

-----------------------------------------------------------------
438  0002cbb6  leaf_length 2, crc 52150
43c  00022eff  company_id 00022e     |
440  10067860  device_id ff10067860  | EUI-64 00022eff10067860

               dependent info directory at 444

-----------------------------------------------------------------
444  0002ae47  directory_length 2, crc 44615
448  81000002  --> descriptor leaf at 450
44c  82000006  --> bus dependent info leaf at 464

               descriptor leaf at 450

-----------------------------------------------------------------
450  0004a79e  leaf_length 4, crc 42910
454  00000000  textual descriptor
458  00000000  minimal ASCII
45c  54415343  "TASC"
460  414d0000  "AM"

               bus dependent info leaf at 464

-----------------------------------------------------------------
464  00047b26  leaf_length 4, crc 31526
468  00000000
46c  00000000
470  46572d31
474  30383200

What I want to get is strings from leaf at 450/464, which includes
vendor/model name. But fw_csr_string() doesn't achieve it, like.

fw_csr_string(fw_dev->config_rom + 17, CSR_DESCRIPTOR, vendor,
sizeof(vendor));
(returns -ENOENT)

Are there any helper functions or better ways?


Regards

Takashi Sakamoto



