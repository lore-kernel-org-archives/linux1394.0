Message-ID: <45F742DC.7060600@s5r6.in-berlin.de>
Date: Wed, 14 Mar 2007 01:33:32 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 5/5] ieee1394: csr1212: log if devices have CRC errors
	in their ROM
References: <tkrat.657deb536f191e39@s5r6.in-berlin.de>
	<tkrat.c7f76f58d71362fa@s5r6.in-berlin.de>
In-Reply-To: <tkrat.c7f76f58d71362fa@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I wrote:
> I tested with 11 SBP-2 devices and one OS X PC and got these errors from
> two old CD-RWs only.

One of these CD-RWs probably has an LSI bridge and throws one CRC error.
 The other one probably has a Symbios bridge and throws six CRC errors.
 I can't easily open these CD-RWs to check the bridges.  However, they
are both what could be called "first generation" SBP-2 bridges.

I wonder if typical camcorders have proper CRCs nowadays.
-- 
Stefan Richter
-=====-=-=== --== -===-
http://arcgraph.de/sr/



