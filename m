Message-ID: <4967B944.4020605@s5r6.in-berlin.de>
Date: Fri, 09 Jan 2009 21:53:24 +0100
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
	<1231533380.3434.17.camel@localhost.localdomain>
In-Reply-To: <1231533380.3434.17.camel@localhost.localdomain>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: dcm@acm.org
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

David Moore wrote:
> On Fri, 2009-01-09 at 21:17 +0100, Stefan Richter wrote:
> 
>> ...I should simply add a read transaction to a remote node before the
>> iso resource ioctl to get your crash.

(No, there needs to be more; it still doesn't crash even if I let the
shell re-run the client in an infinite loop.)

> I added some debug code to print the handle ID every time one is
> allocated in add_client_resource().  The first run it looks normal:
> 
> Read transaction (handle 0)
> Read transaction (handle 0)
> Read transaction (handle 0)
> Read transaction (handle 0)
> Read transaction (handle 0)
> iso allocation (handle 0)
> close
> shutdown called on handle 0
> 
> Then, a later run which causes a crash looks like this:
> 
> Read transaction (handle 0)
> Read transaction (handle 0)
> Read transaction (handle 2)
> Read transaction (handle 2)
> Read transaction (handle 2)
> iso allocation (handle 2)
> close
> shutdown called on handle 1 <-- crash
> shutdown called on handle 2
> 
> Very weird, because a handle 1 was never actually allocated for
> anything.

The new client starts with its fresh idr, yet its idr got something
scribbled in its slot 1.  Hmm.

> That later run will cause a crash even if I remove the iso allocation
> from the later run.  However, the first run still needs the iso
> allocation in it for a crash to happen in a later run.

IOW if you don't use the iso allocation ioctl, subsequent idrs won't be
corrupted in this manner?
-- 
Stefan Richter
-=====-==--= ---= -=--=
http://arcgraph.de/sr/



