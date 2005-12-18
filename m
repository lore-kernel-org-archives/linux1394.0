Message-ID: <43A537EC.3040302@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [rfc PATCH] sbp2: prevent unloading of 1394 low-level driver
References: <tkrat.a99f9acccc81b8ad@s5r6.in-berlin.de>
In-Reply-To: <tkrat.a99f9acccc81b8ad@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Dec 18 02:21:05 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I wrote on 2005-12-11:
> When a new SBP-2 unit is added, sbp2 now takes a reference on the 1394
> low-level driver (ohci1394 or pcilynx).  This prevents the 1394 host driver
> module from being unloaded, e.g. by an administrative routine cleanup of
> unused kernel modules or when another 1394 driver which depends on ohci1394
> is unloaded.

I hereby declare this "rfc patch" a "patch" and ready to be merged. :-)
-- 
Stefan Richter
-=====-=-=-= ==-- =--=-
http://arcgraph.de/sr/



