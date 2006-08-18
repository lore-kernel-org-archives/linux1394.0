Message-ID: <44E5BB39.1010008@lewis.ch>
Date: Fri, 18 Aug 2006 15:06:01 +0200
From: "Michael W. Lewis" <michael@lewis.ch>
MIME-Version: 1.0
Subject: Re: firewire issues w/ 2.6...
References: <44DB271B.1020000@lewis.ch> <44DB6C97.5090602@s5r6.in-berlin.de>
	<44E487CE.5080301@lewis.ch> <44E4C2DB.6090505@s5r6.in-berlin.de>
In-Reply-To: <44E4C2DB.6090505@s5r6.in-berlin.de>
Reply-To: michael@lewis.ch
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, kylepablo@berkeley.edu

Please read between the lines.

Thanks for your help.

Rgrds, Mike
-----------------------------
Stefan Richter wrote:
> Michael W. Lewis wrote:
> [...]
>> I have two enclosures with Genesys Logic chips in them which worked fine
>> connected to an Acer Travelmate integrated Firewire controller.
>>
>> Now they are connected to a Genesys PCI card (using 2 of the 3 I/Fs) on a
>> different machine running SuSE Linux 10.1, kernel 2.1.16.21-0.13.
> 
> Do you remember what kernel was installed on the Travelmate?

=== The same one (but I never connected both disks at the same time). I still
=== have the Travelmate. Testing on each is possible (but time-consuming).

>> When I turn on the device, one after the other (machine booted up with
>> the devices unpowered), I get:
> [...]
> 
> Could you provide all messages? The excerpts that you posted are
> ambiguous. Is there anything else connected, e.g. a hub?

=== Those were ALL the messages which show up on screen "ALT+F10". An excerpt
=== (new sequence) from /var/log/messages follows at the end of this mail.
=== (The devices are daisy-chained this time, so that I can do the same on
=== the TravelMate - which I will attempt over the weekend.)

> 
> ----SNIP----SNIP----SNIP----
> 


Newest log file extract:

Aug 18 09:28:21 kernel: ieee1394: Error parsing configrom for node 0-00:1023
Aug 18 09:28:21 kernel: ieee1394: Node added: ID:BUS[0-01:1023]
GUID[0001a3380001004a]
Aug 18 09:28:21 kernel: scsi1 : SBP-2 IEEE-1394
Aug 18 09:28:22 kernel: ieee1394: sbp2: Logged into SBP-2 device
Aug 18 09:28:22 kernel: ieee1394: Node 0-01:1023: Max speed [S400] - Max
payload [2048]
Aug 18 09:28:22 kernel:   Vendor: SAMSUNG   Model: SP2014N           Rev: 0.01
Aug 18 09:28:22 kernel:   Type:   Direct-Access                      ANSI SCSI
revision: 00
Aug 18 09:28:22 kernel: SCSI device sdb: 390721968 512-byte hdwr sectors
(200050 MB)
Aug 18 09:28:22 kernel: sdb: Write Protect is off
Aug 18 09:28:22 kernel: sdb: Mode Sense: 00 06 00 00
Aug 18 09:28:22 kernel: sdb: got wrong page
Aug 18 09:28:22 kernel: sdb: assuming drive cache: write through
Aug 18 09:28:22 kernel: SCSI device sdb: 390721968 512-byte hdwr sectors
(200050 MB)
Aug 18 09:28:22 kernel: sdb: Write Protect is off
Aug 18 09:28:22 kernel: sdb: Mode Sense: 00 06 00 00
Aug 18 09:28:22 kernel: sdb: got wrong page
Aug 18 09:28:22 kernel: sdb: assuming drive cache: write through
Aug 18 09:28:22 kernel:  sdb: sdb1 sdb2 sdb3 < sdb5 sdb6 sdb7 sdb8 >
Aug 18 09:28:22 kernel: sd 1:0:0:0: Attached scsi disk sdb
Aug 18 09:28:22 kernel: sd 1:0:0:0: Attached scsi generic sg2 type 0

