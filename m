Subject: Re: ioctl on eth1394?
From: Steve Kinneberg <kberg@pobox.com>
In-Reply-To: <1102388300.6743.8.camel@kino.dennedy.org>
References: <1102388300.6743.8.camel@kino.dennedy.org>
Message-Id: <1102393652.24808.0.camel@mightymouse>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Dec  6 20:28:03 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Dan,
Removal of the ioctl should be OK.  It really didn't do anything useful
anyway.  Reverting the driver name back to "eth1394" is fine as well. 
If there is ever a 2.7 development kernel series then maybe the name can
be changed to the more precise "ip1394" name.

On Mon, 2004-12-06 at 18:58, Dan Dennedy wrote:
> Hi Steve,
> 
> I am helping with some linux1394 kernel maintenance. As a first step, I
> am analysing the diff of bitkeeper against our subversion rev 1224,
> since that is what it is based on. Most of the changes to eth1394 were
> trivial (e.g. use netdev_priv()) except one thing; it removes the ioctl
> interface. Is that OK? I have not removed it from my working copy yet,
> just commented out for testing.
> 
> Also, it sets the driver name to "eth1394" instead of "ip1394." While,
> technically it is an IP implementation and not a ethernet
> implementation, I think that was done to prevent confusion since the
> module is named eth1394 and referred to that way everywhere else.
> 
> +-DRD-+
> 
> 
> 
> 
> -------------------------------------------------------
> SF email is sponsored by - The IT Product Guide
> Read honest & candid reviews on hundreds of IT Products from real users.
> Discover which products truly live up to the hype. Start reading now. 
> http://productguide.itmanagersjournal.com/
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel




