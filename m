Message-ID: <45BF0D78.9090106@monom.org>
Date: Tue, 30 Jan 2007 10:18:48 +0100
From: Daniel Wagner <wagi@monom.org>
MIME-Version: 1.0
Subject: Re: [Freebob-devel] PCI bus latency on Agere FW323 chip?
References: <20070130075250.GC5129@bc.restivo.org>
In-Reply-To: <20070130075250.GC5129@bc.restivo.org>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ken Restivo <ken@restivo.org>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>, freebob-devel@lists.sourceforge.net

I think you have to ask the linux1394-devel list :)

Ken Restivo wrote:
> -----BEGIN PGP SIGNED MESSAGE-----
> Hash: SHA1
> 
> I have a Mac Mini Core Duo 1.66Ghz with firewire, and I'm using an FA-66 as my sound interface with FreeBOB. I've been configuring and setting up this machine since I purchased it early in December. So far I can get jackd to work at 48Khz/3/128 but it gets Xruns as I run a lot of softsynths and so far it appears that the box is running out of CPU power.
> 
> But in troubleshooting this, I've come across a strange oddity.
> 
> The default setting for PCI bus latency on this Intel motherboard is really weird. All the PCI devices have PCI bus latency set to zero (not 64 or 48), except the firewire chip, which has instead:
> 
> 03:03.0 FireWire (IEEE 1394): Agere Systems FW323 (rev 61) (prog-if 10 [OHCI])
> 	Subsystem: Agere Systems FW323
> 	Flags: bus master, fast Back2Back, medium devsel, latency 248, IRQ 19
> 	Memory at 90000000 (32-bit, non-prefetchable) [size=4K]
> 	Capabilities: [44] Power Management version 2
> 00: c1 11 11 58 16 02 90 02 61 10 00 0c 10 f8 00 00
> 10: 00 00 00 90 00 00 00 00 00 00 00 00 00 00 00 00
> 20: 00 00 00 00 00 00 00 00 00 00 00 00 c1 11 11 58
> 30: 00 00 00 00 44 00 00 00 00 00 00 00 0b 01 0c 18
> 
> Huh?! 248??! 
> 
> Why so high? And why so dramatically out-of-whack compared to all the other devices on the PCI bus? 
> 
> I was able to set it to 64 using setpci, but it didn't have any effect. I'd proably have to set all the other devices to 64 as well.
> 
> Can I change this? Should I change this? I was thinking of simply setting everything to 64 or 48, perhaps, or even everything to 0. But is there any good reason why the firewire chip would be treated so rudely?
> 
> - -ken
> -----BEGIN PGP SIGNATURE-----
> Version: GnuPG v1.4.1 (GNU/Linux)
> 
> iD8DBQFFvvlRe8HF+6xeOIcRAsk1AKCdlyeoVyr+ICFvJIPbj15CqzT+AQCdHn1O
> qz81zw7iS5XbsPT+u9GEMRE=
> =i9fm
> -----END PGP SIGNATURE-----
> 
> -------------------------------------------------------------------------
> Take Surveys. Earn Cash. Influence the Future of IT
> Join SourceForge.net's Techsay panel and you'll get the chance to share your
> opinions on IT & business topics through brief surveys - and earn cash
> http://www.techsay.com/default.php?page=join.php&p=sourceforge&CID=DEVDEV
> _______________________________________________
> Freebob-devel mailing list
> Freebob-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/freebob-devel




