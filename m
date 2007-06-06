Message-ID: <466723C7.3090305@s5r6.in-berlin.de>
Date: Wed, 06 Jun 2007 23:14:47 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: fw-ohci breaks suspend-to-RAM
References: <200705181207.45868.marcus@better.se>	
	<tkrat.5b4ba1068f8b64ee@s5r6.in-berlin.de>	
	<tkrat.07833adfb2306655@s5r6.in-berlin.de>	
	<200705311441.14021.marcus@better.se>	
	<465EDA0E.8060400@s5r6.in-berlin.de>
	<59ad55d30706061314s45c86e7eja587244a6ed37812@mail.gmail.com>
In-Reply-To: <59ad55d30706061314s45c86e7eja587244a6ed37812@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: linux-pm@lists.linux-foundation.org, linux1394-devel@lists.sourceforge.net, Andrew Morton <akpm@linux-foundation.org>, Marcus Better <marcus@better.se>

Kristian Høgsberg wrote:
> I've posted an updated version of the patch here
                 ^ ^ ^ ^ ^ ^ ^ ^ ^ ^ ^
You mean "addition to the previous" patch. :-)

> that fixes a byteswapping problem, and should make the stack
> actually work after resuming:
> 
> http://marc.info/?l=linux1394-devel&m=118108604226326&w=2

That is, protocols which do not involve showing the local ROM to remote
nodes are unaffected?  In that case I would prefer to defer this new
patch until the next merge window if you don't mind.  Nevertheless, if
Marcus could take the time to check whether his machine keeps happily
resuming with the new patch applied, that would be good.  I will test it
with APM suspend and SBP-2 circa tomorrow.
-- 
Stefan Richter
-=====-=-=== -==- --==-
http://arcgraph.de/sr/



