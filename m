Message-ID: <20100606171504.7616.qmail@stuge.se>
Date: Sun, 6 Jun 2010 19:15:04 +0200
From: Peter Stuge <peter@stuge.se>
Subject: Re: [PATCH libraw1394 0/7] misc libraw1394 fixlets
References: <tkrat.d11bf14137977e95@s5r6.in-berlin.de>
	<tkrat.0a1f68f373e3e503@s5r6.in-berlin.de>
	<20100605202901.24218.qmail@stuge.se>
	<201006061109.34853.arnold@arnoldarts.de>
	<20100606091343.24876.qmail@stuge.se>
	<4C0BA955.8050006@s5r6.in-berlin.de>
	<20100606161530.28730.qmail@stuge.se>
	<4C0BD3A5.5060905@s5r6.in-berlin.de>
MIME-Version: 1.0
In-Reply-To: <4C0BD3A5.5060905@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> > You could sprinkle some options on top, but I doubt it'll help if
> > the problem is timing related:
> 
> Thanks.  I tried the options together and separately; at least
> --track-origins=yes is enough to cause jackd's watchdog to go
> suicidal because CPU bandwidth is not enough.  Still couldn't
> reproduce the double free.

Another idea would be to try something more lightweight that could
still catch the double free; dmalloc or efence maybe.


//Peter



