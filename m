Subject: Re: isight
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20030717232223.GD13390@kalmia.hozed.org>
References: <20030717232223.GD13390@kalmia.hozed.org>
Message-Id: <1058535224.1479.25.camel@dan>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jul 18 06:35:20 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Troy Benjegerdes <hozer@hozed.org>
Cc: linux1394-devel@lists.sourceforge.net

On Thu, 2003-07-17 at 19:22, Troy Benjegerdes wrote:
> I just got ahold of an isight, and I'm trying to see if it will work.

Yeah, and? It should work. What have you tried? Try libdc1394 example
programs and Coriander if you have not tried anything yet.

You *might* run into problems with the combination of a big endian
architecture and SMP. In particular, I am successfully using
video1394-based capture (DMA) with libdc1394 on SMP just fine, but
another user is reporting kernel oops using raw1394-based capture on
SMP. I believe all of the endian issues have been addressed.

FYI to others, at work we have been using the iRez StealthFire cameras
(now distributed by GlobalMedia?). If you are looking for a basic,
inexpensive 1394 digital camera, then I highly recommend it over the
OrangeMicro iBot.

Tony, does the iSight come with any normal base that allows you to just
set it on top of a desk or generic CRT?





