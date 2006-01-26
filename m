Message-ID: <43D94701.8050503@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: packet header and EMI
References: <web-4564789@beci.com>
In-Reply-To: <web-4564789@beci.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jan 26 14:05:05 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kenny Root <kenny@the-b.org>
Cc: linux1394-devel@lists.sourceforge.net

Kenny Root wrote:
> Is there a reason that the encryption mode indicator part of the packet 
> header isn't being tracked in raw1394? You can see the packet breakdown 
> in the DTCP 5C whitepaper at http://www.dtcp.com/data/wp_spec.pdf on 
> page 8.

Does raw1394 actually care for bitfields within headers? AFAIU you
get either just the packet's payload or the full header and payload,
depending on the mode of reception.
-- 
Stefan Richter
-=====-=-==- ---= ==-=-
http://arcgraph.de/sr/



