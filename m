Message-ID: <20040424230638.65552.qmail@web40912.mail.yahoo.com>
From: =?iso-8859-1?q?Anders=20Andersson?= <molntapp@yahoo.se>
Subject: Which functions to use for iso transfers?
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Apr 24 16:07:02 2004
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I'm trying to read a isochronous data stream from a
400 Mbit/s device. It fails in a way that makes me
confused about which functions from libraw1394 to use.

The device do produce isochronous data. The data can
be read with another linux tool, and I can
successfully retrieve the device's GUID. Hence no
"simple error, e.g. comms, cables etc.). The fault
must be in my code. I'm using B, (see below) and the
program fails on raw1394_iso_recv_init() with
"Inappropriate ioctl for device" as does
raw1394_iso_recv_start() if I ignore the former error
and continue.

Which are the "correct" functions to use for reading
isochronous data in libraw1394? I'm using Linux 2.4.20
and libraw1394 0.10.0.

Should I use (A)

        raw1394_set_iso_handler()
        raw1394_start_iso_rcv()
        raw1394_loop_iterate()

or (B)

        raw1394_iso_recv_init()
        raw1394_iso_recv_start()
        raw1394_loop_iterate()
?

B seems to be part of the "new ISO API" mentioned in
the libraw1394 sources. Is that the same as "rawiso"
which only works with Linux 2.6.x? Or does B's
presence in libraw134-0.10.0.tar imply successful
backport and that it indeed works with Linux 2.4.x (x
may be large)? The docs are ...unclear... on this
subject.  :-)

TIA and Best Regards, 
Anders Andersson
molntapp at yahoo se


Höstrusk och grå moln - köp en resa till solen på Yahoo! Resor på adressen http://se.docs.yahoo.com/travel/index.html



