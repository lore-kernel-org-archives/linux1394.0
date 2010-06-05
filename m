Date: Sat, 5 Jun 2010 17:28:23 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH libraw1394 0/7] misc libraw1394 fixlets
In-Reply-To: <tkrat.d11bf14137977e95@s5r6.in-berlin.de>
Message-ID: <tkrat.0a1f68f373e3e503@s5r6.in-berlin.de>
References: <tkrat.d11bf14137977e95@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Dan Dennedy <dan@dennedy.org>

On  5 Jun, Stefan Richter wrote:
> Coming as replies: a few proposed libraw1394 patches with minor fixes.
> 
> Stefan Richter (7):
>       Fix double free in raw1394_destroy_handle.
>       Add missing malloc failure checks.
>       Fix raw1394_iso_stop on the new firewire backend.
>       Treat the kernel's iso context handle as opaque item.
>       Always imply iso shutdown in fw_destroy_handle
>       tools/testlibraw: Fix a harmless format string bug.
>       tools/dumpiso: Add write() return code checks, fix harmless format string bug.

The "double free" fix was inspired by the following message showing up
when jackd is stopped:

17:25:18.729 JACK is stopping...
jack main caught signal 15
*** glibc detected *** /usr/bin/jackd: double free or corruption (!prev): 0x000000000102d7d0 ***
======= Backtrace: =========
/lib/libc.so.6[0x7f4f702bd808]
/lib/libc.so.6(cfree+0x6c)[0x7f4f702c224c]
/usr/local/lib/libraw1394.so.11(raw1394_destroy_handle+0x31)[0x7f4f6eb82041]
/usr/local/lib/libffado.so.2(_ZN10IsoHandler7disableEv+0x74)[0x7f4f6f562604]
/usr/local/lib/libffado.so.2(_ZN7IsoTask21updateShadowMapHelperEv+0xa0)[0x7f4f6f564030]
/usr/local/lib/libffado.so.2(_ZN7IsoTask7ExecuteEv+0x2ef)[0x7f4f6f56442f]
/usr/local/lib/libffado.so.2(_ZN4Util11PosixThread13ThreadHandlerEPv+0x52)[0x7f4f6f576b52]
/lib/libpthread.so.0[0x7f4f707ae2b7]
/lib/libc.so.6(clone+0x6d)[0x7f4f7031a8cd]


Alas, after the above commits, I still get one of the following types of
crashes at jackd shutdown when running on firewire-core and
-ohci:

16:59:06.662 JACK is stopping...
jack main caught signal 15
*** glibc detected *** /usr/bin/jackd: double free or corruption (!prev): 0x0000000002385ed0 ***
======= Backtrace: =========
/lib/libc.so.6[0x7f89592b9808]
/lib/libc.so.6(cfree+0x6c)[0x7f89592be24c]
/usr/local/lib/libffado.so.2(_ZN10IsoHandler7disableEv+0x74)[0x7f895855e604]
/usr/local/lib/libffado.so.2(_ZN7IsoTask21updateShadowMapHelperEv+0xa0)[0x7f8958560030]
/usr/local/lib/libffado.so.2(_ZN7IsoTask7ExecuteEv+0x2ef)[0x7f895856042f]
/usr/local/lib/libffado.so.2(_ZN4Util11PosixThread13ThreadHandlerEPv+0x52)[0x7f8958572b52]
/lib/libpthread.so.0[0x7f89597aa2b7]
/lib/libc.so.6(clone+0x6d)[0x7f89593168cd]

16:58:35.000 JACK is stopping...
jack main caught signal 15
*** glibc detected *** /usr/bin/jackd: corrupted double-linked list: 0x00000000013b7580 ***
======= Backtrace: =========
/lib/libc.so.6[0x7f28ab381808]
/lib/libc.so.6[0x7f28ab3832e3]
/lib/libc.so.6(cfree+0x6c)[0x7f28ab38624c]
/usr/local/lib/libffado.so.2(_ZN10IsoHandler7disableEv+0x74)[0x7f28aa626604]
/usr/local/lib/libffado.so.2(_ZN7IsoTask21updateShadowMapHelperEv+0xa0)[0x7f28aa628030]
/usr/local/lib/libffado.so.2(_ZN7IsoTask7ExecuteEv+0x2ef)[0x7f28aa62842f]
/usr/local/lib/libffado.so.2(_ZN4Util11PosixThread13ThreadHandlerEPv+0x52)[0x7f28aa63ab52]
/lib/libpthread.so.0[0x7f28ab8722b7]
/lib/libc.so.6(clone+0x6d)[0x7f28ab3de8cd]

I have no idea where these come from.  Since libraw1394 is no longer
mentioned in the stack dump, it might no longer be at fault here.
However, these backtraces do never happen if jackd+ffado+libraw1394 run
on the *old* kernel drivers.
-- 
Stefan Richter
-=====-==-=- -==- --=-=
http://arcgraph.de/sr/




