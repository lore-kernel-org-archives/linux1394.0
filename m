Date: Sat, 24 Aug 2013 11:12:28 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: jackd+ffado causes kernel lock ups
Message-ID: <20130824111228.1cb13f06@stein>
In-Reply-To: <20130824090309.GA20715@marvin.atrad.com.au>
References: <1377118976.933174892@f312.i.mail.ru>
	<20130824062151.GA20471@marvin.atrad.com.au>
	<20130824082705.GA20641@marvin.atrad.com.au>
	<20130824090309.GA20715@marvin.atrad.com.au>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: ffado-devel@lists.sourceforge.net
Cc: Andreas Hehn <ffado@noiseload.de>, linux1394-devel@lists.sourceforge.net, Jonathan Woithe <jwoithe@just42.net>, =?UTF-8?B?0JjQu9GM0Y8=?= <ilia_2s@mail.ru>

Quoting for linux1394-devel without further comment.

On Aug 24 Jonathan Woithe wrote:
> I have some more information.
> 
> I tested ffado as before but with my MOTU Traveler.  It worked fine, which
> suggests to me that whatever the problem it's triggered with the Fireface
> driver.
> 
> I was able to run jackd/ffado with the FF800 and, by hitting Ctrl-C early,
> exit before the kernel crashed.  After doing so memory usage did seem a
> little high:
> 
>              total       used       free     shared    buffers     cached
> Mem:       6227572     213764    6013808          0       1648     154780
> -/+ buffers/cache:      57336    6170236
> Swap:     12594924          0   12594924
> 
> Compared to the total of VSZ reported by "ps auxw" (less than 150000 kB)
> the value of 213000 kB is larger than I expected.  But perhaps we're not
> comparing like with like.  Nothing in /proc/slabinfo looked suspicious so
> it's hard to say that there's a clear memory leak at work.
> 
> The resulting log was consistent with what I reported earlier.  Audio
> streaming started up just fine, with the CTR discrepancies coming in some
> time afterwards.
> 
> I have to leave it there for now (possibly until another day).  I plan to do
> an audit on how much data the RME driver transfers into the packet buffer in
> the iso callback.  If it overran the buffer passed to it perhaps that could
> cause troubles elsewhere (in libraw1394 or in other places).  Such a bug may
> also explain the seemingly random nature of it.
> 
> For reference, so far today (with the exception of the Ctrl-C run reported
> above) I've had the kernel freeze every time I've started the FF800.  Two
> days ago it started fine every time.
> 
> Regards
>   jonathan

-- 
Stefan Richter
-=====-===-= =--- ==---
http://arcgraph.de/sr/



