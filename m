Message-ID: <496F4A0B.7040806@s5r6.in-berlin.de>
Date: Thu, 15 Jan 2009 15:36:59 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH libraw1394 2/3] Use new iso resource allocation ioctls
References: <tkrat.0ce263ceb0321f31@s5r6.in-berlin.de>	
	<tkrat.f2f051047cc81ce7@s5r6.in-berlin.de>
	<1231723219.3538.81.camel@localhost.localdomain>
	<496B1BC1.2020904@s5r6.in-berlin.de>
In-Reply-To: <496B1BC1.2020904@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net, dcm@acm.org

I wrote:
> BTW, Dan, I'm going to try whether it'd be nicer to move all
> compile-time switches out of fw.c and fw-iso.c into fw.h.

No, it isn't, due to the struct type definitions.
-- 
Stefan Richter
-=====-==--= ---= -====
http://arcgraph.de/sr/



