Message-ID: <4560E71C.20003@s5r6.in-berlin.de>
Date: Mon, 20 Nov 2006 00:22:04 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: old-style isochronous interfaces of raw1394 and ohci1394
References: <4551ECE4.2050003@s5r6.in-berlin.de>	<1163048592.7847.16.camel@pisces.mit.edu>
	<1163746230.3624.79.camel@localhost>
In-Reply-To: <1163746230.3624.79.camel@localhost>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Damien Douxchamps <damien@douxchamps.net>
Cc: linux 1394 development list <linux1394-devel@lists.sourceforge.net>, libdc1394 development list <libdc1394-devel@lists.sourceforge.net>

Damien Douxchamps wrote:
> On Thu, 2006-11-09 at 00:03 -0500, David Moore wrote:
>> Yes, libdc1394 currently uses the deprecated ISO functions of raw1394.
>> It also uses video1394 which is the preferred capture method.  libdc1394
>> will be released as a new version soon (2.0.0) and this would be an
>> excellent time for it to stop using the deprecated ISO API.
...
> What do you mean by "stop using"? Do you mean "drop non-dma capture in
> libdc" or "update libdc to the new API"? I would prefer to keep the old
> raw capture if possible but this is not essential. Upgrading the libdc
> code to the new API is OK for me, as long as I don't have to code it ;)

If you don't mind I'll add the deprecation log messages to the raw1394
driver. Perhaps this generates feedback about the actual usage of the
old method. Also consider the date I suggested as tentative. IIRC we
already had November 2005 as date of feature removal but deferred it for
another year. This doesn't mean that I expect it to be deferred now
again and again for half a year, 1/4 year, 1/8, 1/16... :-) Anyway,
maybe somebody implements a rawiso interface for libdc1394 until then...
-- 
Stefan Richter
-=====-=-==- =-== =-=--
http://arcgraph.de/sr/



