From: Jonathan Woithe <jwoithe@localhost>
Message-Id: <200612072235.kB7MZDX2032563@turbo.physics.adelaide.edu.au>
Subject: Re: [ANNOUNCE] New firewire stack
Date: Fri, 8 Dec 2006 09:05:12 +1030 (CST)
In-Reply-To: <457858F5.9000805@monom.org> from "Daniel Wagner" at Dec 07,
	2006 07:09:57 PM
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Daniel Wagner <wagi@monom.org>
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>, mhaenel@baumeroptronic.de, linux1394-devel@lists.sourceforge.net, stefanr@s5r6.in-berlin.de, Jonathan Woithe <jwoithe@localhost>

> > I don't think anything in freebob uses the iso IO stuff - we either use
> > async read/write for register modifications or iso streaming for the actual
> > audio data.  Pieter and Daniel would be in a better position to comment on
> > this though since they are the ones who wrote the low-level management code
> > in freebob.
> 
> The device discovering code from freebob uses raw1394_read, 
> read1394_write from libraw1394 and avc1394_transaction_block2 from 
> libavc1394 only. I don't see any problems to move to another interface. 
> It's fairly simple.
> 
> The difficult part is the ISO streaming. Pieter has done most stuff 
> there and knows therefore best.

The way things seem to be panning out it looks like libraw1394 will continue
to be the kernel-userspace interface glue, so hopefully user-space
applications like freebob won't need significant work to utilise the new
stack.  Of course if they wish to use some of the new features (like the
per-node API) some changes will be needed, but since these will possibly be
extensions to the libraw1394 API even this shouldn't pose too great a
problem.

> BTW, the per node thing is definitely a neat idea!

Agreed.

Regards
  jonathan



