Date: Tue, 9 Dec 2008 22:41:00 +0100
Subject: Re: [FFADO] #78: Port FFADO to the new firewire stack
Message-ID: <20081209214100.GI2348@ltw.loris.tv>
References: <058.5e0cf4f05fc4fd0f2e098112d386177c@ffado.org>
	<067.1c5bf2b60117af7402e193cf633b4d7c@ffado.org>
	<493EC791.6070104@s5r6.in-berlin.de>
MIME-Version: 1.0
In-Reply-To: <493EC791.6070104@s5r6.in-berlin.de>
From: adi@drcomp.erfurt.thur.de (Adrian Knoth)
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, ffado-devel@lists.sf.net

On Tue, Dec 09, 2008 at 08:31:29PM +0100, Stefan Richter wrote:

> >  158771118453: Debug (ieee1394service.cpp)[ 937] getSplitTimeoutUsecs:
> >  reading SPLIT_TIMEOUT on node 0x1...
> >  158771118525: Debug (ieee1394service.cpp)[ 541] readNoLock: raw1394_read
> >  failed: node 0xFFC1, addr = 0x0000FFFFF0000018, length = 1
> >  158771118556: Debug (ieee1394service.cpp)[ 941] getSplitTimeoutUsecs: read
> >  of CSR_SPLIT_TIMEOUT_HI failed
> >  }}}
> If FFC1 is the local node, then the cause is the firewire-core driver's
> fw-transaction.c::handle_registers().  It does not yet implement
> CSR_SPLIT_TIMEOUT, not even as a read-only register.  This is an item in
> "Finish the transaction layer" at
> http://ieee1394.wiki.kernel.org/index.php/To_Do#firewire-core .

Ok. Is there an estimated kernel version when this will be available? ;)


> > 158771118664: Debug (ieee1394service.cpp)[ 909]
> > setSplitTimeoutUsecs: setting SPLIT_TIMEOUT on node 0x1 to
> > 1000124usecs...

> So, FFADO tries to set a SPLIT_TIMEOUT of 1000000, or a different value
> if configured by the user somewhere.

Right.

> Is this microseconds, i.e. 1000ms?  Juju has the standard minimum 100ms
> SPLIT_TIMEOUT hardwired at the moment.

It's microseconds, 10^{-6}. So you're right, the 1*10^6us are 1000ms.

> Do you need more for some audio devices?

Don't know, but Pieter probably knows. ;)


Cheerio

-- 
mail: adi@thur.de  	http://adi.thur.de	PGP/GPG: key via keyserver



