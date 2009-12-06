Message-ID: <4B1BEC65.7000801@s5r6.in-berlin.de>
Date: Sun, 06 Dec 2009 18:39:49 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: libraw1394 update
References: <4B0196FD.9040402@s5r6.in-berlin.de>
	<4B181794.4050004@s5r6.in-berlin.de>
	<tkrat.0f6028f1876a4b6b@s5r6.in-berlin.de>
In-Reply-To: <tkrat.0f6028f1876a4b6b@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net, Jay Fenlason <fenlason@redhat.com>

Stefan Richter wrote:
> Next plans for libraw1394:
> 
>   - Jay wants to investigate whether it is possible to get FFADO somehow
>     working on a kernel which contains the start-on-cycle fix but not
>     the transmit timestamp fix.  Such a setup could be attractive for
>     older kernels with bug fix backports.  But it is surely not something
>     to pursue further if it turns out that larger effort in userspace is
>     necessary for that.
> 
>   - Node removal handling still needs to be fixed (switch to another
>     fallback ioctl fd etc.), as discussed on linux1394-devel a while
>     ago.  Shouldn't be too hard but I chronically lack spare weekends.
> 
>   - As an optimization, read requests which are targeted to the config
>     ROM address range should be redirected to the kernel's config ROM
>     cache.  It seems to me that some IEC 61883 related application
>     program/ hardware combinations have reliability issues there
>     (requests timing out or failing with no ack even though the kernel
>     was already successful to fetch the config ROM).  It might be
>     interesting to low-level tools to still get through to the true
>     thing but the overwhelming majority of libraw1394 clients would be
>     better off served by the kernel's ROM cache.

  - There is a discussion on ffado-devel about
    raw1394_read_cycle_timer().  FFADO gets irritated when the system
    clock is being reset; hence the monotonic system clock should be
    provided in local_time instead.

http://subversion.ffado.org/ticket/242
http://sourceforge.net/mailarchive/message.php?msg_name=4B1572B4.4070105%40joow.be

I will carry this issue over to linux1394-devel once FFADO's
requirements are fully clear (to me).
-- 
Stefan Richter
-=====-==--= ==-- --==-
http://arcgraph.de/sr/



