Message-ID: <4CDEDC66.1010601@s5r6.in-berlin.de>
Date: Sat, 13 Nov 2010 19:43:50 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH RFC] firewire: ohci: rewrite AR
References: <tkrat.01ca17fba0508ae0@s5r6.in-berlin.de>	
	<tkrat.1b9925fa1d199c23@s5r6.in-berlin.de>
	<4CD7BC78.1040601@ladisch.de>	
	<1289537394.15161.20.camel@maxim-laptop>	
	<4CDCEA10.8000608@s5r6.in-berlin.de>	
	<1289626497.30591.19.camel@maxim-laptop>	
	<4CDE5B6A.7090609@s5r6.in-berlin.de>
	<1289655590.3030.10.camel@maxim-laptop>
In-Reply-To: <1289655590.3030.10.camel@maxim-laptop>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Maxim Levitsky <maximlevitsky@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net

Maxim Levitsky wrote:
> how about making each buffer 8K?
> Since a buffer is slightly larger that payload (firewire header + driver
> header), it might in rare case be split in 3 parts.
> 8K allocations happen quite often in the kernel, and allocating just few
> such buffers at module load isn't a big deal.

Why not, if it simplifies the code.  (Also, larger segments reduce CPU usage
of course, as memcopies of split packets happen less frequent.)
-- 
Stefan Richter
-=====-==-=- =-== -==-=
http://arcgraph.de/sr/



