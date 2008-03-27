Message-ID: <27dd34e60803271554t2981ec0by770436c3a090da04@mail.gmail.com>
Date: Thu, 27 Mar 2008 15:54:17 -0700
From: "Dan Dennedy" <dan@dennedy.org>
Sender: ddennedy@gmail.com
Subject: Re: firecontrol/gscanbus and juju stack
In-Reply-To: <47EBBC21.1010309@s5r6.in-berlin.de>
MIME-Version: 1.0
References: <20080326151015.GA11176@frolo.macqel>
	<20080327091613.GA31500@frolo.macqel>
	<47EB842B.1070100@s5r6.in-berlin.de>
	<200803271014.26489.jwilson@redhat.com>
	<47EBBC21.1010309@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: David Moore <dcm@mit.edu>, linux1394-devel@lists.sourceforge.net, Philippe De Muyter <phdm@localhost>

On Thu, Mar 27, 2008 at 8:24 AM, Stefan Richter
<stefanr@s5r6.in-berlin.de> wrote:
> (Adding Cc: Dan)
>
>
>  Jarod Wilson wrote:
>  > On Thursday 27 March 2008 07:25:31 am Stefan Richter wrote:
>
> >> (Perhaps I should have stopped working on bugs at some point and worked
>  >> on mainline libraw1394 juju support instead, with an eventual official
>  >> release...)
>  >
>  > I might be able to work on it soonish myself. Any thoughts on how best to
>  > tackle the problem?

I just have not felt very motivated. I guess I was also stalling to
see if the stability of firewire and uptake would be rapid enough to
allow distros to cutover completely. But then I saw some were enabling
both subsystems, OHCI 1.0 compatibility, and well, it's a little ugly
and somewhat demoraliziing for me.

>  This is my current opinion:
>
>   - Putting the current juju backend into libraw1394 and release it this
>     way (similar how the libdc1394 folks did it) would be a possible
>     step.  However, this compile-time decision between the stacks is
>     crap.  It's so crappy that we should rather do it right before
>     wrapping it up as an actual release of that code.
>
>   - So, preferably in the first or (if those who do it decide so) in a
>     later release of the juju support code, libraw1394 needs to be able
>     to switch at runtime to the proper ABI.
>
>   - I suggest that the ability to support raw1394 or fw-core or both is
>     not a build option.  Short of patching the sources, the library
>     should only be built to support _both_ stacks.  Users should be
>     able to combine a recent binary package of libraw1394 with any
>     binary package of the kernel, regardless for which stack(s) the
>     latter is configured.

yeah, it really won't be that hard

>   - It's reasonable to assume that the user does not switch the driver
>     stack during the runtime of his application program.

definitely

>   - How to detect which stack is active?  If only raw1394 and its lower
>     level companions are running, /dev/raw1394 exists, /dev/fw* don't.
>     If only fw-core and -ohci are running, /dev/fw* exist but
>     /dev/raw1394 doesn't

I was thinking along this line as well.

>   - Do we want to cover the case that modules of both stacks are loaded?

I think we are stuck with it.

>     This may quickly happen if both stacks are installed and not all
>     modules of one of the stacks are blacklisted.  The case that fw-core
>     is running but fw-ohci is not (or is at least not bound to the
>     controller(s)) is easy to detect:  Then only /dev/raw1394 exists but
>     /dev/fw* don't.
>     The other way around is also not too difficult to detect:  /dev/fw*
>     exist (and /dev/raw1394 exists too but won't present you any host
>     port).

Is there something that governs the priority of firewire-ohci vs. ohci1394?

>   - Silly border case:  Both stacks are present but no actual host is
>     there (e.g. CardBus controller card was ejected).  Then /dev/fw*
>     don't exist, but /dev/raw1394 does, but doesn't give any host port.
>     Let's ignore this case.

This is the situation today anyways with 1394 loaded and no hardware.

>   - Even sillier border case:  A program opened a /dev/fw* and keeps it
>     open long after the respective device went away.  User switches
>     stacks.  The left-over /dev/fw* is stale while /dev/raw1394 becomes
>     functional.  (Well, currently most libraw1394 clients seem to crash
>     if the devices go away...)
>     Let's ignore this case either.

agreed, please!

>  So it looks like raw1394_new_handle() and raw1394_new_handle_on_port()
>  should first check if any /dev/fw* exists.  If yes, keep working with
>  the juju backend.  If no, proceed to work with the linux1394 backend.
>
>  I haven't looked at how the current juju backend deals with /dev/fw*
>  coming and going due to hotplugs.  I hear that the inotify facility is
>  used.  This hotplug business may or may not influence how the initial
>  detection of the used stack is going to be implemented.
>
>  To use the proper backend in all other subsequent calls, either do a
>  simple if/else everywhere based on a flag in the client context, or set
>  up a bundle of function pointers in the client context.  Since nobody
>  plans on supporting more backends than those two, the if/else solution
>  seems more appropriate.
>

I was going to use function pointers in my prior planning, but I agree
with your reasoning.

Well, I am going to use some company time to work on this beginning
now since we have been using libraw1394 quite a bit. I did today with
that patch, wherein I was able to exercise some git-svn work I had
started in the fall. I have a git tree at
git://dennedy.org/libraw1394.git that is cloned from the
svn.linux1394.org trunk. I used my git repo today to apply the patch,
push it to dennedy.org, and then git-svn commit to svn.linux1394.org.

+-DRD-+



