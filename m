Message-ID: <47BC8302.6040200@s5r6.in-berlin.de>
Date: Wed, 20 Feb 2008 20:44:02 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Image interleave with juju stack and 2 cameras
References: <47BB0F99.3080101@control.lth.se>		<1203446333.28871.8.camel@aries.csail.mit.edu>		<47BC48A1.2010105@control.lth.se>	<47BC51C9.6000102@control.lth.se>		<1203524791.21593.31.camel@pisces.mit.edu>		<47BC5753.9000306@control.lth.se>	<1203528165.21593.47.camel@pisces.mit.edu>	<47BC6E15.9000001@control.lth.se>
	<47BC7210.7040300@control.lth.se>
In-Reply-To: <47BC7210.7040300@control.lth.se>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Anders Blomdell <anders.blomdell@control.lth.se>
Cc: David Moore <dcm@MIT.EDU>, linux 1394 development list <linux1394-devel@lists.sourceforge.net>

Anders Blomdell wrote:
> BTW: shouldn't ioctl_create_iso_context check if client->iso_context is non NULL
> before allocating a new one (as long as the driver only supports one iso_context)?
> 
> The code as is, (IMHO) looks as if multiple calls to ioctl_create_iso_context
> will leak memory.

I believe you are right.

Vice versa, the other ioctl_star_iso and ioctl_stop_iso lack NULL 
pointer checks as in ioctl_queue_iso.
-- 
Stefan Richter
-=====-==--- --=- =-=--
http://arcgraph.de/sr/



