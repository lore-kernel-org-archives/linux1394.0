Message-ID: <20100606161530.28730.qmail@stuge.se>
Date: Sun, 6 Jun 2010 18:15:30 +0200
From: Peter Stuge <peter@stuge.se>
Subject: Re: [PATCH libraw1394 0/7] misc libraw1394 fixlets
References: <tkrat.d11bf14137977e95@s5r6.in-berlin.de>
	<tkrat.0a1f68f373e3e503@s5r6.in-berlin.de>
	<20100605202901.24218.qmail@stuge.se>
	<201006061109.34853.arnold@arnoldarts.de>
	<20100606091343.24876.qmail@stuge.se>
	<4C0BA955.8050006@s5r6.in-berlin.de>
MIME-Version: 1.0
In-Reply-To: <4C0BA955.8050006@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Valgrind reports
>   - "Conditional jump or move depends on uninitialised value(s)" when
>     jackd starts the firewire backend
>     (may be false positives due to I/O buffers being involved),
>   - "Syscall param write(buf) points to uninitialised byte(s)" when
>     clients are being attached to or detached from jackd
>     (ditto),
>   - a few memory leaks when jackd is shut down.
> But nothing about double free or list corruption as far as I can tell.

:\


> According to the valgrind documentation, a double free should be
> reported by valgrind's default tool (memcheck) as "Invalid free".

Right.


> Also, the glibc crash log that I always get when jackd was run
> stand-alone or from qjackctl simply does not appear when run inside
> valgrind.

That would suggest a race condition.


> So it seems to be a classic Heisenbug.  I am using valgrind for the
> first time and might be Doing It Wrong though.

> $ valgrind /usr/bin/jackd -P66 -dfirewire -r48000 -p256 -n3

That should display double frees in jackd. You could sprinkle some
options on top, but I doubt it'll help if the problem is timing
related:

valgrind --trace-children=yes --run-libc-freeres=yes \
  --track-origins=yes --free-fill=0xdead \
  /usr/bin/jackd -P66 -dfirewire -r48000 -p256 -n3


//Peter



