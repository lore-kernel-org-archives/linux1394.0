Date: Mon, 13 Nov 2006 01:03:05 -0500
From: Bill Fink <billfink@mindspring.com>
Subject: Re: [RFC PATCH] ieee1394: dv1394: schedule for feature removal
Message-Id: <20061113010305.8863d079.billfink@mindspring.com>
In-Reply-To: <4556E887.7050906@s5r6.in-berlin.de>
References: <4551ECE4.2050003@s5r6.in-berlin.de>
	<1163048592.7847.16.camel@pisces.mit.edu>
	<200611092127.25974.dan@dennedy.org>
	<tkrat.fe6766440b4428cf@s5r6.in-berlin.de>
	<tkrat.9b55ae301e031dec@s5r6.in-berlin.de>
	<20061111141533.78f0bf5a.billfink@mindspring.com>
	<45563E5D.7030707@s5r6.in-berlin.de>
	<20061111170556.b1964599.billfink@mindspring.com>
	<20061111171745.5d311b31.billfink@mindspring.com>
	<45565C0C.6010308@s5r6.in-berlin.de>
	<20061111212812.c713faea.billfink@mindspring.com>
	<4556E887.7050906@s5r6.in-berlin.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, David Moore <dcm@mit.edu>, Damien Douxchamps <damien@douxchamps.net>, Dan Dennedy <dan@dennedy.org>

On Sun, 12 Nov 2006, Stefan Richter wrote:

> Bill Fink wrote:
> > On Sun, 12 Nov 2006, Stefan Richter wrote:
> >> OK, so dvgrab could be used as a drop-in replacement, although this
> >> setup adds a few prerequisites to userspace of course.
> > 
> > I didn't follow this logic.  I consider the dvgrab piped into xine
> > a real kludge, even if it worked right.  The direct access of dv1394
> > is much more straightforward, and would most likely support more
> > functionality, now and in the future, such as possibly a DVR
> > capability.
> 
> It is more straight-forward for simple cases, yes. But I can't see how a
> kernel module is more likely to support more functionality than
> userspace utilities and libraries, as far as any functionality is
> concerned which is not directly related to hardware access.

True, as long as someone re-codes all the apps out there to use the
new libraries instead of the existing user interface to the kernel.

> Using dvgrab + libs between kernel and xine means that implementer and
> user have greater freedom to handle setup, protocols and data formats.
> For example, dvgrab has an optional interactive mode, dv1394 of course
> doesn't. When I look at linux1394.org's dv1394 webpage I see a rather
> crude interface via /dev files (which BTW could not be cleanly migrated
> from devfs to udev environments) and /proc files (which were apparently
> dropped in the 2.4--2.6 transition without replacement). With dvgrab,
> you have to worry about file permissions and major:minor numbers only
> for a single /dev file, and you have a manual page for dvgrab's switches
> and so on.

dvgrab is a program.  Using it to pipe input into xine is a very
crude (and from past experience very problematic) interface to use.
It also has a lot more overhead than just accessing dv1394 directly,
and processing live DV streams is very CPU intensive to begin with,
which might explain the problems seen when adding another unnecessary
process and more copying of the data because of the pipe.  For the
DVR case I mentioned, I believe it would also be much more complicated
to integrate such functionality into xine in this case.  From an
oldtime UNIX person who still holds to its early principles of
simplicity and modularity, the file semantics of dv1394 are very
appealing since you can just test or record DV data by something
as simple as:

	cat /dev/dv1394/0 > foo.dv

There are certainly reasons for having more sophisticated user
interfaces, but I don't see any compelling reason for removing
the simple and very useful user interface in the process.

> > Now if someone reworks libffmpeg (if I'm right about that) to use
> > the new rawiso interface, then of course that would be fine.  I am
> > not an expert in that area though so I don't know whether that's a
> > relatively minor mod or a major change.
> 
> AFAIU the role of libffmpeg in this scenario is merely to read a DV
> file. Creating the DV file from a FireWire data stream and (initiating
> this stream) is the job of dv1394 or dvgrab or, if someone was inclined
> to do that, of something tighter integrated into xine like libffmpeg.
> But compared to the latter, the dv1394 setup and more so the dvgrab
> setup is more Unix-like: Use tools that do only one task and do it good,
> and combine them for powerful functionality. And once the pipe of
> commands and their parameters are put in a script or shell alias or GUI
> menu item, it's also user-friendly. (A controversial term.)

As described earlier, I believe the dv1394 interface is more true to
the original UNIX principles.  Use existing capabilities (file semantics
and the cat utility for example) rather than creating some special
purpose dvgrab utility that only handles one type of input.

> >>> P.S.  The last time I tried the pipe of dvgrab to xine trick, it either
> >>>       didn't work at all or the display would freeze after a short
> >>>       while.  Having xine access dv1394 directly worked much better.
> ...
> > That was a while back now with a 2.4.20 kernel I believe.
> 
> Linux 2.4.20 was the first release with the rawiso interface, i.e. that
> was obviously not dvgrab2.

True.

> > If I get some spare cycles I can try it again with
> > the 2.6.15 kernel I'm running now.  But I'm super busy for the next
> > week helping people with Super Computing 06 demos, so most likely I
> > won't be able to try until after that.
> 
> I didn't intend to coerce you into testing duty. Not even by the April
> 2007 deadline I put in the RFC patch. If this date is too early, we can
> set a later date now or delay the removal again when the date
> approached. As I see it, replacement of dv1394 by raw1394 + userspace
> tools and libs _will_ happen eventually. Before then, these tools need
> to be tried, improved if necessary, and we need to document how to do
> things the new way, and what the drawbacks and what the rewards are.
> This process began a while ago but obviously had low momentum.

I'm certainly not against progress, as long as very useful functionality
isn't lost in the process.

> ...
> >> It's just that dv1394 has its price in the maintenance and support
> >> departments.
> ...
> > I agree with your goal, but hopefully this can be done without
> > breaking apps unnecessarily.  Even with the OSS to ALSA evolution.
> > ALSA still provides an OSS emulation interface.
> 
> It looks like the essence of dv1394's interface, i.e. a FireWire data
> stream exposed as a DV file, will be provided by dvgrab.

Existing apps can just open a DV stream like any other file.  I don't
see how what you are proposing is equivalent.  It would definitely
require re-coding the apps to create a pipe and fork another process,
and not having the file semantics might break the apps architectural
models in unforeseen ways.  And as mentioned before the overhead of
using a separate process and a pipe might be a killer performance
wise for the apps, especially for less powerful systems that work
just fine now.

> If what I said isn't sound and feasible then that's because I am a
> outsider to the AV over FireWire domain and have a lot to learn.
> Therefore people like you have _much_ more authority to decide over such
> transitions than I have, and therefore the RFC.

I'm mostly commenting from a user perspective, although I have made
some small contributions to the xine project codebase.

I'm not that familiar with the Linux IEEE1394 kernel code.  Would it
be at all feasible to re-code the dv1394 module to just provide the
existing file semantics while merely making calls to the new rawiso
interface under the covers?  If so it might not be a major additional
maintenance burden then.  Just a thought I happened to have just now.

						-Bill



