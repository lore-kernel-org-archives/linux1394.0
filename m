Date: Mon, 23 Nov 2009 01:58:44 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH firewire libraw1394 ffado] make ffado work with the new
	firewire stack
In-Reply-To: <tkrat.a35e0ba1ab62b090@s5r6.in-berlin.de>
Message-ID: <tkrat.506133e507d60f84@s5r6.in-berlin.de>
References: <20091119200002.GA15244@redhat.com>
	<tkrat.a35e0ba1ab62b090@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

On 23 Nov, Stefan Richter wrote:
[on a TSB82AA2]
> When I start jackd, it reports xruns at a frequency of an order of
> magnitude of one per second.  Playback is therefore very choppy.  Soon,
> jackd dies.  IOW sound gets through but it is unusable.

Same on an OHCI 1.0 NEC card and an OHCI 1.0 VIA VT6306 card.  Once, but
not repeatedly, there was a trace but it doesn't seem to have anything
to do with the xruns that lead to the "wait status < 0":

firewire ERR: wait status < 0! (= -1)
DRIVER NT: could not run driver cycle
*** glibc detected *** jackd: double free or corruption (!prev): 0x00000000010f2bc0 ***
======= Backtrace: =========
/lib/libc.so.6[0x7f767438a59f]
/lib/libc.so.6(cfree+0x76)[0x7f767438c076]
/usr/local/lib/libraw1394.so.11(raw1394_destroy_handle+0x31)[0x7f7672ac3041]
/usr/local/lib/libffado.so(_ZN10IsoHandler7disableEv+0x1eb)[0x7f767352d361]
/usr/local/lib/libffado.so(_ZN10IsoHandler11updateStateEv+0x121)[0x7f767352e847]
/usr/local/lib/libffado.so(_ZN7IsoTask21updateShadowMapHelperEv+0x10a)[0x7f76735332ce]
/usr/local/lib/libffado.so(_ZN7IsoTask7ExecuteEv+0x152)[0x7f7673533640]
/usr/local/lib/libffado.so(_ZN4Util11PosixThread13ThreadHandlerEPv+0x175)[0x7f767355d031]
/lib/libpthread.so.0[0x7f7674e650c7]
/lib/libc.so.6(clone+0x6d)[0x7f76743e5afd]
======= Memory map: ========
[...]
Aborted

Other times it is just this (without backend verbosity option of
course):

firewire ERR: wait status < 0! (= -1)
DRIVER NT: could not run driver cycle
jack main caught signal 12
-- 
Stefan Richter
-=====-==--= =-== =-===
http://arcgraph.de/sr/




