Message-ID: <3E33D966.0@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: Re: handling of OHCI evt_*
References: <3E077960.1010500@ict.tuwien.ac.at>
In-Reply-To: <3E077960.1010500@ict.tuwien.ac.at>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jan 26 04:51:04 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394 devel <linux1394-devel@lists.sourceforge.net>

Manfred Weihs wrote:
> I found out, that the OHCI event types were not correctly handled in 
> dma_trm_tasklet. I commited a patch, that handles them. We now use some 
> of our special ACK types, which I think make sense. One side effect is, 
> that this syncs the behaviour of ohci and pcilynx. In my experience the 
> only case, which happens rather frequently is missing ack (that happens 
> for example, if you send a request to a node with inactive link).
> In that case we now get ACKX_TIMEOUT (rather than ACK_BUSY_A in the old 
> buggy implementation), and that is, what we always got in the same 
> situation from the pcilynx driver.
> 
> If nobody complains about that implementation, I will backport it to the 
> linux-2.4 branch.

Since there were no complaints, I backported that bugfix to the 
linux-2.4 branch.

Manfred




