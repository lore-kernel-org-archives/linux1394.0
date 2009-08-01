From: Jonathan Woithe <jwoithe@localhost>
Message-Id: <200908011205.n71C5x3s010668@mercury.physics.adelaide.edu.au>
Subject: Re: nosy with PCILynx (not v2)
Date: Sat, 1 Aug 2009 21:35:59 +0930 (CST)
In-Reply-To: <mailman.736476.1249124739.17894.linux1394-devel@lists.sourceforge.net>
	from "linux1394-devel-request@lists.sourceforge.net" at Aug 01,
	2009 11:05:39 AM
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Jonathan Woithe <jwoithe@localhost>

Hi Olivier

> I have just bought an old PCILynx device for using with nosy. It's a
> Solectron brand one with a chipset TSB12LV21APGF (so a TSB12LV21A I
> think?), not a TSB12LV21B.  I got some issue with scanning. When I put
> this card between a host computer (Windows OS) and my firewire camcorder,
> I can grab a lot of traffic (Read/Write request/response).

Ok, that seems to be behaving as expected.  Furthermore, as far as nosy is
concerned I'm not sure there's a whole lot of difference between the PCILynx
and the PCILynx v2.  However, I haven't compared the datasheets in a whole
lot of detail though and I could be missing something.

That said, the fact that you're seeing packets tends to suggest that things
are working.

> When I replace my cam with a firewire sound device, there are Read
> resquests but no response. The traffic seems to be blocked and the Windows
> driver doesn't detect the device.  I was wondering if this is due to the
> chipset? Has anyone got success with one of these?

To make any specific comments I'm going to need a bit more information.

 1) Which firewire audio device are you using?

 2) What kernel version are you running?

 3) Which nosy version are you using?

 4) How exactly have you got the firewire bus wired?

In regard to 4, the most reliable topography to use is as follows:

  Audio device ------- PCILynx ------- Other PC

That is, you use two ports on the PCILynx card - one does to your audio
device while the other goes to the other PC (from your email I *think* this
is what you've done, but it pays to make sure).  I have personally used this
setup with a few different firewire audio devices with great success in
connection with my work on FFADO (www.ffado.org).  Admittedly this was with
a "v2" PCILynx but I doubt there's anything about the original version which
would stop this working.

The fact that your PCILynx setup works with your camcorder suggests to me
that the basic setup is ok.  I can't see any immediate reason why things
would stop working when you have an audio device plugged in instead.  Maybe
the device is expecting bus power and isn't getting it, or something else
even more obscure.  Hopefully with the additional information requested we
can work through the possibilities and get things working for you.

Since this topic is a little off-topic for the ieee1394 list you might like
to follow up with me privately on this.

Regards
  jonathan

PS: depending on what audio device you have, the FFADO project may already
support it.  Have you had a look at www.ffado.org?



