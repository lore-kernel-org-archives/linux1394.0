MIME-Version: 1.0
Message-ID: <17160.30815.947393.344373@cargo.ozlabs.ibm.com>
From: Paul Mackerras <paulus@samba.org>
Subject: Re: connecting two linux boxes with firewire
In-Reply-To: <4308636A.4030103@s5r6.in-berlin.de>
References: <17160.11321.601780.451363@cargo.ozlabs.ibm.com>
	<4308440D.1030901@s5r6.in-berlin.de>
	<4308636A.4030103@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Aug 21 05:50:08 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter writes:

> I wrote:
> > A missing ack is a lowlevel problem.
> 
> PS: I can't see anything what software might do about it, other than 
> retrying a few times. But retries won't help since you got a never 
> ending loop already.

Which is the message that indicates the ack was missing?  Is this
likely to be some problem at the ohci1394 level?

> Even G4--G5--harddisk or G5--G4--harddisk may make a difference.
> Is the harddisk a 1394a device (i.e. not 1394b)?

How would I tell?

Are the 1394 standards available anywhere?

Thanks,
Paul.



