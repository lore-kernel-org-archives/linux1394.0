Subject: Re: SBP-2 Protocol Testing
From: Sean Bruno <sean.bruno@dsl-only.net>
In-Reply-To: <47B74937.3030906@s5r6.in-berlin.de>
References: <1203189787.8658.4.camel@home-desk>
	<47B73EFD.5070508@s5r6.in-berlin.de>
	<1203192425.8658.9.camel@home-desk>
	<47B74937.3030906@s5r6.in-berlin.de>
Date: Mon, 18 Feb 2008 09:34:14 -0800
Message-Id: <1203356054.8658.43.camel@home-desk>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net


On Sat, 2008-02-16 at 21:36 +0100, Stefan Richter wrote:
> Sean Bruno wrote:
> > Hmm...Ok then, it sounds like kernel-space it is.  Maybe a "#define
> > SBP-2-analyzer" in the sbp-2 initiator?  
> 
> Sure, why not.  Or, if you are more comfortable with that, a copy of one
> of the two drivers which you then modify.  The two drivers don't have
> interactive user interfaces for you to e.g. inject management requests
> though, but maybe you can borrow code from somewhere else which uses
> writable sysfs attributes or more sophisticated interfaces.  I suggest
> you have a look at which of sbp2 and fw-sbp2 look less messy to you and
> start hacking on that.  If you get stuck while figuring out how to do
> something in the kernel, just post your code for brainstorming.
> Cross-posting to LKML might be a good idea then.  (No need to subscribe
> there, you will be CCed in replies.)
> 
> On top of that kernel part, add a SCSI test environment in userspace
> built upon the the sg_utils for example.  Lots of firmware bugs are
> actually located at levels above the transport protocol.  Send a
> sequence of commands that Windows normally doesn't send and certain
> targets go belly-up.  Ask for mode pages and look if you get valid data.
> And so on.
> 
> > FreeBSD uses CAM for all of it's SCSI-ish stuff.  So, most of the SCSI
> > messaging is abstracted away from the targets and initiator code.
> > 
> > The SCSI targets are required to do the appropriate SAM-2/3 responses
> > and actions, but the actual send/recieve of most messaging is just
> > handled.  Kind of nice actually.
> 
> Sounds similar to Linux since stgt is available, minus the SCSI Parallel
> Interconnect leftover cruft in Linux' SCSI core perhaps...

So, I'd like to go out and purchase a fairly stable Firewire external
drive/enclosure that support all or most of SBP-2 for my initial
testing.  

Any recommendations?

Sean




