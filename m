From: Erik Andersen <andersen@codepoet.org>
Subject: Re: best snv stack version for a 2.4.25 kernel?
Message-ID: <20040324220906.GA16519@codepoet.org>
Reply-To: andersen@codepoet.org
References: <4061C17E.1080509@controlnet.com> <1080149538.5201.35.camel@stevek.sncorp.intranet.com> <4061CDC3.7010305@controlnet.com>
Mime-Version: 1.0
In-Reply-To: <4061CDC3.7010305@controlnet.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar 24 14:10:08 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Knecht <mknecht@controlnet.com>
Cc: Steve Kinneberg <kinnebergsteve@acmsystems.com>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Wed Mar 24, 2004 at 10:04:51AM -0800, Mark Knecht wrote:
> Thanks Steve.
> 
> So would the current stable 2.4 branch identify itself as:
> 
> ohci1394: $Rev: 1045
> sbp2: $Rev: 1074
> 
> Just checking that I didn't make a mistake moving things around yesterday.
> 
> I'm having a terrible time with 1394. I have 3 good peripherals, all 
> based on ADS Pyro drive cases, and all tested almost daily on Windows 
> XP. None of them work on either my Gentoo box where I'm messing with 
> drivers and building kernels, not do they work on Fedora Core 1.
> 
> Under Gentoo I've tried 2.4.22, 2.4.25 and 2.6.3. I get similar failures 
> under all 3 kernels. (I think, I have to recheck 2.6.3) None of the 
> devices will show up for me to mount, and they are flakey as far as even 
> being seen by rescan-scsi-bus.

IMHO rescan-scsi-bus.sh is a terrible solution and itself causes
many many problems...  I apply the following to 2.4.25 to make
hotplug behave itself as God intended.

http://www.codepoet.org/kernel/006-ieee1394-hotplug.bz2
http://www.codepoet.org/kernel/007-scsi_add_remove_single.bz2

This next patch is technically wrong, but without it coldplug
does not work properly for me with some 1394 cards:
http://www.codepoet.org/kernel/008-ieee1394-fix.bz2

 -Erik

--
Erik B. Andersen             http://codepoet-consulting.com/
--This message was written using 73% post-consumer electrons--



