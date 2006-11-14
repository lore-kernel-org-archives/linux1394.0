From: Dan Dennedy <dan@dennedy.org>
Subject: Re: [RFC PATCH] ieee1394: dv1394: schedule for feature removal
Date: Tue, 14 Nov 2006 01:34:49 -0700
References: <4551ECE4.2050003@s5r6.in-berlin.de>
	<4556E887.7050906@s5r6.in-berlin.de>
	<20061113010305.8863d079.billfink@mindspring.com>
In-Reply-To: <20061113010305.8863d079.billfink@mindspring.com>
MIME-Version: 1.0
Message-Id: <200611140034.50234.dan@dennedy.org>
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Bill Fink <billfink@mindspring.com>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

On Sunday 12 November 2006 22:03, Bill Fink wrote:
> On Sun, 12 Nov 2006, Stefan Richter wrote:
> > Bill Fink wrote:
> > > On Sun, 12 Nov 2006, Stefan Richter wrote:
> >
> > It is more straight-forward for simple cases, yes. But I can't see how a
> > kernel module is more likely to support more functionality than
> > userspace utilities and libraries, as far as any functionality is
> > concerned which is not directly related to hardware access.
>
> True, as long as someone re-codes all the apps out there to use the
> new libraries instead of the existing user interface to the kernel.

Most apps have been converted including dvgrab, kino, cinelerra (at least 
community port), and I think gstreamer. The notable exceptions to this are 
ffmpeg and xine, which support only dv1394.

> dvgrab is a program.  Using it to pipe input into xine is a very
> crude (and from past experience very problematic) interface to use.

When I did some heavy work on dvgrab adding the interactive mode and rawdv 
pipe output (2003), it was specifically developed to be piped into xine for a 
commercial application (now open source): plutohome.com. It worked well at 
the time on a variety of machines.

> It also has a lot more overhead than just accessing dv1394 directly,

But this is true. DV is very heavy I/O on a pipe especially in a realtime 
playback situation.

> and processing live DV streams is very CPU intensive to begin with,
> which might explain the problems seen when adding another unnecessary
> process and more copying of the data because of the pipe.  For the
> DVR case I mentioned, I believe it would also be much more complicated
> to integrate such functionality into xine in this case.  From an
> oldtime UNIX person who still holds to its early principles of
> simplicity and modularity, the file semantics of dv1394 are very
> appealing since you can just test or record DV data by something
> as simple as:
>
> 	cat /dev/dv1394/0 > foo.dv
>
> There are certainly reasons for having more sophisticated user
> interfaces, but I don't see any compelling reason for removing
> the simple and very useful user interface in the process.

good point. I suppose being one of the dv1394 developers, there are advanced 
capabilities of dv1394 that are no longer as obvious or difficult to setup 
after the 2.6 changes. Sometimes, I see that as a bigger loss than it 
actually is. Then, as a side issue, when trying to support users dv1394, 
there are major usability problems due to the convention of numbers in the 
device filenames and their weak mapping to physical connectors. These factors 
have also contributed to the devaluing of dv1394. 

> > > Now if someone reworks libffmpeg (if I'm right about that) to use
> > > the new rawiso interface, then of course that would be fine.  I am
> > > not an expert in that area though so I don't know whether that's a
> > > relatively minor mod or a major change.
> >
> > AFAIU the role of libffmpeg in this scenario is merely to read a DV
> > file. Creating the DV file from a FireWire data stream and (initiating

actually, ffmpeg/libavformat has direct support for dv1394 including usage of 
mmap.

> > this stream) is the job of dv1394 or dvgrab or, if someone was inclined
> > to do that, of something tighter integrated into xine like libffmpeg.
> > But compared to the latter, the dv1394 setup and more so the dvgrab
> > setup is more Unix-like: Use tools that do only one task and do it good,
> > and combine them for powerful functionality. And once the pipe of
> > commands and their parameters are put in a script or shell alias or GUI
> > menu item, it's also user-friendly. (A controversial term.)
>
> As described earlier, I believe the dv1394 interface is more true to
> the original UNIX principles.  Use existing capabilities (file semantics
> and the cat utility for example) rather than creating some special

"original UNIX principles" is not always clear because both reading device 
files for data and using pipes qualify. However, dv1394 is not such a great 
implementation that connects 1394 concepts to the unix design. For example, a 
dv1394 device file maps to a particular bus, but with more than one interface 
in the system, it is not at all clear to a user to which interface or 
connectors "0" refers. If we were to instead create a separate dv1394 device 
file for each connected DV device using its vendor name or guid, then it does 
not suggest a broadcast mode, which is actually the most familar form of DV 
transmission.

> purpose dvgrab utility that only handles one type of input.

Actually, I just received a patch to add support for MPEG2-TS, which is also 
supported by libiec61883. The most popular applications are HDV and various 
settop boxes.

> > I didn't intend to coerce you into testing duty. Not even by the April
> > 2007 deadline I put in the RFC patch. If this date is too early, we can
> > set a later date now or delay the removal again when the date
> > approached. As I see it, replacement of dv1394 by raw1394 + userspace
> > tools and libs _will_ happen eventually. Before then, these tools need
> > to be tried, improved if necessary, and we need to document how to do
> > things the new way, and what the drawbacks and what the rewards are.
> > This process began a while ago but obviously had low momentum.
>
> I'm certainly not against progress, as long as very useful functionality
> isn't lost in the process.

and it really isn't. In this case, it's a matter of breaking xine, ffmpeg, and 
other apps using ffmpeg's dv1394 capability. This is not an overnight 
process, and the patch here is to announce an intention. Outside updating the 
most active projects, the deadline can slip, or someone could update dv1394.

> > >> It's just that dv1394 has its price in the maintenance and support
> > >> departments.
> >
> > > I agree with your goal, but hopefully this can be done without
> > > breaking apps unnecessarily.  Even with the OSS to ALSA evolution.
> > > ALSA still provides an OSS emulation interface.

this is also a good point, but this breakage has much less impact, and 
maintenance resources are very limited (aren't they always?)

> > If what I said isn't sound and feasible then that's because I am a
> > outsider to the AV over FireWire domain and have a lot to learn.
> > Therefore people like you have _much_ more authority to decide over such
> > transitions than I have, and therefore the RFC.
>
> I'm mostly commenting from a user perspective, although I have made
> some small contributions to the xine project codebase.
>
> I'm not that familiar with the Linux IEEE1394 kernel code.  Would it
> be at all feasible to re-code the dv1394 module to just provide the
> existing file semantics while merely making calls to the new rawiso
> interface under the covers?  If so it might not be a major additional

yes, in which case, the feature removal schedule would be dropped, but the 
longer this code remains in its current state, the more it 
becomes "deadwood." Eventually, nature will take its course. If dv1394 is 
enough of a nuisance to the user and app developers due to lack of 
maintenance and instability, they will move on, and it will be removed from 
the kernel. Or, some developer becomes annoyed enough to update the code to 
make it use newer architecture.

I think the question is... is dv1394 enough of a nuisance at the moment to 
warrant this patch? I suppose if it's working good enough now and not 
requiring much maintenance by the linux kernel and 1394 teams, we should just 
leave it as is. Maybe we are too eager to cleanup.

The last time I used it on kernel 2.6.17,7, it worked fine in its basic 
capability.
Stefan, are you annoyed by it? 
I am only annoyed by it from an application support perspective and that is 
slowly going away.



