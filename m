Subject: Re: [PATCH] firewire: fw-ohci: v3 Dynamically allocate buffers for
	DMA descriptors
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <476D1BE4.2030809@s5r6.in-berlin.de>
References: <1198048358.2797.10.camel@pisces.mit.edu>
	<59ad55d30712191300l59e05f60w4ca1c69ce4033e12@mail.gmail.com>
	<476D1BE4.2030809@s5r6.in-berlin.de>
Date: Sat, 22 Dec 2007 09:49:02 -0500
Message-Id: <1198334942.3354.9.camel@pisces.mit.edu>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Kristian =?ISO-8859-1?Q?H=F8gsberg?= <krh@bitplanet.net>, linux1394-devel@lists.sourceforge.net

On Sat, 2007-12-22 at 15:15 +0100, Stefan Richter wrote:
> I am starting to test your recent patches right now.  This WARN_ON was
> triggered shortly after I started dvgrab:
> 

Doh.  I guess we need to go back to real locking.  I think there is an
easy option:

at_context_transmit() already holds the ohci->lock.  We could hold the
ohci->lock during the list manipulation in context_tasklet(), and I
think that would solve the concurrency issue, allowing us to remove the
WARN_ON statement.  We would then put the WARN_ON statement in the
queue_iso_receive_* functions.

I'm about to go traveling for a few days, so I may not get to this for a
bit.  Kristian or Stefan, if you want to give it a shot yourself, please
go ahead -- otherwise I'll do it in a few days.

Thanks,

David






