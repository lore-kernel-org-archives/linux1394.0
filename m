Message-ID: <488DE5F6.2050306@s5r6.in-berlin.de>
Date: Mon, 28 Jul 2008 17:29:58 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire:queue the right number of data
References: <416453059.30160@ustc.edu.cn> <48834500.2050507@s5r6.in-berlin.de>
	<1217228630.13961.25.camel@pisces.mit.edu>
	<488DA7DD.7050309@s5r6.in-berlin.de>
In-Reply-To: <488DA7DD.7050309@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>, linux 1394 development list <linux1394-devel@lists.sourceforge.net>, JiSheng Zhang <jszhang3@mail.ustc.edu.cn>, Mikael Pettersson <mikpe@it.uu.se>

I wrote:
> David Moore wrote:
>> One way to partially address this problem is to bump the API version of
>> juju concurrent with this fix.  That way, at least new versions of
>> libdc1394 can detect whether the fix is in place and act accordingly.
>> Thus, the new version of libdc1394 would work with _all_ kernels.  Old
>> versions of libdc1394 would still be broken on new kernels, something we
>> could live with.
> 
> As I said:  Old kernels are... problematic... anyway as far as juju is
> concerned.  That's a bit different than with video1394 + raw1394.

...by which I wanted to say that compatibility of old or new library
versions with "old" kernels should not be of our concern --- at least
not if it would add complexity to the API.

Compatibility of "old" library versions with new kernels is a different
question.  But alas I don't see a way to be compatible:
  1. If it's a 32bit kernel, no special care needs to be taken.
  2. If it is a 64bit kernel and the .compat_ioctl handler is called,
     then we know that a 32bit client is using the cdev and the kernel
     has to use the bug fix.
  3. Otherwise, it's a 64bit client.  Now it becomes difficult:
     3.a  Is the client using libraw1394?  If yes, the kernel has to
          use the bug fix.
     3.b  Is the client using libdc1394 (in a version like the
          current one)?  Then the kernel would have to act like before
          the bug fix.
     3.c  Or is the client something else?  Then a reasonable assumption
          would be that the kernel should do it as with libraw1394.
So, is there a safe and future-proof way for the kernel to tell
(old...current) libdc1394 clients apart from any other clients? Probably
not.
-- 
Stefan Richter
-=====-==--- -=== ===--
http://arcgraph.de/sr/



