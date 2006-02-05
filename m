Message-ID: <43E65B6A.4090301@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [RFC 4/4] firewire: add mem1394
References: <1138919238.3621.12.camel@localhost> <1138920185.3621.24.camel@localhost> <20060205004327.78926498.akpm@osdl.org> <C815B7F7-75F9-404A-9358-FD6E3E08699A@mac.com> <43E5D599.5040503@s5r6.in-berlin.de>
In-Reply-To: <43E5D599.5040503@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb  5 12:14:01 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Kyle Moffett <mrmacman_g4@mac.com>, Andrew Morton <akpm@osdl.org>, Johannes Berg <johannes@sipsolutions.net>, linux-kernel@vger.kernel.org

I wrote:
(ohci1394's programming of physical DMA filters)
> The else clause is BTW bogus [...], but this is only 
> important if an IEEE 1394.1 bus bridge was present.

I had a closer look. Physical DMA _is_ reliably disabled for all nodes 
(including nodes on bridged buses) if ohci1394 was loaded with phys_dma=0.
-- 
Stefan Richter
-=====-=-==- --=- --=-=
http://arcgraph.de/sr/



