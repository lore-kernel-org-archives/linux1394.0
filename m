Subject: RE: Do I have an IRM problem?
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <LCEIIHMNDMMNBIKJGOEKEEEFDKAA.mattp@lsil.com>
References: <LCEIIHMNDMMNBIKJGOEKEEEFDKAA.mattp@lsil.com>
Message-Id: <1050698839.7574.2633.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Apr 18 13:48:07 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Matt Pujol <mattp@lsil.com>
Cc: Travis Griggs <tgriggs@keyww.com>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

If the embedded device sends out a selfid packet with the contender bit
and is the root node, then it is assigned the role of IRM.  If that
embedded device is not truly IRM capable, then it should not set the
contender bit.  Without knowing more about Travis's system, I cannot say
which is the case.

Besides, indication of cycle master capability is in the bus info block
of a given node and the IRM does not need to be the root node.  If the
CMC bit is set in the root node's bus info block and it really doesn't
send cycle start packets then that node is not following the 1394 spec.


On Fri, 2003-04-18 at 13:12, Matt Pujol wrote:
> Doesn't setting the Contender bit merely state that a node is a contender, I
> don't think it actually makes it a contender without the intervention of an
> IRM or bus manager enabled node?  Does the ohci1394 driver understand how to
> deal with IRM contenders and bus manager capable nodes and set the root
> holdoff bit of the most appropriate node?  All this should already be a part
> of the driver for this kind of thing to behave as per the standard.
> 
> /***********************
> Matt Pujol
> CoreWare Product Marketing
> USB and 1394 CoreWare Technologies
> Consumer Custom Solutions Division
> 
> LSI Logic
> 2001 Danfield Court
> Fort Collins, Co 80525
> 970-206-5816
> 970-206-5116 fax
> matt.pujol@lsil.com
> ***********************/
> 
> -----Original Message-----
> From: linux1394-devel-admin@lists.sourceforge.net
> [mailto:linux1394-devel-admin@lists.sourceforge.net]On Behalf Of Steve
> Kinneberg
> Sent: Friday, April 18, 2003 10:28 AM
> To: Travis Griggs
> Cc: Linux1394dev
> Subject: Re: Do I have an IRM problem?
> 
> 
> This is only speculation, but is sounds like your embedded device is
> becoming the root node but doesn't send out cycle start packets.  If
> this is in fact the case, then your embedded device is also advertising
> that it is an IRM contender and the valid bit is being set in the
> broadcast register.
> 
> I second Dan's suggestion to run gscanbus on your Linux box when you're
> in the condition of no data being transmitted.  While running gscanbus,
> try reading the broadcast channel on the embedded device node (address
> 0xfffff0000234).  If it comes back all F's, then that's a problem.  If
> your embedded device is not IRM capable then reading this register
> should return either and address error or the value of all 0's.
> 
> Another thing to look at is the dmesg output and the
> /proc/bus/ieee1394/devices file.  The devices file should tell you what
> capabilities the embedded device node has.
> 
> Hope that helps.
> 
> On Thu, 2003-04-17 at 22:57, Travis Griggs wrote:
> > I know really only vaguely what this IRM stuff means. I do know that I
> > do isochronous communications a bit. And I have had good success in
> > making multiple Linux CPUs, sometimes with multiple cards per, talking
> > with each other on lots of channels. But lately, I've started
> > integrating with some embedded 1394 devices and today I saw some weird
> > things.
> >
> > These embedded devices are FPGA programmed and use a datamover device to
> > integrate with a 1394 chip. One of them acts as a receiver, while a full
> > fledged P4 running linux spews data at it. I've done all kinds of
> > simulations, using a 2nd full CPU to simulate the recieving end. It's
> > been working fine. But I could not get the linux box to talk to this
> > device. It would drain one buffer worth of DMA, and then halt at the
> > second loop iterate. I've got the reset code in their wich responds to
> > cables being hot swapped. As soon as I removed the cable, the linux box
> > would begin to report that it was spewing data (basically it was a
> > single node bus unto itself). Plug the device back in and it would stop.
> > What was weirder, is that it didn't matter what channels I was trying to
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
> >
> > --
> > Travis Griggs
> > Key Technology
> > One Man's Pink Plane is Another Man's Blue Plane
> >
> >
> >
> > -------------------------------------------------------
> > This sf.net email is sponsored by:ThinkGeek
> > Welcome to geek heaven.
> > http://thinkgeek.com/sf
> > _______________________________________________
> > mailing list linux1394-devel@lists.sourceforge.net
> > https://lists.sourceforge.net/lists/listinfo/linux1394-devel
> --
> Steve Kinneberg
> ACM Systems
> 3034 Gold Canal Drive
> Rancho Cordova, CA  95670
> Phone: (916) 463-7987
> Email: kinnebergsteve@acmsystems.com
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
> 
-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve@acmsystems.com




