From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: [Jackit-devel] alsa pcm_jack plugin
Message-ID: <20030228173149.D27939@morpheus>
References: <20030228171450.A27939@morpheus> <NDBBLGIKBJENLAMOLFHGEEDGBJAB.mknecht@controlnet.com>
Mime-Version: 1.0
In-Reply-To: <NDBBLGIKBJENLAMOLFHGEEDGBJAB.mknecht@controlnet.com>; from mknecht@controlnet.com on Fri, Feb 28, 2003 at 02:22:45PM -0800
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb 28 14:32:06 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Knecht <mknecht@controlnet.com>
Cc: Linux 1394 Mailing List <linux1394-devel@lists.sourceforge.net>

* Mark Knecht (mknecht@controlnet.com) wrote:
> > Yes, the plan is for libiec61883 to handle both transmission and
> > reception.
> 
> So it does not implement transmission at this time? Or is it just not well
> tested?

libiec61883 does not even exist at this time :). Dan Dennedy and I
have written a lot of code that will end up there, but I haven't even
put any files in the repository yet... It'll happen soon, it's coming
next after the rawiso back-port to linux-2.4.

Regards,
Dan



