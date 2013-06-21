Date: Fri, 21 Jun 2013 08:20:40 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [libdc] Fwd: libdc1394 and ladybug3
Message-ID: <20130621082040.2ea765f7@stein>
In-Reply-To: <CAE7CMYqw74sKCpDAqFbB=NNCsXTArFcF0XJUN_hJqRhGuxLjMg@mail.gmail.com>
References: <CAMpL_JFUVFuMgkhgo2kjfRgUbM64F+Bd38jcpdNDPZaaiB0QFw@mail.gmail.com>
	<CAMpL_JGe85KEsJi7vSJLJN3-mTmU8u7SMZNMMEOtKzZHFqEu9w@mail.gmail.com>
	<20130615103958.38e6eaa5@stein>
	<CAMpL_JGkMZXAoZSPv8FJZV09tyD=2o+yd1Dq_xVsu_48+Sk-Gg@mail.gmail.com>
	<CAE7CMYqAyo2H9==H9D-cMxnhOW3Wdg2njwAVeu==vE9gssc4Fw@mail.gmail.com>
	<CAMpL_JGbQDaz01hvyYCzXfPZOjwAfVY+UBUty2gMhCVbtbXjyg@mail.gmail.com>
	<CAMpL_JFXoEY-pw7XDjBkTTM-RO6g80+P1SQUK6yXXHaoCCTACA@mail.gmail.com>
	<CAE7CMYqw74sKCpDAqFbB=NNCsXTArFcF0XJUN_hJqRhGuxLjMg@mail.gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: libdc1394-devel <libdc1394-devel@lists.sourceforge.net>
Cc: david.moore@gmail.com, linux1394-devel@lists.sf.net

Adding Cc: linux1394-devel.

Thread archive:
http://sourceforge.net/mailarchive/forum.php?thread_name=CAMpL_JGe85KEsJi7vSJLJN3-mTmU8u7SMZNMMEOtKzZHFqEu9w%40mail.gmail.com&forum_name=libdc1394-devel
(sf.net's list archives are useless.  There have been several
more messages in this thread.)

On Jun 19 David Moore wrote at libdc1394-devel:
> On Wed, Jun 19, 2013 at 8:16 AM, Josep Bosch <jep250@gmail.com> wrote:
> 
> > As I didn't manage to solve this, I checked Flycapture2, the PointGrey
> > Software for all their cameras, and I could see the same behaviour (black
> > frames at the beginning, then repeated ones...).
> > As Flycapture is not using libdc1394, would that mean that it is something
> > related with a lower level (firewire drivers) rather than with libdc1394??
> >
> 
> It's possible, but I have no inside knowledge.
> 
> I suspect libdc1394 had juju support before Flycapture2 did, so it's
> possible Flycapture2 is based on the juju parts of libdc1394 code and would
> inherit any bugs. It's also possible that this is a quirk with your
> firewire host controller. I imagine the ladybug3 stretches the bandwidth
> capabilities of the card.
> 
> Anyways, if you are able to really dig into the libdc1394 source code to
> help us debug this, it would be really helpful.  If you are able to isolate
> it to a kernel or hardware problem, that would be helpful as well.

On Jun 18 Josep Bosch wrote:
> > I checked the same programs in the same machine with an older ubuntu
> > distribution (10.04 with kernel 2.6) that is using the old stack for
> > firewire (ohci1394, raw1394, video1394, etc) and it's working fine! At
> > 9792 bpp and 800mb. I checked out and in here the frames_behind
> > variable works fine as well.

Nice.  So we do know that your controller + video1394's IR DMA +
libdc1394's video1394 backend + your software do actually work for such
large packets.  (Which is somewhat surprising, given the age of
video1394's code.)

> > But in my new ubuntu distro 12.04 that is using the new juju stack, if
> > I set a package size of 9792 the images are totally black or black
> > with some horizontal gray stripes... If I set 8160bpp, then I can get
> > some good frames, but some are totally black and most of them are
> > repeated in the time... It seems like the program doesn't wait for a
> > new frame but takes whatever is in the DMA buffer, and the
> > frames_behind parameter is always 0...

I think this narrows down the possibilities of problem causes to one of
the following, or to an unfortunate combination of the following:

  a) The controller's IR DMA unit copes well when programmed by video1394
     which AFAIR uses buffer-fill mode, but perhaps has a hardware bug
     when programmed by firewire-ohci which uses packet-per-buffer mode
     (in a special way even which involves at least two buffers for each
     packet).  If such a hardware bug exists, it would obviously be one
     which is specific to large packets == large 1394 bandwidth usage.

  b) Maybe firewire-ohci has got a bug WRT packets that require buffers
     larger than 3x 4096 in total (with headers).

  c) Maybe libdc1394's juju backend has got a bug.  Not sure how simple or
     complex the IR DMA buffer handling code in libdc1394 is; maybe it's
     simple enough that a libdc1394 developer can eliminate this
     possibility a priori.

> > So... Do you think there is a good way to solve this, or should I start
> > thinking about downgrading to ubuntu 12.04 or trying to install the old
> > stack in ubuntu 12.04?

Not sure yet.
-- 
Stefan Richter
-=====-===-= -==- =-=-=
http://arcgraph.de/sr/

