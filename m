Date: Mon, 26 Aug 2013 22:13:23 +0930
From: Jonathan Woithe <jwoithe@just42.net>
Subject: Re: jackd+ffado causes kernel lock ups
Message-ID: <20130826124323.GB28899@marvin.atrad.com.au>
References: <1377118976.933174892@f312.i.mail.ru>
	<20130824062151.GA20471@marvin.atrad.com.au>
	<20130824082705.GA20641@marvin.atrad.com.au>
	<20130824090309.GA20715@marvin.atrad.com.au>
	<20130824111228.1cb13f06@stein>
	<20130825130525.GA10673@marvin.atrad.com.au>
MIME-Version: 1.0
In-Reply-To: <20130825130525.GA10673@marvin.atrad.com.au>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: ???????? <ilia_2s@mail.ru>, linux1394-devel@lists.sourceforge.net, ffado-devel@lists.sourceforge.net, jwoithe@just42.net, Andreas Hehn <ffado@noiseload.de>

Another minor data point.  As far as I can tell, ffado r2375 does not
trigger the kernel problem.  This revision predates the sample rate control
changes, so it seems that something in there is inexplicably causing the
trouble.  I will try to do a bisect tomorrow to narrow this down - looking
at commits after r2375 there is nothing which has an obvious potential to
mess the streaming system up so dramatically.

Whatever the userspace problem, I still have no leads as to how this leads
to the kernel meltdown.

Regards
  jonathan



