Date: Sun, 3 Feb 2013 12:18:09 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH 13/62] firewire: convert to idr_alloc()
Message-ID: <20130203121809.2fb21a0c@stein>
In-Reply-To: <20130203120344.2e31b500@stein>
References: <1359854463-2538-1-git-send-email-tj@kernel.org>
	<1359854463-2538-14-git-send-email-tj@kernel.org>
	<20130203120344.2e31b500@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Tejun Heo <tj@kernel.org>
Cc: axboe@kernel.dk, skinsbursky@parallels.com, rusty@rustcorp.com.au, linux-kernel@vger.kernel.org, jmorris@namei.org, bfields@fieldses.org, ebiederm@xmission.com, akpm@linux-foundation.org, linux1394-devel@lists.sourceforge.net

On Feb 03 Stefan Richter wrote:
> On Feb 02 Tejun Heo wrote:
> > --- a/drivers/firewire/core-device.c
> > +++ b/drivers/firewire/core-device.c
> > @@ -1017,13 +1017,12 @@ static void fw_device_init(struct work_struct *work)
> >  
> >  	fw_device_get(device);
> >  	down_write(&fw_device_rwsem);
> > -	ret = idr_pre_get(&fw_device_idr, GFP_KERNEL) ?
> > -	      idr_get_new(&fw_device_idr, device, &minor) :
> > -	      -ENOMEM;
> > +	ret = idr_alloc(&fw_device_idr, device, 0, 0, GFP_KERNEL);
> >  	up_write(&fw_device_rwsem);
> >  
> >  	if (ret < 0)
> >  		goto error;
> > +	minor = ret;
> >  
> >  	device->device.bus = &fw_bus_type;
> >  	device->device.type = &fw_device_type;
> 
> This hunk is OK, of course.

Could be changed into

	ret = idr_alloc(&fw_device_idr, device, 0, 1 << MINORBITS, GFP_KERNEL);

though, which would be an additional bug fix.
-- 
Stefan Richter
-=====-===-= --=- ---==
http://arcgraph.de/sr/



