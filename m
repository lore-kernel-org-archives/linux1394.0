From: Erik Andersen <andersen@codepoet.org>
Subject: Re: best snv stack version for a 2.4.25 kernel?
Message-ID: <20040324224635.GA17343@codepoet.org>
Reply-To: andersen@codepoet.org
References: <4061C17E.1080509@controlnet.com> <1080149538.5201.35.camel@stevek.sncorp.intranet.com> <4061CDC3.7010305@controlnet.com> <20040324220906.GA16519@codepoet.org> <4062092D.2040406@controlnet.com>
Mime-Version: 1.0
In-Reply-To: <4062092D.2040406@controlnet.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar 24 14:52:02 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Knecht <mknecht@controlnet.com>
Cc: Steve Kinneberg <kinnebergsteve@acmsystems.com>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Wed Mar 24, 2004 at 02:18:21PM -0800, Mark Knecht wrote:
> Erik Andersen wrote:
> >
> >IMHO rescan-scsi-bus.sh is a terrible solution and itself causes
> >many many problems...  I apply the following to 2.4.25 to make
> >hotplug behave itself as God intended.
> >
> >http://www.codepoet.org/kernel/006-ieee1394-hotplug.bz2
> >http://www.codepoet.org/kernel/007-scsi_add_remove_single.bz2
> >
> >This next patch is technically wrong, but without it coldplug
> >does not work properly for me with some 1394 cards:
> >http://www.codepoet.org/kernel/008-ieee1394-fix.bz2
> >
> > -Erik
> >
> 
> Erik,
>    Thanks for the pointers. Since I'm not a developer, could you 
> instruct me jsut slightly on how to apply these patches correctly? I 
> have no problem with building the kernel once they are applied.

To unpack a clean 2.4.25 linux kernel tree:
	cd /usr/src
	rm -rf linux linux-2.4.25
	ln -s linux-2.4.25 linux
	tar -xvjf linux-2.4.25.tar.bz2

To apply these bzip2 compressed patches
	cd /usr/src/linux
	bzcat 006-ieee1394-hotplug.bz2 | patch -p1
	bzcat 007-scsi_add_remove_single.bz2 | patch -p1

 -Erik

--
Erik B. Andersen             http://codepoet-consulting.com/
--This message was written using 73% post-consumer electrons--



