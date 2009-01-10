Message-ID: <4967F2A2.2010005@s5r6.in-berlin.de>
Date: Sat, 10 Jan 2009 01:58:10 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 05/11] firewire: cdev: add ioctls for isochronous resource
	management
References: <tkrat.3905b2754a8fc519@s5r6.in-berlin.de>	
	<tkrat.c425621dbf524825@s5r6.in-berlin.de>	
	<1231404355.18613.68.camel@localhost.localdomain>	
	<4965D58E.1050606@s5r6.in-berlin.de>	
	<1231531501.3434.9.camel@localhost.localdomain>	
	<4967B0E7.6090309@s5r6.in-berlin.de>	
	<1231537335.3363.3.camel@localhost.localdomain>	
	<4967C90B.9090606@s5r6.in-berlin.de>
	<1231546831.3674.5.camel@localhost.localdomain>
In-Reply-To: <1231546831.3674.5.camel@localhost.localdomain>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: dcm@acm.org
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

David Moore wrote:
> Okay, I think I found it.  It's a memory clearing problem in
> idr_remove_all().  Specifically, idr_remove_all() should be clearing
> some idr data structures before returning them to the idr free list but
> it's not.
> 
> Because the idr kmem_cache is persistent, that's why different
> instantiations of the firewire client would interact with each other.
> 
> Here's a workaround while I work on a patch to idr.c.  Stefan, can you
> confirm that this fixes it for you also?

Yes, this works for me.  Didn't get a crash running your example many
times.  I also tested again in the same session and the workaround
backed out again, and the bug was back after only few attempts.  (This
time the trace showed a NULL pointer dereference at 0000000000000002 in
shutdown_resource, like what you posted.)

Thanks a lot.
-- 
Stefan Richter
-=====-==--= ---= -=-=-
http://arcgraph.de/sr/



