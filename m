Subject: Re: video1394 failure
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <1072110611.375.14.camel@spiff>
References: <1072096257.634.33.camel@spiff>
	 <1072106298.28370.252.camel@kino.dennedy.org>
	 <1072110611.375.14.camel@spiff>
Message-Id: <1072111836.1451.259.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Dec 22 08:51:02 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Damien Douxchamps <d.douxchamps@tele.ucl.ac.be>
Cc: libdc1394-devel <libdc1394-devel@lists.sourceforge.net>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Mon, 2003-12-22 at 11:30, Damien Douxchamps wrote:
> Hello again,
> 
> On Mon, 2003-12-22 at 16:18, Dan Dennedy wrote:
> > I suppose it is time to commit that ioctl patch to libdc1394. I have
> > been hesitating due to lack of backwards compatibility, but since kernel
> > 2.4.22 IIRC there is backwards compatibility. So, if we decide this is
> > okay, next version of libdc1394 will require certain kernel versions.
> 
> Since the 1394 drivers are still 'experimental', I think it's something
> we can do as most users will have updated kernels with updated 1394
> trees anyway. <bold statement> Who would use 1394 with a 2.2 kernel
> anyway? </bold statement>

I dont mean that far backwards. A kernel as recent as 2.4.20 would not
be compatible any longer after applying this patch.

> Let's wait a day or two and if nodoby complains I guess we can commit
> it.
> 
> BTW, I got another error compiling the vloopback example with 2.6.0:
> 
> gcc -DHAVE_CONFIG_H -I. -I. -I..     -g -O2 -Wall -Wunused -c
> dc1394_vloopback.c
> In file included from /usr/include/linux/videodev2.h:16,
>                  from /usr/include/linux/videodev.h:8,
>                  from dc1394_vloopback.c:47:
> /usr/include/linux/time.h:9: error: redefinition of `struct timespec'
> /usr/include/linux/time.h:15: error: redefinition of `struct timeval'
> In file included from ../libdc1394/dc1394_control.h:30,
>                  from dc1394_vloopback.c:51:
> /usr/include/sys/time.h:57: error: redefinition of `struct timezone'
> /usr/include/sys/time.h:94: error: parse error before numeric constant
> /usr/include/sys/time.h:108: error: redefinition of `struct itimerval'
> 

These errors are due to bad a glibc kernel header at
/usr/include/linux/videodev2.h. It has not been a problem on Mandrake
9.2 since it already has the #ifdefs in the patch below. We had the same
problem in Kino on some distributions, and our Debian maintainer
informed us:

On Tue, 2003-12-16 at 04:12, Daniel Kobras wrote: 
>
> here's the patch I sent to the v4l maintainer. If you're using
> Debian/unstable, it's already included in the latest
> linux-kernel-headers package.
> 
> Regards,
> 
> Daniel.
> 
> ---[snip]---
> 
> --- linux/videodev2.h.orig      2003-10-15 17:13:17.000000000 +0200
> +++ linux/videodev2.h   2003-12-12 18:25:35.000000000 +0100
> @@ -13,7 +13,11 @@
>   *             Justin Schoeman
>   *             et al.
>   */
> +#ifdef __KERNEL__
>  #include <linux/time.h> /* need struct timeval */
> +#else
> +#include <sys/time.h>
> +#endif
>  
>  /*
>   *     M I S C E L L A N E O U S