Aug 18 09:29:37 kernel: ieee1394: Error parsing configrom for node 0-00:1023
Aug 18 09:29:38 kernel: ieee1394: Error parsing configrom for node 0-01:1023
Aug 18 09:29:38 kernel: ieee1394: Error parsing configrom for node 0-02:1023
Aug 18 09:29:38 kernel: ieee1394: Node suspended: ID:BUS[0-02:1023]
GUID[0000000000000b59]
Aug 18 09:29:38 kernel: ieee1394: Node suspended: ID:BUS[0-01:1023]
GUID[0001a3380001004a]
Aug 18 09:29:39 kernel: ieee1394: Error parsing configrom for node 0-00:1023
Aug 18 09:29:39 kernel: ieee1394: Node resumed: ID:BUS[0-01:1023]
GUID[0001a3380001004a]
Aug 18 09:29:39 kernel: ieee1394: Node resumed: ID:BUS[0-02:1023]
GUID[0000000000000b59]
Aug 18 09:29:39 kernel: scsi2 : SBP-2 IEEE-1394
Aug 18 09:29:41 kernel: ieee1394: sbp2: Logged into SBP-2 device
Aug 18 09:29:41 kernel: ieee1394: Node 0-01:1023: Max speed [S400] - Max
payload [2048]
Aug 18 09:29:41 kernel:   Vendor: SAMSUNG   Model: SP2014N           Rev: 0.01
Aug 18 09:29:41 kernel:   Type:   Direct-Access                      ANSI SCSI
revision: 00
Aug 18 09:29:41 kernel: SCSI device sdb: 390721968 512-byte hdwr sectors
(200050 MB)
Aug 18 09:29:41 kernel: sdb: Write Protect is off
Aug 18 09:29:41 kernel: sdb: Mode Sense: 00 06 00 00
Aug 18 09:29:41 kernel: sdb: got wrong page
Aug 18 09:29:41 kernel: sdb: assuming drive cache: write through
Aug 18 09:29:41 kernel: SCSI device sdb: 390721968 512-byte hdwr sectors
(200050 MB)
Aug 18 09:29:41 kernel: sdb: Write Protect is off
Aug 18 09:29:41 kernel: sdb: Mode Sense: 00 06 00 00
Aug 18 09:29:41 kernel: sdb: got wrong page
Aug 18 09:29:41 kernel: sdb: assuming drive cache: write through
Aug 18 09:29:41 kernel:  sdb: sdb1 sdb2 sdb3 < sdb5 sdb6 sdb7 sdb8 >
Aug 18 09:29:41 kernel: sd 2:0:0:0: Attached scsi disk sdb
Aug 18 09:29:41 kernel: sd 2:0:0:0: Attached scsi generic sg2 type 0

Aug 18 09:31:33 kernel: ieee1394: Node added: ID:BUS[0-00:1023]
GUID[0001a338000100aa]
Aug 18 09:31:33 kernel: ieee1394: Reconnected to SBP-2 device
Aug 18 09:31:33 kernel: ieee1394: Node 0-01:1023: Max speed [S400] - Max
payload [2048]
Aug 18 09:31:33 kernel: scsi3 : SBP-2 IEEE-1394
Aug 18 09:31:34 kernel: ieee1394: sbp2: Logged into SBP-2 device
Aug 18 09:31:34 kernel: ieee1394: Node 0-00:1023: Max speed [S400] - Max
payload [2048]
Aug 18 09:31:34 kernel:   Vendor: Maxtor 6  Model: L200P0            Rev: 0.01
Aug 18 09:31:34 kernel:   Type:   Direct-Access                      ANSI SCSI
revision: 00
Aug 18 09:31:34 kernel: SCSI device sdc: 398297088 512-byte hdwr sectors
(203928 MB)
Aug 18 09:31:34 kernel: sdc: Write Protect is off
Aug 18 09:31:34 kernel: sdc: Mode Sense: 00 06 00 00
Aug 18 09:31:34 kernel: sdc: got wrong page
Aug 18 09:31:34 kernel: sdc: assuming drive cache: write through
Aug 18 09:31:34 kernel: SCSI device sdc: 398297088 512-byte hdwr sectors
(203928 MB)
Aug 18 09:31:34 kernel: sdc: Write Protect is off
Aug 18 09:31:34 kernel: sdc: Mode Sense: 00 06 00 00
Aug 18 09:31:34 kernel: sdc: got wrong page
Aug 18 09:31:34 kernel: sdc: assuming drive cache: write through
Aug 18 09:31:34 kernel:  sdc: sdc1 sdc2 sdc3 sdc4
Aug 18 09:31:34 kernel: sd 3:0:0:0: Attached scsi disk sdc
Aug 18 09:31:34 kernel: sd 3:0:0:0: Attached scsi generic sg3 type 0

Aug 18 09:58:26 kernel: ieee1394: Error parsing configrom for node 0-00:1023
Aug 18 09:58:26 kernel: ieee1394: sbp2: Error reconnecting to SBP-2 device -
reconnect failed
Aug 18 09:58:26 kernel: ieee1394: sbp2: Logged out of SBP-2 device
Aug 18 09:58:26 kernel: ieee1394: sbp2: Logged into SBP-2 device
Aug 18 09:58:26 kernel: ieee1394: Node 0-01:1023: Max speed [S400] - Max
payload [2048]
Aug 18 09:58:26 kernel: ieee1394: Node suspended: ID:BUS[0-00:1023]
GUID[0001a338000100aa]

Aug 18 10:46:42 kernel: ieee1394: Error parsing configrom for node 0-00:1023
Aug 18 10:46:43 kernel: ieee1394: Error parsing configrom for node 0-01:1023
Aug 18 10:46:43 kernel: ieee1394: Node suspended: ID:BUS[0-01:1023]
GUID[0001a3380001004a]

