Subject: Re: linux1394.org website updates
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <3E39BFFA.8030908@maasdigital.com>
References: <1043957863.14162.147.camel@kino.dennedy.org>
	 <3E39BFFA.8030908@maasdigital.com>
Message-Id: <1043989844.14162.160.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jan 30 23:11:02 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Thu, 2003-01-30 at 19:14, Dan Maas wrote:
> Thanks Dan, everything looks fine to me.
> 
> I have one question on the dv1394 page:
> 
> "Attempting to receive PAL DV when dv1394 is configured for NTSC can 
> result in a kernel oops."
> 
> Is this still true? Can it be reproduced? Ideally dv1394 should give an 
> error message rather than crashing the system :)

Yes, we had one very good bug report on this, but I have not yet
attempted to address this bug; it should not be too hard. I should be
able to reproduce here between two adapters because I have a PAL clip. I
agree with your assessment :-)





