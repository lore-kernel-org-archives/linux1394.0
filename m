Message-ID: <43D3AA72.1020600@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] sbp2: variable status FIFO address (fix login timeout)
References: <tkrat.0b12744529e9c90b@s5r6.in-berlin.de> <43D396FF.1030305@xs4all.nl>
In-Reply-To: <43D396FF.1030305@xs4all.nl>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jan 22 07:55:03 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Brand <brandm@xs4all.nl>
Cc: linux1394-devel@lists.sourceforge.net

Mark Brand wrote:
> I reversed the older ALI-specific workaround patch and applied your new
> patch. The ALI controller works and the TI controller still works. The
> syslog output from plugging in the Argosy HD enclosure follows.

Thanks for taking the time and trying it out.

> There are lines about "sda:asking for cache data failed" and "sda: got
> wrong page", but I suppose these are innocuous.

I think so too. There are obviously some non-critical differences 
between how some SBP-2 bridges and sd_mod expect SCSI command set 
implementations to look like. I.e. it is about higher levels than IEEE 
1394/ SBP-2 transport protocol.
-- 
Stefan Richter
-=====-=-==- ---= =-==-
http://arcgraph.de/sr/



