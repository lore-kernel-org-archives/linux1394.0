Message-ID: <46BD6D2C.8000509@s5r6.in-berlin.de>
Date: Sat, 11 Aug 2007 10:02:52 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: fw-sbp2 login troubles
References: <46ACE527.1060408@s5r6.in-berlin.de> <20070729202532.GA8001@EIS>
	<46AD06A0.9050906@s5r6.in-berlin.de>
	<20070729215158.GA9479@EIS> <20070805101536.GA7893@EIS>
In-Reply-To: <20070805101536.GA7893@EIS>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andreas Klauer <Andreas.Klauer@metamorpher.de>
Cc: linux1394-devel@lists.sourceforge.net

Andreas Klauer wrote on 2007-08-05:
> Bit late, but... pretty much the same happens in unpatched 2.6.22.1:
> 
> Turning the device on (ALI controller), system becomes unresponsive:
> [  152.371903] scsi3 : SBP-2 IEEE-1394
> [  152.371959] scsi4 : SBP-2 IEEE-1394
> [  152.371981] firewire_core: created new fw device fw2 (4 config rom retries)
> [  154.368825] firewire_sbp2: orb reply timed out, rcode=0x11
> [  156.366138] firewire_sbp2: orb reply timed out, rcode=0x11
> [  156.366145] firewire_core: phy config: card 0, new root=ffc0, gap_count=5
> [  156.369161] firewire_sbp2: management write failed, rcode 0x13
> [  158.563182] firewire_sbp2: orb reply timed out, rcode=0x11
> [  160.560540] firewire_sbp2: orb reply timed out, rcode=0x11
> [  162.557809] firewire_sbp2: orb reply timed out, rcode=0x11
> [  164.555121] firewire_sbp2: orb reply timed out, rcode=0x11
> [  166.552435] firewire_sbp2: orb reply timed out, rcode=0x11
> [  168.549748] firewire_sbp2: orb reply timed out, rcode=0x11
> [  170.547062] firewire_sbp2: orb reply timed out, rcode=0x11
> [  172.544374] firewire_sbp2: orb reply timed out, rcode=0x11
> [  174.541688] firewire_sbp2: orb reply timed out, rcode=0x11
> [  176.539001] firewire_sbp2: orb reply timed out, rcode=0x11
> [  178.536315] firewire_sbp2: orb reply timed out, rcode=0x11
> [  178.536319] firewire_sbp2: failed to login to fw2.1
> [  180.533627] firewire_sbp2: orb reply timed out, rcode=0x11
> [  180.533631] firewire_sbp2: failed to login to fw2.0
[...]
> Apparently it was the old controller I tested with before.
> I don't seem to have much luck with the controllers I buy... ;-)

Well, you can see it this way:  The ALi controller is more successful to
expose some bug in the new drivers.

The system becoming unresponsive is a side effect of a serious flaw in
fw-sbp2:  It uses a central kernel thread (the events thread) to execute
work packages, and these work packages sleep for a long time as soon as
there is the slightest trouble.  Notably wait_for_completion_timeout in
sbp2_send_management_orb in sbp2_login as well as scsi_add_device in
sbp2_login may sleep for far too long.

The fact that fw-sbp2 blocks the events thread also means that it blocks
fw-core, because that one uses the same gloabl workqueue mechanism after
each bus reset.  This could perhaps cause additional trouble if bus
resets happen before the SBP-2 login, SCSI inquiry, and SCSI command set
drivers probe was complete.

An easy way to address the unresponsiveness would be to let fw-sbp2 fire
up a private workqueue thread, but then there will remain the problem
that fw-sbp2 blocks itself when it has to deal with multiple devices on
the bus.  (But the old sbp2 driver isn't multithreaded either.  We only
make sure in ieee1394's nodemgr that all reconnects are performed before
any logins.)  Anyway, expect a patch which switches fw-sbp2 to a private
workqueue to be posted on this list soon.
-- 
Stefan Richter
-=====-=-=== =--- -=-==
http://arcgraph.de/sr/



