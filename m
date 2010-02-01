Message-ID: <4B675B4F.9080101@s5r6.in-berlin.de>
Date: Mon, 01 Feb 2010 23:53:03 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [Bug 15203] New: Disconnects on heavy load
References: <bug-15203-4803@http.bugzilla.kernel.org/>
	<4B6757F5.9020703@s5r6.in-berlin.de>
In-Reply-To: <4B6757F5.9020703@s5r6.in-berlin.de>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: bugzilla-daemon@bugzilla.kernel.org

>> http://bugzilla.kernel.org/show_bug.cgi?id=3D15203
>>  --> (http://bugzilla.kernel.org/attachment.cgi?id=3D24843)

According to the attachment, the device is a Maxtor OneTouch 500 GB,
perhaps based on an LSI bridge.  About 15 minutes after the disk was
probed and filesystem was mounted and no further SCSI or 1394 log entry
occurred, the node vanishes:

> [ 2261.346212] EXT4-fs (dm-0): mounted filesystem with ordered data mode
> [ 3211.921958] ieee1394: Error parsing configrom for node 0-00:1023
> [ 3211.922080] ieee1394: Node paused: ID:BUS[0-00:1023]  GUID[0010b902114=
7235d]
> [ 3214.937877] ieee1394: Node removed: ID:BUS[0-00:1023]  GUID[0010b90211=
47235d]
> [ 3214.938098] sd 6:0:0:0: [sda] Unhandled error code
> [ 3214.938107] sd 6:0:0:0: [sda] Result: hostbyte=3D0x01 driverbyte=3D0x00
> [ 3214.938115] sd 6:0:0:0: [sda] CDB: cdb[0]=3D0x2a: 2a 00 11 58 a1 c4 00=
 02 00 00
> [ 3214.938133] end_request: I/O error, dev sda, sector 291021252
> [ 3214.938144] Buffer I/O error on device sda, logical block 72755313
[...]
> [ 3216.119736] EXT3-fs error (device sda): ext3_find_entry: reading direc=
tory #9091097 offset 0
> [ 3216.125503] EXT3-fs error (device sda): ext3_find_entry: reading direc=
tory #9091097 offset 0
> [ 3220.388195] __journal_remove_journal_head: freeing b_committed_data
> [ 3220.449074] sd 6:0:0:0: [sda] Stopping disk
> [ 3220.449193] sd 6:0:0:0: [sda] START_STOP FAILED
> [ 3220.449201] sd 6:0:0:0: [sda] Result: hostbyte=3D0x01 driverbyte=3D0x00
> [ 3220.714957] ieee1394: Node added: ID:BUS[0-00:1023]  GUID[0010b9021147=
235d]
> [ 3220.722737] scsi7 : SBP-2 IEEE-1394
> [ 3221.725340] ieee1394: sbp2: Logged into SBP-2 device
> [ 3221.725408] ieee1394: sbp2: Node 0-00:1023: Max speed [S400] - Max pay=
load [2048]
> [ 3221.728653] scsi 7:0:0:0: Direct-Access     Maxtor   OneTouch         =
0121 PQ: 0 ANSI: 4

>>>From the point of view of the drivers, the device has disabled itself at
 3211.921958.  About nine seconds later, at 3220.714957, the device had
enabled itself again, reset the bus, and was consequently discovered
again by the drivers.

This can only mean that either the hardware is unstable (this may be
just one of the component or the entire combination of disk enclosure
and bridge board, FireWire cable, and FireWire controller in the PC) or
that the firmware is buggy.

J=F6rg, please reconfigure the kernel to use the newer firewire-ohci +
firewire-core + firewire-sbp2 drivers instead of ohci1394 + ieee1394 +
sbp2.  Perhaps the newer drivers handle this better, but I doubt it.  If
 the newer drivers bring no substantial improvement, please attach a
kernel log with their failure messages then.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D-=3D- --=3D- ----=3D
http://arcgraph.de/sr/



