Date: Fri, 6 Jun 2008 22:29:53 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [patch] firewire: Try #2: add support for ISO resource management
In-Reply-To: <48487D14.3090709@s5r6.in-berlin.de>
Message-ID: <tkrat.24ba51a2f4d2f342@s5r6.in-berlin.de>
References: <20080605153131.GA24375@redhat.com>
	<48487D14.3090709@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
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

Notably, the lock transactions to the IRM can then be factored into a
sleeping function which only returns after the transaction is finished.
(Similar to fw-device.c::read_rom() and fw-sbp2.c::sbp2_agent_reset().)
This should help to simplify and clean up the code.
-- 
Stefan Richter
-=====-==--- -==- --==-
http://arcgraph.de/sr/




