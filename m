Subject: Re: [ffadotrac@ffado.org: Re: [FFADO-devel] [FFADO] #78: Port
	FFADO to	the new firewire stack]
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <48F8C8D2.5030802@joow.be>
References: <20081017084916.GK13328@ltw.loris.tv> <48F854B7.9090809@joow.be>
	<48F87FD1.8020907@s5r6.in-berlin.de> <48F8A597.1090105@joow.be>
	<48F8C162.5060508@s5r6.in-berlin.de>  <48F8C8D2.5030802@joow.be>
Date: Fri, 17 Oct 2008 10:39:01 -0700
Message-Id: <1224265141.1465.55.camel@dcm.evryx.com>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

On Fri, 2008-10-17 at 19:18 +0200, Pieter Palmers wrote:
> Stefan Richter wrote:
> > As you certainly remember, firewire-ohci currently uses dualbuffer IR on
> > OHCI 1.1 chips and packet-per-buffer IR on OHCI 1.0 chips.
> Which is great.
> 

Actually, it's not great.

Everything we've been saying about interrupt timing and zero-copy
payload decoding won't work when packet-per-buffer emulation is running.
In short, if you carefully craft your FFADO code to work correctly with
dual-buffer, it will start performing poorly (or maybe even have
corruption) on ohci 1.0 cards.

We've learned this lesson slowly:  It's just not possible to emulate
dual-buffer using packet-per-buffer at the kernel level.

This is why I'd like to make dual-buffer an explicit option.  You will
need your own fallback code if you want to support ohci 1.0.  However,
at least in that case, any tradeoffs to be made will be decided by you,
and you will never be surprised by what the kernel is doing.

-David




