Subject: Re: IP over 1394 XP compatibility
From: Jurgen Kramer <gtm.kramer@inter.nl.net>
In-Reply-To: <AF65BF91C823D511848D00B0D0AAE290A8DBD1@exchange.drives.eurotherm.co.uk>
References: <AF65BF91C823D511848D00B0D0AAE290A8DBD1@exchange.drives.eurotherm.co.uk>
Message-Id: <1039718501.1771.3.camel@paragon.slim>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Dec 12 10:40:07 2002
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Wurmsdobler, Peter" <Peter.Wurmsdobler@eurothermdrives.com>
Cc: "'linux1394-devel@lists.sourceforge.net'" <linux1394-devel@lists.sourceforge.net>

Hi Peter,

If you want XP to talk to you then you should make sure you have
a proper config ROM loaded (1394PNP compatible). If you don't XP won't
even enable its IP stack on the firewire card. Did you implement all the
rest of the RFC?

Cheers,

Jurgen

On Thu, 2002-12-12 at 10:58, Wurmsdobler, Peter wrote:
> Hello,
> 
> I am currently struggling to implement IP over 1394 in an embedded system.
> Following the RFC 2734 in my implementation, I expected that an XP station
> will be able to communicate with my embedded system. However, XP does not
> recognise my system as IP over 1394 enabled. Watching the 1394 traffic by
> FireSpy, I could not see any GASP messages being sent from the XP station,
> but rather Read and Write requests to set up IP over 1394. If I understand
> the RFC correctly, GASP messages should do the job. Or did I miss something?
> 
> Thanks for any advice and hints,
> 
> Peter Wurmsdober
> Eurotherm Drives Ltd.
> Littlehampton, BN17 7RZ, UK
> TEL: +44 19 03 73 73 58
> FAX: +44 19 03 73 71 07
> 
> 
> -------------------------------------------------------
> This sf.net email is sponsored by:
> With Great Power, Comes Great Responsibility 
> Learn to use your power at OSDN's High Performance Computing Channel
> http://hpc.devchannel.org/
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
-- 
Jurgen Kramer <gtm.kramer@inter.nl.net>




