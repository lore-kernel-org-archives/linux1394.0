Message-ID: <4A38116F.6050304@s5r6.in-berlin.de>
Date: Tue, 16 Jun 2009 23:41:03 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [RFC patch for 2.6.31-rc] firewire: new stack is no longer
	experimental
References: <tkrat.9aebf16381726fb4@s5r6.in-berlin.de>
In-Reply-To: <tkrat.9aebf16381726fb4@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
>  config FIREWIRE
> -	tristate "New FireWire stack, EXPERIMENTAL"
> -	depends on EXPERIMENTAL
> +	tristate "FireWire driver stack"

A pro pos RFC, here is a comment from your sbp2 driver maintainer:

This is about time.  We should have had gap count optimization already 
years ago.  We should have had filtered physical DMA.  We should have 
had better parallelism of device discovery and quicker bus reset 
recovery.  Et cetera pp.

There are already reports in one of the distro bug trackers which I 
watch loosely about nodemgr + sbp2 in recent kernels sadly failing to 
connect with plain and simple FireWire HDDs with good bridge chips.  And 
I have neither the resources to reproduce these reports, nor does it 
seem possible to fix this properly in nodemgr + sbp2 without turning 
them into something what we already have ready and waiting in the form 
of firewire-core and -sbp2.
-- 
Stefan Richter
-=====-==--= -==- =----
http://arcgraph.de/sr/



