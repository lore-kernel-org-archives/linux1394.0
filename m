From: "Kurt Konolige" <konolige@AI.SRI.COM>
Subject: RE: Do I have an IRM problem?
Message-ID: <002c01c305cd$a582c070$2b416b82@ai.sri.com>
MIME-Version: 1.0
In-Reply-To: <1050675534.16701.23.camel@localhost>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Apr 18 10:12:07 2003
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>, Travis Griggs <tgriggs@keyww.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Dan, I had submitted a patch that checked whether root was cycle master, and
issued an appropriate bus reset if not.  That's what changed the behavior of
ohci1394, I believe, and it also worked well for me.  I'm not sure if that
change has been dropped or modified; recently I saw some activity around
this point.

CHeers --Kurt

> -----Original Message-----
> From: linux1394-devel-admin@lists.sourceforge.net
> [mailto:linux1394-devel-admin@lists.sourceforge.net]On Behalf Of Dan
> Dennedy
> Sent: Friday, April 18, 2003 7:19 AM
> To: Travis Griggs
> Cc: Linux1394-Devel
> Subject: Re: Do I have an IRM problem?
>
>
> This sounds very much like an IRM problem. The root node must be cycle
> master. gscanbus is very nice at showing topology, issuing resets, and
> seeing the topology change.
>
> I have noticed that at some point last year, ohci1394 was improved in
> how it establishes itself as root during bus reset and the module param
> attempt_root went away. This was working good for me. Recently, I have
> been having problems with my digital camera working automatically
> because quite often a non-cycle master capable node is becoming root. I
> also see the ohci1394 attempt_root module parameter is back. (Or did it
> never leave? Me gets confused keeping track of changes.) Try using
> attempt_root=1.
>
> Steve Kinnenberg just sent a patch to the list that affects this under
> the "2.5.67-mm3: Bad: scheduling while atomic" thread. However, I
> believe it affects trunk/kernel 2.5.x only.
>
>
> On Fri, 2003-04-18 at 01:57, Travis Griggs wrote:
> > I know really only vaguely what this IRM stuff means. I do know that I
> > do isochronous communications a bit. And I have had good success in
> > making multiple Linux CPUs, sometimes with multiple cards per, talking
> > with each other on lots of channels. But lately, I've started
> > integrating with some embedded 1394 devices and today I saw some weird
> > things.
> >
> > These embedded devices are FPGA programmed and use a datamover
> device to
> > integrate with a 1394 chip. One of them acts as a receiver,
> while a full
> > fledged P4 running linux spews data at it. I've done all kinds of
> > simulations, using a 2nd full CPU to simulate the recieving end. It's
> > been working fine. But I could not get the linux box to talk to this
> > device. It would drain one buffer worth of DMA, and then halt at the
> > second loop iterate. I've got the reset code in their wich responds to
> > cables being hot swapped. As soon as I removed the cable, the linux box
> > would begin to report that it was spewing data (basically it was a
> > single node bus unto itself). Plug the device back in and it
> would stop.
> > What was weirder, is that it didn't matter what channels I was
> trying to
> > write on, even if it didn't match that of the supposed recieving side,
> > it would just stop going through cycles. Then I plugged it into the
> > simulated receiver and it would fire right up and succeed in sending.
> > Went back and forth a couple of times. The embedded device has some
> > led's that let me know if its seeing anything, and it wasn't.
> >
> > Then, I tried something different, I plugged both reception nodes (real
> > and linux simulation in), and then it kept going. Moreover, the led's
> > started flickering showing the embedded card was now getting data. It
> > was like it needed the simulator on the bus to "prime the pump." What
> > was even weirder, was that I continued playing with (un)plugging
> > connections, and somewhere in there, the linux emitter to embedded
> > reciever, without the linux simulator on the bus, kept working. It was
> > like the responsibility of keeping the bus cycles going had moved from
> > the simulator to the sender. I know the sparkies (electronics hardware
> > guys) doing the embedded board design, have said that their devices
> > won't do any of the "higher level" bus management facilities, and that
> > the linux box will have to assume those. But its kind of unclear to us
> > just which parts of those higher level manager facilities we need to
> > assure are in place. Does this sound like an IRM issue? Or something
> > else? TIA.
> >
> > Oh yeah, I'm using kernel 2.4.19 with a libraw version that was about
> > 102 I think.
>
>
>
> -------------------------------------------------------
> This sf.net email is sponsored by:ThinkGeek
> Welcome to geek heaven.
> http://thinkgeek.com/sf
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel




