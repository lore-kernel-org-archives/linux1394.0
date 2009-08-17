From: Jonathan Woithe <jwoithe@localhost>
Message-Id: <200908170049.n7H0nKlw000350@turbo.physics.adelaide.edu.au>
Subject: Re: Re: nosy with PCILynx (not v2)
Date: Mon, 17 Aug 2009 10:19:20 +0930 (CST)
In-Reply-To: <mailman.781919.1250419229.21038.linux1394-devel@lists.sourceforge.net>
	from "linux1394-devel-request@lists.sourceforge.net" at Aug 16,
	2009 10:40:29 AM
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: pieterp@joow.be, Jonathan Woithe <jwoithe@localhost>

Hi Olivier

> > I have just bought an old PCILynx device for using with nosy.
> > It's a Solectron brand one with a chipset TSB12LV21APGF (so a TSB12LV21A 
> > I think?), not a TSB12LV21B.
> > I got some issue with scanning. When I put this card between a host 
> > computer (Windows OS) and my firewire camcorder, I can grab a lot of 
> > traffic (Read/Write request/response).
> > When I replace my cam with a firewire sound device, there are Read 
> > resquests but no response. The traffic seems to be blocked and the 
> > Windows driver doesn't detect the device.
> 
> You should check the PHY chip on your board, and see if it is one that 
> can do S400. Some audio devices don't work with < S400, even for async 
> traffic.

That's a good point - I didn't think of that possibility.

> I have a PCILynx card too that I cannot use for nosy-ing specific audio 
> devices because the PHY can only do S200, and the audio cards won't work 
> with anything less than S400.

Some will try, but there's insufficient bus bandwidth for the iso traffic so
things just die unceremoniously.

> I will check this soon. I will try other "quality" cables too and if it
> comes from the board, perhaps a IOI-1394TT would be Ok.

For what it's worth I use an IOI-1394TT without any hassles at all, and know
several other people who have also successfully used it.

> As far as I can remember, the card worked at S100 and S200 with this
> configuration: Audio -- OHCI (linux) -- OHCI (Windows) where OHCI driver
> was set to S100 or S200, thanks to Stefan advice.

Yeah, that's true now you mention it.

Regards
  jonathan



