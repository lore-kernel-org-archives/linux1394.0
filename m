Message-ID: <41EEB5A0.1060306@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>
MIME-Version: 1.0
Subject: Re: [KJ] Re: [UPDATE PATCH] ieee1394/sbp2: use ssleep() instead of
 schedule_timeout()
References: <20050107213400.GD2924@us.ibm.com>	 <17a9eec54394ded0a28295a6548a5c65@localhost>	 <20050110173945.GB3099@us.ibm.com>	 <1105678375.7830.81.camel@kino.dennedy.org> <29495f1d0501182227739e369f@mail.gmail.com>
In-Reply-To: <29495f1d0501182227739e369f@mail.gmail.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jan 19 11:34:11 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>
Cc: nish.aravamudan@gmail.com

Nish Aravamudan wrote:
> msleep_interruptible(1000);
> if (signals_pending(current) {
>        sbp2_remove_device(scsi_id);
>        return -EINTR;
> }
> 
> This accounts for the corner case when the sleep times out and a
> signal comes between the second-to-last and last jiffies.

It is OK if the only possible event which could sbp2 wake aup there
would be when nodemgr is about to be killed. When I first replied I
assumed that this was the case. I am not sure about that anymore but am
currently unable to verify it.

> I think it should be ok, actually, the -EINTR should get passed back
> to userspace, where it would be handled appropriately. I hope :)

The function we are looking at is called via sbp2's device probe
callback, called from the bus driver management, called from nodemgr's
host thread (bus reset handler) in ieee1394.
-- 
Stefan Richter
-=====-=-=-= ---= =--==
http://arcgraph.de/sr/



