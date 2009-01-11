Subject: Re: [PATCH 06/11] firewire: cdev: add ioctls for manual iso
	resource management
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <tkrat.f364570373ba8da5@s5r6.in-berlin.de>
References: <tkrat.3905b2754a8fc519@s5r6.in-berlin.de>
	<tkrat.f364570373ba8da5@s5r6.in-berlin.de>
Date: Sat, 10 Jan 2009 19:19:28 -0800
Message-Id: <1231643968.3538.59.camel@localhost.localdomain>
Mime-Version: 1.0
Reply-To: dcm@acm.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

On Sun, 2009-01-04 at 16:27 +0100, Stefan Richter wrote:
> This adds ioctls for allocation and deallocation of a channel or/and
> bandwidth without auto-reallocation and without auto-deallocation.
> 
> The benefit of these ioctls is that libraw1394-style isochronous
> resource management can be implemented without write access to the IRM's
> character device file.
> 

Now that IDR crashes are out of the way, I've had some time to do some
testing.  Everything pretty much works, but I have some thoughts on this
patch for manual allocation:

One problem is that when you do ALLOCATE_ONCE or DEALLOCATE_ONCE your
request is not assigned a handle.  Thus, it is difficult to match up
your request with the event that signals completion.  I think it would
be good to allocate a handle, at least until the allocation is complete,
and then release the handle.  Same with DEALLOCATE_ONCE -- assign a
handle to the deallocation, and then release it after the event is
generated.  What do you think?

One other bug below...

> @@ -1158,8 +1170,14 @@ static int ioctl_allocate_iso_resource(s
>  	e2->resource.closure	= request->closure;
>  	e2->resource.type	= FW_CDEV_EVENT_ISO_RESOURCE_DEALLOCATED;
>  
> -	r->resource.release = release_iso_resource;
> -	ret = add_client_resource(client, &r->resource, GFP_KERNEL);
> +	if (todo == ISO_RES_ALLOC) {
> +		r->resource.release = release_iso_resource;
> +		ret = add_client_resource(client, &r->resource, GFP_KERNEL);
> +	} else {
> +		r->resource.release = NULL;
> +		r->resource.handle = -1;
> +		ret = schedule_iso_resource(r) ? 0 : -ENOMEM;

I think the polarity of the conditional in the line above is backwards.

-David




