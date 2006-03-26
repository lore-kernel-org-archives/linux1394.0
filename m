Message-ID: <442717A5.2020309@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] ieee1394: safe RAM by using a single tlabel for broadcast
 transactions
References: <tkrat.9112ad50e0472b1d@s5r6.in-berlin.de>
In-Reply-To: <tkrat.9112ad50e0472b1d@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Mar 26 14:38:04 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I wrote:
> we can reduce the footprint
> of struct hpsb_host by the size of one struct hpsb_tlabel_pool.

Once I finally manage to move sbp2's transactions into process context, 
tlabel pools could even be allocated on demand.
-- 
Stefan Richter
-=====-=-==- --== ==-==
http://arcgraph.de/sr/



