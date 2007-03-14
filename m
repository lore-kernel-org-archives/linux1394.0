Message-ID: <45F7E063.7060901@s5r6.in-berlin.de>
Date: Wed, 14 Mar 2007 12:45:39 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: oops in __nodemgr_remove_host_dev
References: <200703140642.28390.ismail@pardus.org.tr>
	<45F7D922.6010501@s5r6.in-berlin.de>
In-Reply-To: <45F7D922.6010501@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-15
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Greg KH <greg@kroah.com>
Cc: linux1394-devel@lists.sourceforge.net, =?ISO-8859-15?Q?Ismail_D=F6nmez?= <ismail@pardus.org.tr>, linux-kernel@vger.kernel.org

I wrote:
> As a side note, the IEEE 1394 subsystem features quite a fat usage of
> the driver core. [...] Maybe we should redesign nodemgr to work without
> host devices and node entry devices.

Greg, you once indicated you had class device conversion patches for
1394 in the pipeline, but they couldn't go out to -mm or wherever
because of them depending on unfinished driver core changes.  If you
found that the 1394 subsystem needed some special treatment, there might
be a chance to eliminate this by pulling some historically grown but now
obsolete infrastructure out.  (Of course not for 2.6.21-rc anymore, but
perhaps post 2.6.21 if we take it on quickly.)
-- 
Stefan Richter
-=====-=-=== --== -===-
http://arcgraph.de/sr/



