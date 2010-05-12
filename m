Message-ID: <4BEA5B50.6090701@s5r6.in-berlin.de>
Date: Wed, 12 May 2010 09:40:00 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: A minor bug
References: <20100511154924.GA11700@redhat.com> <4BEA56D2.8030902@ladisch.de>
In-Reply-To: <4BEA56D2.8030902@ladisch.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net, Jay Fenlason <fenlason@redhat.com>

Clemens Ladisch wrote:
> Jay Fenlason wrote:
>> When an application adds or removes a config rom descriptor block with
>> FW_CDEV_IOC_{ADD,REMOVE}_DESCRIPTOR, no bus reset event is generated,
>> either for that application, or for other applications that have
>> opened the local node device file.
> 
> When an application wants to add or remove multiple descriptors, it
> would be counterproductive to have a bus reset after each change.
> So I've assumed that the application is responsible for generating
> the bus reset(s) after it's done.  If so, this should be documented.
> 
> (When there are multiple local nodes, the application has to generate
> the bus reset for all these device files, except for those that happen
> to be part of the same bus.  Oh well ...)

That's a missing feature then that borders onto a bug.

The core should take care of all of it, including a PHY config packet
before reset with gap count (if != 63), and the 2 seconds grace period
after last self ID complete event, as per bus management spec.

Likewise, all ioctl-initiated bus resets need to be performed by fw-core
in this way.

When this was implemented, we can increment the ABI version yet another
time, for clients that care whether add-descriptor and reset-bus work
properly or don't.
-- 
Stefan Richter
-=====-==-=- -=-= -==--
http://arcgraph.de/sr/



