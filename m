Subject: Re: Kernel debug output caused by 1394 modules while using Kino +
	Kernel 2.6.5 (sleeping function called...)
From: Benjamin Herrenschmidt <benh@kernel.crashing.org>
In-Reply-To: <20040420040329.GG3647@phunnypharm.org>
References: <407A2EAF.1080508@cisco.com> <407B0A6D.3050304@cisco.com>
	 <20040412212227.GY1947@phunnypharm.org> <1082429509.1673.72.camel@gaston>
	 <20040420030140.GF3647@phunnypharm.org> <1082432014.1689.74.camel@gaston>
	 <20040420040329.GG3647@phunnypharm.org>
Message-Id: <1082436191.1677.86.camel@gaston>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Apr 19 21:44:01 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Richard Kinder <rkinder@cisco.com>, linux1394-devel@lists.sourceforge.net

On Tue, 2004-04-20 at 14:03, Ben Collins wrote:
> > > I looked at it once. It's going to take some real rework to get it
> > > right.
> > 
> > Isn't it possible to just queue pool disposal to a workqeueu or such ?
> 
> Pool disposal? This is the iso layer in ohci1394 pulling a spinlock.

Hrm... Ok, I don't know that code enough, it looked like it was dying
in the DMA pool stuff, but then, if it ends up calling all sorts of
things with the spinlock held, then pretty much anything can happen
indeed.

Now looking at the code, it's not the ISO layer, but rather raw1394
which is a bit dumb here.

I don't understand the locking strategy in there though, but it makes
sense _not_ to call hpsb_{un}listen_channel with the lock held.

Ben.





