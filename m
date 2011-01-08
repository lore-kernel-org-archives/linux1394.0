Message-ID: <4D283976.4070809@s5r6.in-berlin.de>
Date: Sat, 08 Jan 2011 11:16:22 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Issue with firewire from 2.6.35.9 to 2.6.36.1
References: <1291592226.7134.1.camel@pheuri.wyrms.net>	
	<1291594279.9196.2.camel@maxim-laptop>
	<20101206082918.6d1ccc41@stein>
	<1291673087.4022.2.camel@pheuri.wyrms.net>
In-Reply-To: <1291673087.4022.2.camel@pheuri.wyrms.net>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Robin Cook <rcook@wyrms.net>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

Robin Cook wrote on 2010-12-06:
> Output from lspci -nn on the firewire controller.
> 
> 07:00.0 FireWire (IEEE 1394) [0c00]: VIA Technologies, Inc. VT6315 Series Firewire Controller [1106:3403]
> 
> The modprobe firewire-ohci quirks=17 worked to get the devices being
> created again.

Thanks Robin,

the regression fix has been released in 2.6.36.3 now.
-- 
Stefan Richter
-=====-==-== ---= -=---
http://arcgraph.de/sr/



