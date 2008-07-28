Message-ID: <488DA7DD.7050309@s5r6.in-berlin.de>
Date: Mon, 28 Jul 2008 13:05:01 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire:queue the right number of data
References: <416453059.30160@ustc.edu.cn> <48834500.2050507@s5r6.in-berlin.de>
	<1217228630.13961.25.camel@pisces.mit.edu>
In-Reply-To: <1217228630.13961.25.camel@pisces.mit.edu>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>, linux 1394 development list <linux1394-devel@lists.sourceforge.net>, JiSheng Zhang <jszhang3@mail.ustc.edu.cn>, Mikael Pettersson <mikpe@it.uu.se>

David Moore wrote:
> Very bad news folks:
> 
> libdc1394 has this same bug (using sizeof instead of offsetof), and in
> fact depended on the kernel having this bug in order to work properly.
> In short, if you fix the kernel, old versions of libdc1394 will break.

That's bad.

On the other hand, there are still important features missing to
consider the pairing of libdc1394 + juju drivers production quality:
Time stamps, iso resource management, switching between stacks at
runtime instead of compile time.  So while the existing releases of the
libdc1394 v2 series generally already work with the new drivers, there
are some serious caveats with these versions anyway when used with juju
instead of video1394 + raw1394.

> If you fix it in libdc1394 also, new versions of libdc1394 will break on
> the old kernel.

That's not a big issue because drivers/firewire/ in kernels until and
including 2.6.27-rc1 (due very soon) is buggy anyway.  (Two or three
controller types still don't work at all.  fw-core panics after the
255th bus reset.  No IPv4 driver exists yet.  ...)  Using juju in
something as "old" as, say, kernel 2.6.25 is something which I for one
don't really recommend.

Therefore I also still recommend to distributors of compiled kernels
(via our wiki; nobody asked me directly yet... ;-) that they stay with
the old drivers unless they are willing to closely follow upstream
driver updates and to get them out to their users timely.

You may have noticed that I currently don't send firewire fixes to the
-stable kernel team, i.e. for inclusion into 2.6.x.y kernels and thus as
indirect input into feature-frozen distributor kernels; this is also
because of how I currently regard the maturity of these drivers.

> Is this worth canceling the push to Linus until we figure out what to
> do?

It went into Linus' tree yesterday.  But we have plenty of time to do
whatever is necessary or desirable before 2.6.27-final.

[...]
> One way to partially address this problem is to bump the API version of
> juju concurrent with this fix.  That way, at least new versions of
> libdc1394 can detect whether the fix is in place and act accordingly.
> Thus, the new version of libdc1394 would work with _all_ kernels.  Old
> versions of libdc1394 would still be broken on new kernels, something we
> could live with.

As I said:  Old kernels are... problematic... anyway as far as juju is
concerned.  That's a bit different than with video1394 + raw1394.

BTW, if I understand the code which you quoted correctly, it happens to
work by chance with 64bit userland on 64bit kernel, but it is broken
with 32bit userland on 64bit kernel.  That's arguably a 3rd class
citizen, but nevertheless a configuration to be supported.
-- 
Stefan Richter
-=====-==--- -=== ===--
http://arcgraph.de/sr/



