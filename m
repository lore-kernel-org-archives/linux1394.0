From: Troy Benjegerdes <hozer@hozed.org>
Subject: Re: isight
Message-ID: <20030718154838.GE13390@kalmia.hozed.org>
References: <20030717232223.GD13390@kalmia.hozed.org> <1058535224.1479.25.camel@dan>
Mime-Version: 1.0
In-Reply-To: <1058535224.1479.25.camel@dan>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jul 18 08:50:10 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net

On Fri, Jul 18, 2003 at 09:33:45AM -0400, Dan Dennedy wrote:
> On Thu, 2003-07-17 at 19:22, Troy Benjegerdes wrote:
> > I just got ahold of an isight, and I'm trying to see if it will work.
> 
> Yeah, and? It should work. What have you tried? Try libdc1394 example
> programs and Coriander if you have not tried anything yet.
> 
> You *might* run into problems with the combination of a big endian
> architecture and SMP. In particular, I am successfully using
> video1394-based capture (DMA) with libdc1394 on SMP just fine, but
> another user is reporting kernel oops using raw1394-based capture on
> SMP. I believe all of the endian issues have been addressed.
> 
> FYI to others, at work we have been using the iRez StealthFire cameras
> (now distributed by GlobalMedia?). If you are looking for a basic,
> inexpensive 1394 digital camera, then I highly recommend it over the
> OrangeMicro iBot.
> 
> Tony, does the iSight come with any normal base that allows you to just
> set it on top of a desk or generic CRT?

Coriander reports the same thing whether I have it connected or not.
(aka, no device connected)

There is also an indicated light on the isight that comes one when it's
connected to a mac running ichat AV. When I plug it in, the light comes
on for a couple of seconds then turns off.

I've not tried libdc1394 yet.

The iSight comes with 3 different bases.. one for clipping on the top of
a powerbook (althought it may work on other laptops also), and two other
bases which are intended to be adhesive-applied to the top of a regular
monitor (or desk), or the back of a flat-panel monitor.

It does work reasonably well with 'top of a monitor' base just sitting
on a desk with no adhesive.

-- 
--------------------------------------------------------------------------
Troy Benjegerdes                'da hozer'                hozer@drgw.net   

Somone asked my why I work on this free (http://www.fsf.org/philosophy/)
software stuff and not get a real job. Charles Shultz had the best answer:

"Why do musicians compose symphonies and poets write poems? They do it
because life wouldn't have any meaning for them if they didn't. That's why
I draw cartoons. It's my life." -- Charles Shultz



