Subject: Re: ip1394: eth1: Could not allocate isochronous receive context
	for the broadcast channel
From: Steve Kinneberg <kberg@pobox.com>
In-Reply-To: <20040719111325.GC10670@suse.de>
References: <20040716134145.GA801@suse.de> <1090021160.2729.7.camel@dell>
	 <20040719111325.GC10670@suse.de>
Message-Id: <1090294469.2730.27.camel@dell>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jul 19 20:35:10 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Olaf Hering <olh@suse.de>
Cc: linux1394-devel@lists.sourceforge.net

On Mon, 2004-07-19 at 04:13, Olaf Hering wrote:
>  On Fri, Jul 16, Steve Kinneberg wrote:
> 
> > Olaf,
> > Could you try the following patch?  If my understanding of the problem
> > is correct, it should clear up the problem some people, including
> > yourself, are having.  What I believe is the problem is that rawiso
> > cannot handle buffer allocations where the receive buffer exceeds
> > PAGE_SIZE.  This patch simply limits the receive buffer size so that it
> > does not exceed PAGE_SIZE.  The long term fix is to change rawiso so
> > that it is not limited by PAGE_SIZE.

[From previous message...]

> That one works better, thanks.
> 
> how much transfer rate can I expect? I download an iso via ftp, and get
> only 8 - 11 mb per second? The image is in ram on the server side.

I've seen 135 Mbits/sec FTP transfers on an S400 Link.  Some posted even
higher for S800 on the users list.


> 
> And I get this on the server side, the G4.
> 
> Jul 19 13:06:48 nectarine in.ftpd[6897]: connect from 1.1.1.2 (1.1.1.2)
> Jul 19 13:06:48 nectarine kernel: ip1394: No more tlabels left while sending to node 0-00:1023
> Jul 19 13:07:19 nectarine last message repeated 13767 times
> Jul 19 13:07:41 nectarine last message repeated 11471 times
> 
> It does not have your patch, no idea if it would make a difference.

The patch shouldn't have any affect on that problem.  The only thing I
can think of is that either the FTP server machine is not handling write
response packets in a timely manner, or, more likely, the FTP client
machine is taking too long to handle the received write request data
packets.

Does the server have a 139b chip set and the client have only a 1394a? 
What MTU size are you using?

What I'm trying to figure out is if there is link fragmentation
happening.  If so, it will significantly impact performance,
particularly on the reassembly side.

-- 
Steve Kinneberg




