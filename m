Subject: Re: Iterating the FFADO iso handlers on Juju
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <4945805D.8040803@s5r6.in-berlin.de>
References: <mailman.289918.1228948683.15241.linux1394-devel@lists.sourceforge.net>
	<200812102244.mBAMi66h021835@turbo.physics.adelaide.edu.au>
	<27dd34e60812102041l49126817n10408302eaaea816@mail.gmail.com>
	<4945805D.8040803@s5r6.in-berlin.de>
Date: Sun, 14 Dec 2008 15:50:05 -0800
Message-Id: <1229298605.3300.4.camel@localhost.localdomain>
Mime-Version: 1.0
Reply-To: dcm@acm.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>, ffado-devel@lists.sf.net, Jonathan Woithe <jwoithe@localhost>

On Sun, 2008-12-14 at 22:53 +0100, Stefan Richter wrote:

> One thing which may play a role is how the cycle counter is passed up
> from the kernel to userspace.
> 

It is also possible that the "dropped" counter of libraw1394 may be
misused.  In general, it is impossible to reliably detect dropped iso
packets since there are numerous causes:  PCI bus contention, OHCI FIFO
overflow, device problems.  If dvgrab is relying on this "dropped"
counter, it may very well make mistakes.  Any reliable detection of
dropped packets would have to rely on the contents of the DV stream
only.

Again, as with Stefan, I am just speculating here.

-David




