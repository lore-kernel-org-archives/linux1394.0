Message-ID: <46C06C63.7050407@s5r6.in-berlin.de>
Date: Mon, 13 Aug 2007 16:36:19 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: fw-sbp2: use an own workqueue (fix
	system	responsiveness)
References: <tkrat.128b6cd04d78e9ad@s5r6.in-berlin.de>	
	<tkrat.b88a935a93c51396@s5r6.in-berlin.de>	
	<tkrat.ac7ba17e2d67f7b0@s5r6.in-berlin.de>	
	<tkrat.8dd1725da3e1a3b8@s5r6.in-berlin.de>
	<1187014892.15809.1.camel@hinata.boston.redhat.com>
In-Reply-To: <1187014892.15809.1.camel@hinata.boston.redhat.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?UTF-8?B?S3Jpc3RpYW4gSMO4Z3NiZXJn?= <krh@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Kristian Høgsberg wrote:
> Much simpler than I thought it would be (not really
> sure what I was thinking).  I like it.

Thanks.  One thing that remains to be tested is whether this scales well
for many targets on the same bus.  I didn't take the time for such a
test yet but could do so eventually.  On multiprocessor PCs, the shared
workqueue has more than one thread, hasn't it?
-- 
Stefan Richter
-=====-=-=== =--- -==-=
http://arcgraph.de/sr/



