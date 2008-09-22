Message-ID: <48D7C7C6.2040406@s5r6.in-berlin.de>
Date: Mon, 22 Sep 2008 18:28:54 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [patch] SEND_BROADCAST_REQUEST
References: <20080910153216.GB6358@redhat.com>
	<48D7C29C.4010308@s5r6.in-berlin.de>
In-Reply-To: <48D7C29C.4010308@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Did you test that fw-ohci's handle_at_packet() catches an ACK_COMPLETE 
> event when the request hit the wire and that fw-transaction.c and 
> fw-cdev.c properly complete the transaction?  (There is no response 
> received event in a broadcast transaction, of course.)  If yes, I would 
> commit this
>   - without FW_CDEV_VERSION increment,
>   - with S100 speed limit and 512 bytes payload limit
> if you don't mind.

PS:
And I would add the following changelog:

     firewire: add SEND_BROADCAST_REQUEST ioctl

     Adds an ioctl to the cdev ABI for broadcast transactions (write
     requests to the broadcast node).  These are for example convenient
     to control several IIDC cameras on a bus at once.

     This implementation sends the broadcast request only to a single
     FireWire bus (not to all buses if the host is connected to several
     buses, i.e. has several FireWire cards).  The card is the one which
     backs the respective character device file.

     A broadcast transaction has of course device security implications:
     The request is received by all nodes on the bus regardless to which
     character device it was injected to, and hence regardless of
     possibly different permissions of character device files.  But it is
     believed that the most severe effect is a temporary blocking of IO,
     something which can already be achieved by other ioctls.

PPS:
I presume fw-ohci sends broadcast requests only to remote nodes, i.e. 
the local node won't see it.  Right?  And should we leave it so, or is 
it desirable that also the local node receives this request?
-- 
Stefan Richter
-=====-==--- =--= =-==-
http://arcgraph.de/sr/



