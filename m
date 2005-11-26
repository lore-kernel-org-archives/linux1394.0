Message-ID: <43887D81.9030907@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] ieee1394: resume remote ports when starting a host
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Nov 26 07:23:03 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I wrote:
> +			HPSB_INFO("fw-host%d: Broadcast resume packet",

This should become HPSB_VERBOSE before being merged.
-- 
Stefan Richter
-=====-=-=-= =-== ==-=-
http://arcgraph.de/sr/



