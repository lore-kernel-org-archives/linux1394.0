Message-ID: <43F0DF90.6010709@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] sbp2: update 36byte inquiry workaround (fix compatibility
 regression)
References: <tkrat.5fb1b168e0d808fe@s5r6.in-berlin.de>
In-Reply-To: <tkrat.5fb1b168e0d808fe@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Feb 13 11:37:08 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I wrote:
> Testing one of the two known affected bridges has shown that skip_ms_page_8
> is required as well.

This also avoids the panic/ reboot when an Initio based 1394b HDD 
enclosure is plugged in; see thread "TYPE_RBC cache fixes (sbp2.c 
affected)". The QPS DVDBurner entry in our blacklist matches the HDD's 
firmware rev.
-- 
Stefan Richter
-=====-=-==- --=- -==-=
http://arcgraph.de/sr/



