Message-Id: <200412291722.iBTHM6Aq025194@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: A solution for bus resets
In-Reply-To: <20041228.232859.74757777.ppercot@free.fr>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Dec 29 09:23:01 2004
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: ppercot@free.fr

On 28 Dec, Patrick Percot wrote:
> OK :
...
> Dec 28 22:38:34 muaddib kernel: ieee1394: 0-00:1023 info_length = 4, crc_length = 4
> Dec 28 22:38:34 muaddib kernel: ieee1394: Node added: ID:BUS[0-00:1023]  GUID[0001a31200100029]
> Dec 28 22:38:34 muaddib kernel: ieee1394: 0-01:1023 info_length = 4, crc_length = 4
> Dec 28 22:38:34 muaddib kernel: ieee1394: Host added: ID:BUS[0-01:1023]  GUID[0800460300f5c496]
> Dec 28 22:38:34 muaddib kernel: ieee1394: nodemgr: specifier 609E, flags 4
> Dec 28 22:38:34 muaddib kernel: ieee1394: nodemgr: version 10483, flags C
> Dec 28 22:38:34 muaddib kernel: scsi0 : SCSI emulation for IEEE-1394 SBP-2 Devices

crc_length = 4 is OK for the host (if no ROM entry for eth1394
was aded) but not for an SBP-2 unit. Maybe my logging entry was
not entirely correct. (But your logs are helpful anyway.)

>> Does it just need a bit more time? This could be easily found
>> out with gscanbus. When you start it, gscanbus fetches the ROM
>> without help of the nodemgr.
...
> gscanbus finds correctly the nodes. 

Including the specifier and version for SBP-2? Thanks,
-- 
Stefan Richter
-=====-=-=-- ==-- ===-=
http://arcgraph.de/sr/