Aug 18 11:21:52 kernel: ieee1394: Node resumed: ID:BUS[0-00:1023]
GUID[0001a338000100aa]
Aug 18 11:21:53 kernel: ieee1394: Error parsing configrom for node 0-01:1023
Aug 18 11:21:53 kernel: scsi5 : SBP-2 IEEE-1394
Aug 18 11:21:54 kernel: ieee1394: sbp2: Logged into SBP-2 device
Aug 18 11:21:54 kernel: ieee1394: Node 0-00:1023: Max speed [S400] - Max
payload [2048]
Aug 18 11:21:54 kernel:   Vendor: Maxtor 6  Model: L200P0            Rev: 0.01
Aug 18 11:21:54 kernel:   Type:   Direct-Access                      ANSI SCSI
revision: 00
Aug 18 11:21:54 kernel: SCSI device sdb: 398297088 512-byte hdwr sectors
(203928 MB)
Aug 18 11:21:54 kernel: sdb: Write Protect is off
Aug 18 11:21:54 kernel: sdb: Mode Sense: 00 06 00 00
Aug 18 11:21:54 kernel: sdb: got wrong page
Aug 18 11:21:54 kernel: sdb: assuming drive cache: write through
Aug 18 11:21:54 kernel: SCSI device sdb: 398297088 512-byte hdwr sectors
(203928 MB)
Aug 18 11:21:54 kernel: sdb: Write Protect is off
Aug 18 11:21:54 kernel: sdb: Mode Sense: 00 06 00 00
Aug 18 11:21:54 kernel: sdb: got wrong page
Aug 18 11:21:54 kernel: sdb: assuming drive cache: write through
Aug 18 11:21:54 kernel:  sdb: sdb1 sdb2 sdb3 sdb4
Aug 18 11:21:54 kernel: sd 5:0:0:0: Attached scsi disk sdb
Aug 18 11:21:54 kernel: sd 5:0:0:0: Attached scsi generic sg2 type 0

Aug 18 11:24:07 kernel: ieee1394: Node resumed: ID:BUS[0-01:1023]
GUID[0001a3380001004a]
Aug 18 11:24:08 kernel: ieee1394: Reconnected to SBP-2 device
Aug 18 11:24:08 kernel: ieee1394: Node 0-00:1023: Max speed [S400] - Max
payload [2048]
Aug 18 11:24:08 kernel: scsi6 : SBP-2 IEEE-1394
Aug 18 11:24:09 kernel: ieee1394: sbp2: Logged into SBP-2 device
Aug 18 11:24:09 kernel: ieee1394: Node 0-01:1023: Max speed [S400] - Max
payload [2048]
Aug 18 11:24:09 kernel:   Vendor: SAMSUNG   Model: SP2014N           Rev: 0.01
Aug 18 11:24:09 kernel:   Type:   Direct-Access                      ANSI SCSI
revision: 00
Aug 18 11:24:09 kernel: SCSI device sdc: 390721968 512-byte hdwr sectors
(200050 MB)
Aug 18 11:24:09 kernel: sdc: Write Protect is off
Aug 18 11:24:09 kernel: sdc: Mode Sense: 00 06 00 00
Aug 18 11:24:09 kernel: sdc: got wrong page
Aug 18 11:24:09 kernel: sdc: assuming drive cache: write through
Aug 18 11:24:09 kernel: SCSI device sdc: 390721968 512-byte hdwr sectors
(200050 MB)
Aug 18 11:24:09 kernel: sdc: Write Protect is off
Aug 18 11:24:09 kernel: sdc: Mode Sense: 00 06 00 00
Aug 18 11:24:09 kernel: sdc: got wrong page
Aug 18 11:24:09 kernel: sdc: assuming drive cache: write through
Aug 18 11:24:09 kernel:  sdc: sdc1 sdc2 sdc3 < sdc5 sdc6 sdc7 sdc8 >
Aug 18 11:24:09 kernel: sd 6:0:0:0: Attached scsi disk sdc
Aug 18 11:24:09 kernel: sd 6:0:0:0: Attached scsi generic sg3 type 0

Aug 18 11:32:49 kernel: ieee1394: Error parsing configrom for node 0-01:1023
Aug 18 11:32:49 kernel: ieee1394: Node suspended: ID:BUS[0-01:1023]
GUID[0001a3380001004a]
Aug 18 11:32:49 kernel: ieee1394: sbp2: Error reconnecting to SBP-2 device -
reconnect failed
Aug 18 11:32:49 kernel: ieee1394: sbp2: Logged out of SBP-2 device
Aug 18 11:32:49 kernel: ieee1394: sbp2: Logged into SBP-2 device
Aug 18 11:32:49 kernel: ieee1394: Node 0-00:1023: Max speed [S400] - Max
payload [2048]

Aug 18 11:35:28 kernel: ieee1394: Error parsing configrom for node 0-00:1023
Aug 18 11:35:29 kernel: ieee1394: Error parsing configrom for node 0-01:1023
Aug 18 11:35:29 kernel: ieee1394: Node suspended: ID:BUS[0-00:1023]
GUID[0001a338000100aa]











