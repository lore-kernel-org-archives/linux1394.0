Message-ID: <4062092D.2040406@controlnet.com>
From: Mark Knecht <mknecht@controlnet.com>
MIME-Version: 1.0
Subject: Re: best snv stack version for a 2.4.25 kernel?
References: <4061C17E.1080509@controlnet.com> <1080149538.5201.35.camel@stevek.sncorp.intranet.com> <4061CDC3.7010305@controlnet.com> <20040324220906.GA16519@codepoet.org>
In-Reply-To: <20040324220906.GA16519@codepoet.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar 24 14:19:04 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: andersen@codepoet.org
Cc: Steve Kinneberg <kinnebergsteve@acmsystems.com>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Erik Andersen wrote:
> 
> IMHO rescan-scsi-bus.sh is a terrible solution and itself causes
> many many problems...  I apply the following to 2.4.25 to make
> hotplug behave itself as God intended.
> 
> http://www.codepoet.org/kernel/006-ieee1394-hotplug.bz2
> http://www.codepoet.org/kernel/007-scsi_add_remove_single.bz2
> 
> This next patch is technically wrong, but without it coldplug
> does not work properly for me with some 1394 cards:
> http://www.codepoet.org/kernel/008-ieee1394-fix.bz2
> 
>  -Erik
> 

Erik,
    Thanks for the pointers. Since I'm not a developer, could you 
instruct me jsut slightly on how to apply these patches correctly? I 
have no problem with building the kernel once they are applied.

Thanks,
Mark



