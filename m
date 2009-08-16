Message-ID: <4A87DF82.7070509@joow.be>
Date: Sun, 16 Aug 2009 12:29:22 +0200
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: nosy with PCILynx (not v2)
References: <649130525.3167471248969153697.JavaMail.root@zimbra1-e1.priv.proxad.net>
In-Reply-To: <649130525.3167471248969153697.JavaMail.root@zimbra1-e1.priv.proxad.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Olivier Cloirec <olivier.cloirec@free.fr>
Cc: linux1394-devel@lists.sourceforge.net

Olivier Cloirec wrote:
> Hi all,
> 
> I have just bought an old PCILynx device for using with nosy.
> It's a Solectron brand one with a chipset TSB12LV21APGF (so a TSB12LV21A 
> I think?), not a TSB12LV21B.
> I got some issue with scanning. When I put this card between a host 
> computer (Windows OS) and my firewire camcorder, I can grab a lot of 
> traffic (Read/Write request/response).
> When I replace my cam with a firewire sound device, there are Read 
> resquests but no response. The traffic seems to be blocked and the 
> Windows driver doesn't detect the device.
> I was wondering if this is due to the chipset? Has anyone got success 
> with one of these?
> I give you nosy dump log when the device is powered on (PCILynx is 
> between the sound device and a host computer using an OHCI PCMCIA card).
> Thanks in advance.


Olivier,

You should check the PHY chip on your board, and see if it is one that 
can do S400. Some audio devices don't work with < S400, even for async 
traffic.

I have a PCILynx card too that I cannot use for nosy-ing specific audio 
devices because the PHY can only do S200, and the audio cards won't work 
with anything less than S400.

Greets,

Pieter



