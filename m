From: "Mark Knecht" <mknecht@controlnet.com>
Subject: Jack Over 1394
Message-ID: <NDBBLGIKBJENLAMOLFHGOECDBKAB.mknecht@controlnet.com>
MIME-Version: 1.0
In-Reply-To: <1046957619.10131.69.camel@insanity.tek.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Mar  6 13:50:54 2003
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux 1394 Mailing List <linux1394-devel@lists.sourceforge.net>

Hi,
   It struck me today that while a few people here may know about what Bob
Ham and I are trying to do, I'm pretty sure the group as a whole does not,
so let me give just a little bit of an overview. (I don't think I've done
this before, but in case I did this will be short.)

   On the Pro Audio side of the Linux world Alsa (as opposed to the older
OSS, or the emergent MAS) is the current sound server of choice, and within
the Alsa area there is a technology called (affectionately) 'Jack'. Jack is
a real-time means that allows Alsa/Jack applications to be tied together and
send audio to each other. Pretty much all of the emerging Pro Audio oriented
applications are supporting Alsa and Jack. Just a few of the appropriate
URLs:

Alsa: http://www.alsa-project.org/
Jack: http://jackit.sourceforge.net/
Ardour: http://ardour.sourceforge.net/features.html
Rosegarden: http://www.all-day-breakfast.com/rosegarden/
FluidSynth (was iiwusynth): http://www.iiwu.org/iiwusynth/
amSynth: http://amsynthe.sourceforge.net/amSynth/
SSM: http://www.pawfal.org/Software/SSM/

   There are at least 20-30 more applications that I could put here, but
hopefully this is enough to at least look interesting. The main value of
Jack is this ability to connect a large number of applications together to
distribute studio quality audio with known (and small - i.e. <2mS in my
case)) latencies, which is a necessity in this application space.

   With this stack of applications all talking to each other, it's pretty
easy to imagine that a single PC could be completely overwhelmed by this
much compute need, as well as access for PC resources such as disk space and
PCI bandwidth. To that end, I have been imagining a solution to this problem
for a while, which is now at the very beginning of trying to become real.
It's 'Jack Over 1394'.

   The goal here is to be able to allow multiple Linux PCs to be part of a
1394 network which supports the distributed processing of Jack audio and
MIDI events, such that the 'studio' can easily, and cost effectively, move
out of a single PC and into a group machines. When Bob and I get this
working (well, Bob mostly. ;-) I'm the 'organizer'.) we expect to
immediately be able to use one machine for recording audio while another
does MIDI work and a few more operate as synthesizers and effect units.

   The underlying 1394 technology will be IEC61883, Parts 1 & 6, with the
possibilities of some home-grown Linux protocols to boot, all carried over
the 1394 stack that's been developed here over the last few years. Without
you guys this wouldn't have been, and wouldn't in the future be, possible.
So, thanks for all the hard work up until now.

   With that, I've written far more than I intended to, so I'll stop by
asking for your continued support in the future.

Thanks,
Mark

> -----Original Message-----
> From: linux1394-devel-admin@lists.sourceforge.net
> [mailto:linux1394-devel-admin@lists.sourceforge.net]On Behalf Of Bob Ham
> Sent: Thursday, March 06, 2003 5:34 AM
> To: Linux 1394 Mailing List
> Subject: Re: jack driver and the event loop
>
>
> On Thu, 2003-03-06 at 03:20, Bob Ham wrote:
> > I'll have a bash at this tomorrow.
>
> Attached.
>
> --
> Bob Ham <rah@bash.sh>
>





