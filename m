Message-ID: <3E5F98E5.2040303@keyww.com>
From: Travis Griggs <tgriggs@keyww.com>
MIME-Version: 1.0
Subject: Re: What happened to raw1394_iso_xmit_init?!?!
References: <3E5EA4BB.7020507@keyww.com> <20030228010432.A26467@morpheus> <3E5F917C.5090407@keyww.com> <20030228170509.GZ21100@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb 28 09:15:06 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394 <linux1394-devel@lists.sourceforge.net>

Ben Collins wrote:
> On Fri, Feb 28, 2003 at 08:42:36AM -0800, Travis Griggs wrote:
>  > Dan Maas wrote:
>  > >* Travis Griggs (tgriggs@keyww.com) wrote:
>  > > > I recently updated to the latest 1394 stuff (803 of the ieee 2.4 
> branch;
>  > > > 103 of libraw). All of multisend, howdysend, satsend are now failing
>  > > > this function:
>  > > > raw1394_iso_xmit_init: Inappropriate ioctl for device
>  > >
>  > >libraw has not been back-ported to the linux-2.4 branch yet. It's next
>  > >on my to-do list.
>  > >
>  > >Until I get the back-port going, you'll have to continue to use the
>  > >SVN trunk. Which probably means kernel 2.5 for recent revs of the
>  > >trunk - it's getting harder and harder to get it to work on 2.4.x.
>  >
>  > How come (it's getting harder)? This seems contrary. I'd think that a
>  > stable kernel would offer a stable platform to do development on.
>  > Instead, we have both kernel and 1394 in flux. Which makes it hard to
>  > ever get the 1394 framework "out" for general use.
>  >
>  > Sigh. So, do I dare give myself up to the 2.5 kernel world? Is it
>  > relatively stable these days?
> 
> Linux-2.4 is stable and our system on it is also stable. You are trying
> to mix things it looks like. Our trunk is designated as following 2.5.

"Our system", I'm not sure what you mean. If you mean the driver and 
associate libraries, then as Dan said, there is apparently no 2.4 branch 
of libraw right now. Which means there is no system for 2.4 right now 
(again, if libraw is to be included in what you define as a "system").

-- 
Travis Griggs
Key Technology
One Man's Pink Plane is Another Man's Blue Plane




