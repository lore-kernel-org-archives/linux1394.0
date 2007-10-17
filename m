Message-ID: <47165431.3070202@s5r6.in-berlin.de>
Date: Wed, 17 Oct 2007 20:28:01 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Agere Card and Repeaters (point grey)
References: <3837A13D3DF08A4DB16A6B40F5607679895F60@spacemail.space.nrl.navy.mil>
	<47164E63.2030301@s5r6.in-berlin.de>
	<47164F48.2090101@s5r6.in-berlin.de>
	<47165065.7010103@s5r6.in-berlin.de>
In-Reply-To: <47165065.7010103@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Billy Wagner (Contractor)" <billy.wagner@nrl.navy.mil>
Cc: linux1394-devel@lists.sourceforge.net

[http://marc.info/?l=linux1394-devel&m=117760544114990]
> sorry, I missed that the problem did not occur with VIA VT6306
> r46, TI TSB12LV26, or a NEC chip according to the previous report you
> linked to.  (Also important:  2.4.21 worked also with the Agere chip,
> 2.6.18 did not.)

FWIW, gscanbus and testlibraw run perfectly on a Mac mini with its
onboard "Agere Systems FW323 (rev 61)" and the buggy repeater and the
pseudo-repeater in the CD-RW which I mentioned.  This is with Linux
2.6.23 x86_64 (was a Core Duo mini, got a Core 2 Duo after the fact),
libraw1394 1.2.1.  I don't remember which was the first kernel that I
tested with gscanbus or testlibraw on that machine.  I got the mini less
than a year ago.
-- 
Stefan Richter
-=====-=-=== =-=- =---=
http://arcgraph.de/sr/



