Subject: Re: CONFIG_IEEE1394_SBP2_PHYS_DMA in sbp2.c
From: Bernard Leach <leachbj@bouncycastle.org>
In-Reply-To: <425ECEF7.4030505@s5r6.in-berlin.de>
References: <20050413230113.GE1111@conscoop.ottawa.on.ca>
	 <425ECEF7.4030505@s5r6.in-berlin.de>
Message-Id: <1113512695.7923.10.camel@localhost>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Apr 14 14:17:45 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

The iPod uses this setting as its firewire controller doesn't have any
DMA hardware.

On Thu, 2005-04-14 at 22:13 +0200, Stefan Richter wrote:
> Jody McIntyre wrote:
> > Does anyone know the purpose of CONFIG_IEEE1394_SBP2_PHYS_DMA in sbp2.c?
> 
> My impression was it served some experimentation and debugging during 
> the old days. (Debugging of the drivers? Or of targets? Or host of 
> hardware? I don't know.) I never heard of anyone using it. I believe 
> there will be no complaints if this feature is removed from kernel 2.6. 
> Linux 2.4 should probably not be touched.




