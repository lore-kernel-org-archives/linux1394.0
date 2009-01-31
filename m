Message-ID: <49843C9C.4080708@s5r6.in-berlin.de>
Date: Sat, 31 Jan 2009 12:57:16 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: strange S400A performance results with LaCie Little Disk
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Very very strange... Today the postman left a 1394a LaCie Little Disk
500 GB here and I am beginning to test it, so far on a 1394a VT6307
controller.

With ohci1394 + ieee1394 + sbp2:
# dd if=/dev/sdd of=/dev/null
^C
...
2800599040 bytes (2.8 GB) copied, 69.358 s, 40.4 MB/s

Similar results are shown by hdarm -tT.  Yet gscanbus confirms that the
gap count of controller and disk are 63, i.e. the disk doesn't have a
gap-count optimizing bus manager on board.  Therefore I would have
expected circa 25 MB/s.

A while ago I calculated unified transaction performance with 27 MB/s at
gap count 63 and 44 MB/s at gap count 5.  (That's pure 1394a PHY layer
throughput without overhead of the link layer, firmware, OS, disk
mechanism.)  http://marc.info/?l=linux1394-devel&m=109128028930225

With firewire-ohci + firewire-core + firewire-sbp2 (and thus gap count 5
due to a single cable hop) I get 38.5...39 MB/s out of the dd read test.
Same with ohci1394 + ieee1394 + sbp2 after setting the gap count to 5,
by sending a PHY config packet with firecontrol.  When I then set the
gap count to 63 again by sending a PHY packet, dd is at the expected ~25
MB/s.  When I then force a bus reset with firecontrol, dd is back at ~40
MB/s.  gscanbus shows gap count 63 in the self ID info.

Looks like this disk's PHY doesn't conform to 1394a.
-- 
Stefan Richter
-=====-==--= ---= =====
http://arcgraph.de/sr/



