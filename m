From: murray evans <m.evans@rdg.ac.uk>
Subject: Re: multiple cameras on firewire
Message-ID: <ckm3m2$kjv$1@sea.gmane.org>
References: <ckjjlq$kk6$1@sea.gmane.org> <45592.64.6.108.100.1097684816.squirrel@www.dennedy.org> <cklgeb$qsd$1@sea.gmane.org> <cklhib$tlc$1@sea.gmane.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Oct 14 08:02:13 2004
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Okay, That's solved, many thanks dan. It was just a case of the wrong
version of libraw (gentoo gave the old one, I didn't notice you'd
moved away from sourceforge... etc...)

plugreport gives the following (with one camera connected, the second is
still touring the department somewhere... :)

Host Adapter 0
==============

Node 0
-------
oMPR #plugs=3, data rate=0, broadcast channel=63
oPCR[0] online=1, #bcast connections=1, #p2p connections=0
        channel=63, data rate=0, overhead id=15, payload=122
oPCR[1] online=0, #bcast connections=0, #p2p connections=0
        channel=0, data rate=0, overhead id=0, payload=0
oPCR[2] online=0, #bcast connections=0, #p2p connections=0
        channel=0, data rate=0, overhead id=0, payload=0
iMPR #plugs=3, data rate=0
iPCR[0] online=0, #bcast connections=0, #p2p connections=0
        channel=0
iPCR[1] online=0, #bcast connections=0, #p2p connections=0
        channel=0
iPCR[2] online=0, #bcast connections=0, #p2p connections=0
        channel=0
Node 1
-------
libplug1394 error: error reading oMPR
libplug1394 error: error reading iMPR






