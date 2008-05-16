Message-ID: <482DCF65.6060503@s5r6.in-berlin.de>
Date: Fri, 16 May 2008 20:16:05 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [patch] try #2: prevent userspace from accessing shut down devices
References: <20080516151523.GA25026@redhat.com>
In-Reply-To: <20080516151523.GA25026@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jay Fenlason wrote:
> Now with -ENODEV, a reference put, and blank lines!
> 
> Signed-off-by: Jay Fenlason <fenlason@redhat.com>
> 
>  fw-cdev.c |   14 ++++++++++++++
>  1 file changed, 14 insertions(+)

Thanks.  I stole some sentences from your first post and put them into 
the changelog and committed it to linux1394-2.6.git:
 >>>
If userspace ignores the POLLERR bit from poll(), and only attempts to
read() the device when POLLIN is set, it can still make ioctl() calls on
a device that has been removed from the system.  The node_id and
generation returned by GET_INFO will be outdated, but INITIATE_BUS_RESET
would still cause a bus reset, and GET_CYCLE_TIMER will return data.

We now immediately fail open, ioctl, compat_ioctl, and mmap against
shutdown devices.
<<<

OK?  I would send it upstream during next week or so.
-- 
Stefan Richter
-=====-==--- -=-= =----
http://arcgraph.de/sr/



