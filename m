Message-ID: <48488587.4000304@s5r6.in-berlin.de>
Date: Fri, 06 Jun 2008 02:32:07 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [patch] firewire: Try #2: add support for ISO resource management
References: <20080605153131.GA24375@redhat.com>
	<48487D14.3090709@s5r6.in-berlin.de>
In-Reply-To: <48487D14.3090709@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net, zaitcev@redhat.com

I wrote:
> Jay Fenlason wrote:
>> Like the previous patch, this one creates a new spinlock: the
>> device->client_list_lock, which only protects the client_list in the
>> device.  This allows client_device_bus_reset() to not deadlock when it
>> calls fw_send_request(), which needs the card->lock.
> 
> I believe you can use a mutex for this lock.  Then you can call 
> GFP_KERNEL allocations and other potentially sleeping functions inside 
> client_device_bus_reset.

Using a mutex will also allow for example to serialize auto-reallocation 
of a piece of bandwidth by the kernel against deallocation of that same 
piece of bandwidth by the client.

AFAIU your code contains lots of race conditions due to concurrency 
among ioctl()s and concurrency between ioctl()s and events.  In 
particular, most of the accesses to client->XYZ_bandwidth and 
client->XYZ_channels look to be prone to race conditions to me.

(It is BTW not impossible that I have overlooked things of this sort 
when Kristian's fw-cdev code went in.  It happened at a time when I knew 
even less of character device file drivers than I barely do today.)
-- 
Stefan Richter
-=====-==--- -==- --==-
http://arcgraph.de/sr/



