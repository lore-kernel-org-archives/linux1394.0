Message-ID: <47656515.7010409@joow.be>
Date: Sun, 16 Dec 2007 18:49:09 +0100
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: fw-ohci: Dynamically allocate buffers	for	DMA
	descriptors
References: <1197665906.27951.26.camel@aries.csail.mit.edu>	<476463F9.2050902@s5r6.in-berlin.de>	<1197778578.27414.63.camel@pisces.mit.edu>	<47652316.1090905@s5r6.in-berlin.de>
	<1197825693.27414.71.camel@pisces.mit.edu>
In-Reply-To: <1197825693.27414.71.camel@pisces.mit.edu>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

David Moore wrote:
> Once this is done, we can actually remove the dual-buffer support from
> juju and use packet-per-buffer for everything.

Why would you want to do that?

Greets,

Pieter



