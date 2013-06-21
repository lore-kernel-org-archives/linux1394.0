Date: Fri, 21 Jun 2013 08:30:53 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [libdc] Fwd: libdc1394 and ladybug3
Message-ID: <20130621083053.638adc2b@stein>
In-Reply-To: <20130621082040.2ea765f7@stein>
References: <CAMpL_JFUVFuMgkhgo2kjfRgUbM64F+Bd38jcpdNDPZaaiB0QFw@mail.gmail.com>
	<CAMpL_JGe85KEsJi7vSJLJN3-mTmU8u7SMZNMMEOtKzZHFqEu9w@mail.gmail.com>
	<20130615103958.38e6eaa5@stein>
	<CAMpL_JGkMZXAoZSPv8FJZV09tyD=2o+yd1Dq_xVsu_48+Sk-Gg@mail.gmail.com>
	<CAE7CMYqAyo2H9==H9D-cMxnhOW3Wdg2njwAVeu==vE9gssc4Fw@mail.gmail.com>
	<CAMpL_JGbQDaz01hvyYCzXfPZOjwAfVY+UBUty2gMhCVbtbXjyg@mail.gmail.com>
	<CAMpL_JFXoEY-pw7XDjBkTTM-RO6g80+P1SQUK6yXXHaoCCTACA@mail.gmail.com>
	<CAE7CMYqw74sKCpDAqFbB=NNCsXTArFcF0XJUN_hJqRhGuxLjMg@mail.gmail.com>
	<20130621082040.2ea765f7@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: linux1394-devel@lists.sf.net
Cc: Bosch <jep250@gmail.com>, david.moore@gmail.com, libdc1394-devel@lists.sourceforge.net, Josep

On Jun 21 Stefan Richter wrote:
> On Jun 18 Josep Bosch wrote:
> > > But in my new ubuntu distro 12.04 that is using the new juju stack, if
> > > I set a package size of 9792 the images are totally black or black
> > > with some horizontal gray stripes... If I set 8160bpp, then I can get
> > > some good frames, but some are totally black and most of them are
> > > repeated in the time...
[...whereas video1394 works...]
> I think this narrows down the possibilities of problem causes to one of
> the following, or to an unfortunate combination of the following:
> 
>   a) The controller's IR DMA unit copes well when programmed by video1394
>      which AFAIR uses buffer-fill mode, but perhaps has a hardware bug
>      when programmed by firewire-ohci which uses packet-per-buffer mode
>      (in a special way even which involves at least two buffers for each
>      packet).  If such a hardware bug exists, it would obviously be one
>      which is specific to large packets == large 1394 bandwidth usage.
> 
>   b) Maybe firewire-ohci has got a bug WRT packets that require buffers
>      larger than 3x 4096 in total (with headers).

I meant to write:  larger than 2x 4096 bytes i.e. larger than 2 pages
(The separate header buffer for putting aside the packet header involves
another page though AFAIU.)

>   c) Maybe libdc1394's juju backend has got a bug.  Not sure how simple or
>      complex the IR DMA buffer handling code in libdc1394 is; maybe it's
>      simple enough that a libdc1394 developer can eliminate this
>      possibility a priori.
-- 
Stefan Richter
-=====-===-= -==- =-=-=
http://arcgraph.de/sr/

