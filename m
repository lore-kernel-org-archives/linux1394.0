Message-ID: <4061CDC3.7010305@controlnet.com>
From: Mark Knecht <mknecht@controlnet.com>
MIME-Version: 1.0
Subject: Re: best snv stack version for a 2.4.25 kernel?
References: <4061C17E.1080509@controlnet.com> <1080149538.5201.35.camel@stevek.sncorp.intranet.com>
In-Reply-To: <1080149538.5201.35.camel@stevek.sncorp.intranet.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar 24 10:05:09 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Thanks Steve.

So would the current stable 2.4 branch identify itself as:

ohci1394: $Rev: 1045
sbp2: $Rev: 1074

Just checking that I didn't make a mistake moving things around yesterday.

I'm having a terrible time with 1394. I have 3 good peripherals, all 
based on ADS Pyro drive cases, and all tested almost daily on Windows 
XP. None of them work on either my Gentoo box where I'm messing with 
drivers and building kernels, not do they work on Fedora Core 1.

Under Gentoo I've tried 2.4.22, 2.4.25 and 2.6.3. I get similar failures 
under all 3 kernels. (I think, I have to recheck 2.6.3) None of the 
devices will show up for me to mount, and they are flakey as far as even 
being seen by rescan-scsi-bus.

I've also seen indications that if I pull a cable and then plug the 
cable back in then /proc/bus/ieee1394/devices tells me the bus in a 
reset condition until I unload all 1394 and SCSI modules and re-modprobe 
them.

I feel like the failure is so consistent that it *must* be a problem 
with the way I've set things up, but I don't know what to change.

Thanks

- Mark


Steve Kinneberg wrote:
> On Wed, 2004-03-24 at 09:12, Mark Knecht wrote:

>>ieee1394/branches/linux-2.4/***
> 
> This is the stable 2.4 branch.  It's contents should be nearly identical
> to what is in 2.4.25 (or so I would expect).  Only bug fixes will make
> their way into here.




