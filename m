Message-ID: <3DBADF52.2040609@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: Re: rawiso update & documentation
References: <20021025233437.A15431@morpheus>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Oct 26 11:31:05 2002
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: linux1394-devel@lists.sourceforge.net

Dan Maas wrote:
> Hi all - I'm making very good progress on rawiso.
> 
> I need to tweak a few minor things with the implementation, but I
> think the API is basically done now.

Fine. I just had a look at your documentation. What I found interesting, 
is,  that everything (except the cycle parameter in the handlers) could 
be implemented using the existing libraw1394 api.

I only have one comment: In the function raw1394_iso_recv_init we do not 
need the speed argument. We only need the speed for transmission to 
control the speed we use for transmission; but on the receiving side we 
cannot control the speed, we just can take and handle the packets...

Manfred




