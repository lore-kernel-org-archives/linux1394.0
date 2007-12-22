Message-ID: <476D8E5F.6090309@s5r6.in-berlin.de>
Date: Sat, 22 Dec 2007 23:23:27 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: fw-ohci: Fix for dualbuffer three-or-more
	buffers
References: <1198051758.2797.25.camel@pisces.mit.edu>
In-Reply-To: <1198051758.2797.25.camel@pisces.mit.edu>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>
Cc: linux1394-devel@lists.sourceforge.net

David Moore wrote:
> Stefan, I'm hoping that with this patch, all your OHCI 1.1 controllers
> will work properly with an unmodified version of libdc1394.

Still working:
TSB82AA2 + coriander
TSB82AA2 + dvgrab
VT6307 (OHCI 1.1) + dvgrab

Now newly working:
VT6307 (OHCI 1.1) + coriander

Will commit to linux1394-2.6.git later today.  Thanks David.
-- 
Stefan Richter
-=====-=-=== ==-- =-==-
http://arcgraph.de/sr/



