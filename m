From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: Minimize the latancy of DVTS
Message-ID: <20030227155846.A25497@morpheus>
References: <20030227144803.A25298@morpheus> <NDBBLGIKBJENLAMOLFHGEEAABJAB.mknecht@controlnet.com>
Mime-Version: 1.0
In-Reply-To: <NDBBLGIKBJENLAMOLFHGEEAABJAB.mknecht@controlnet.com>; from mknecht@controlnet.com on Thu, Feb 27, 2003 at 12:47:43PM -0800
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 27 12:59:26 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Knecht <mknecht@controlnet.com>
Cc: Dan Dennedy <dan@dennedy.org>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

* Mark Knecht (mknecht@controlnet.com) wrote:
> I guess I was thinking that there may be multiple protocols in this area:
> 
> AMDTP
> mLAN
> Linux_Link (or whatever we might call it.)
> 
> etc.
> 
> They will all likely use some for of 61883 packet format, and hence leverage
> the AMDTP work done so far, but potentially different types of connection
> management. We just want to be able to add these things as the need arises.

Yes, definitely. libiec61883 should handle any 61883-based protocol.

I think as far as audio is concerned, the only issue is a user-space
sound driver... AMDTP is currently implemented as a kernel module,
however we all agree that it should become a user-level service based
on libiec61883 and rawiso. I am not sure whether ALSA or JACK can work
with a user-space sound driver now, but they will need this capability
in order to drive AMDTP.

Don't worry about the plug management too much. It's just a way of
letting a 1394 device know that you want to talk to it, and of
selecting an unused channel to communicate on.

Regards,
Dan




