From: Hugo Villeneuve <hugo@hugovil.com>
Subject: Re: Stopping isochronous transmission
Message-Id: <20040606194232.5fe8c375.hugo@hugovil.com>
In-Reply-To: <1086534278.2380.2.camel@kino.dennedy.org>
References: <20040604215622.2823a448.hugo@hugovil.com>
	<1086534278.2380.2.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jun  6 16:43:02 2004
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Sun, 06 Jun 2004 11:04:38 -0400
Dan Dennedy <dan@dennedy.org> wrote:

> On Fri, 2004-06-04 at 21:56, Hugo Villeneuve wrote:
> > Hi,
> > 
> > 	I'm using the new raw iso API to transmit isochronous packets. When I
> > want to stop the isochronous transmission, how can I do this? I
> > haven't seen a function in libraw1394 for stopping isochronous
> > transmission? I have tried raw1394_iso_stop(), but then I canno't
> > restart the isochronous transmission after that (I must restart the
> > application).
> 
> An obvious thing to try is to shutdown and re-init before trying to
> restarting.

The obvious thing to do for me, given no documentation, was to try stop, not shutdown. With raw1394_iso_stop(), I was re-initializing before restarting. I replaced raw1394_iso_stop() with raw1394_iso_shutdown(), and now it works. Wouldn't it be simpler if there was a function for stopping isochronous transmission, as there is a function for stopping isochronous reception?

Hugo.


> 
> 
> 
> 
> -------------------------------------------------------
> This SF.Net email is sponsored by the new InstallShield X.
> >From Windows to Linux, servers to mobile, InstallShield X is the one
> installation-authoring solution that does it all. Learn more and
> evaluate today! http://www.installshield.com/Dev2Dev/0504
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel


-- 
------------------
 Hugo Villeneuve

 hugo@hugovil.com
 www.hugovil.com
------------------



