Subject: Re: Prepare for the worst...API breakage coming
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20030208074152.GC704@phunnypharm.org>
References: <20030208074152.GC704@phunnypharm.org>
Message-Id: <1044723976.769.25.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Feb  8 09:19:04 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

Does this affect linux-2.4 branch as well as trunk?

BTW, I tried applying the PCI DMA diffs to video1394 from trunk to 2.4
branch and video1394 oopsed on load. I did not do any further analysis.


On Sat, 2003-02-08 at 02:41, Ben Collins wrote:
> I've spent quite a bit of time getting all this done. I hinted toward
> this last week, and not it is upon us. Video1394 and DV1394 are getting
> API breaking ioctl changes, aswell as raw1394 on trunk (rawiso ioctl's).
> 
> It's not my fault. That's what happens when you use non-standard ioctl's
> bases (heck, not even using _IO, _IOR, _IOW, _IOWR). Admtp is spared
> because it was using a non-allocated ioctl base to being with, so I
> am going to attempt to allocate that block and leave it alone.
> 
> I am currently writing ioctl32 conversions for some of the non-standard
> ones, and apply it to sparc under 2.4, and the make use of the
> register_ioctl32 calls under 2.5 for the same purpose.
> 
> I am centralizing all the ioctl's in an ieee1394-ioctl.h header to make
> it easy to access. I am trying a patched libdc1394 with video1394
> (backported PCI DMA routines for 2.4 aswell). Once I commit this,
> everyone can catch up. I want to make sure Linus and Marcelo approve the
> ioctl base I have first.




