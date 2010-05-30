Message-ID: <4C0284E7.3050803@s5r6.in-berlin.de>
Date: Sun, 30 May 2010 17:31:51 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Kino and dvgrab not working with camcorder, firewire appears
	to be 	broken
References: <AANLkTimIFRbKWYjFd56acxT2A6nnH6l3-7Q_UyORnonW@mail.gmail.com>
	<4C017477.8000008@s5r6.in-berlin.de>
In-Reply-To: <4C017477.8000008@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> I'll respond on linux1394-user.

The thread on linux1394-user
(http://thread.gmane.org/gmane.linux.kernel.firewire.user/3913) revealed:

  - The camcorder, a Sony model from circa 2002, has got a link and PHY
    that appear to be 1394-1995 implementations but do not implement
    1394a-2000 compliant.  It is cycle master capable and an IRM
    contender, but not a bus manager contender.

  - The camcorder, wehn plugged in, becomes root node and IRM.
    firewire-core lets it stay IRM but becomes BM.

  - As BM, firewire-core sets gap count to 5 and resets the bus.

  - The Sony sets the gap count to 44 (WTH?) and resets the bus.

Last two steps repeat until the camcorder is being plugged out.  I.e.
DCR-TRV25's firmware has a bug:  It performs BM duties that may be
implemented in IRM but must not be performed by the BM if an IRM is present.

Potential alternative ways to fix this:

 a) Implement some long-term memory in core-card.c for bus reset loop
    prevention.

 b) Don't attempt to become BM if the local node is not IRM.

 c) Never let a Sony node become IRM.

 d) Never let a node become IRM that is not 1394a-2000 compliant.

The last option is of course the most sensible one.  It is in fact also
required by the spec, cf. clause 8.4.2.3 of 1394a-2000 or 1394-2008.
Clemens Ladisch already noted this requirement at
https://ieee1394.wiki.kernel.org/index.php/To_Do and I promptly
dismissed it as irrelevant. :-)  I stand corrected.

Proposed patch to follow later.
-- 
Stefan Richter
-=====-==-=- -=-= ====-
http://arcgraph.de/sr/



