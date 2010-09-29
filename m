Message-ID: <4CA33E04.5080700@s5r6.in-berlin.de>
Date: Wed, 29 Sep 2010 15:24:20 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: new quirks for [1106:3044]
References: <Pine.SOL.4.33.1009282300320.6391-100000@venice.tip.CSIRO.AU>
	<4CA250EC.7090403@s5r6.in-berlin.de>
	<20100928233512.GB1097@mayhem.atnf.CSIRO.AU>
	<4CA3380A.2080403@s5r6.in-berlin.de>
	<4CA33C02.90604@s5r6.in-berlin.de>
In-Reply-To: <4CA33C02.90604@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Vincent McIntyre <vincent.mcintyre@csiro.au>
Cc: "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>

One more thought:  If you switch back to ohci1394 + ieee1394 + raw1394 and add
access permissions to /dev/raw1394 e.g. as described in
https://ieee1394.wiki.kernel.org/index.php/FAQ#How_to_get_access_to_raw1394_as_unprivileged_user.3F
- are you then able to use the camcorder with dvgrab or kino or gscanbus or
whatever?
-- 
Stefan Richter
-=====-==-=- =--= ===-=
http://arcgraph.de/sr/



