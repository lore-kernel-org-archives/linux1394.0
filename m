Date: Fri, 14 Feb 2014 22:07:17 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Race condition between fw_device_init/fw_device_shutdown
Message-ID: <20140214220717.36cb8ebe@stein>
In-Reply-To: <52FE6661.5030207@hurleysoftware.com>
References: <c664e63df60d2716b9757f6c771865e6@gatzka.org>
	<52FE6661.5030207@hurleysoftware.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <peter@hurleysoftware.com>
Cc: linux1394-devel@lists.sourceforge.net

On Feb 14 Peter Hurley wrote:
> On 12/18/2013 07:20 AM, Stephan Gatzka wrote:
> > In my opinion a lot of complexity in this device code comes from
> > reviving "nearly dead" devices. What is the reason for this reviving? Is
> > a device shutdown followed by a new creation of a device really that
> > costly?  
> 
> There will a ton of config rom traffic. Plus the child device teardowns, etc.

As I argued earlier, we must not destroy and recreate those devices.
This is about issues like losing a mounted filesystem when we shouldn't.

Config ROM traffic on the other hand is a non-issue on usual buses and not
a big deal even on very large buses, IMO.

> Yep, I agree this is fragile. Recycling the device work to
> fw_device_update while racing with workqueue.c:process_one_work() seems
> unnecessary. Since the device state atomic already ensures a given work
> is not performing stale operations (or should), fw_device_update should
> just have its own work item, update_work.

I am not sure that having more than one struct work member in the struct
fw_device object ( = allowing the worker pool to perform more than one
work on an fw_device instance at a time) would contribute to a less
fragile scheme.  Right now we have one execution context which initiates
that something has to be worked on next (the self-id-complete worker, ex
self-id-complete tasklet), and one execution context which does the work
(the fw_device.delayed_work worker).  Adding one more of the latter does
not decrease synchronization requirements.
-- 
Stefan Richter
-=====-====- --=- -===-
http://arcgraph.de/sr/



