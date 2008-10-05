Date: Sun, 5 Oct 2008 10:27:58 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [patch] Add more documentation to firewire-cdev.h
In-Reply-To: <20081001221320.GA13175@redhat.com>
Message-ID: <tkrat.823a29db74345802@s5r6.in-berlin.de>
References: <20081001221320.GA13175@redhat.com>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

On  1 Oct, Jay Fenlason wrote:
> --- ../../kernel/devel/kernel-2.6.26/linux-2.6.26.noarch/include/linux/firewire-cdev.h	2008-07-13 17:51:29.000000000 -0400
> +++ firewire-cdev.h	2008-10-01 18:08:12.000000000 -0400
> @@ -154,8 +154,13 @@ struct fw_cdev_event_iso_interrupt {
>   * @request:       Valid if @common.type == %FW_CDEV_EVENT_REQUEST
>   * @iso_interrupt: Valid if @common.type == %FW_CDEV_EVENT_ISO_INTERRUPT
>   *
> - * Convenience union for userspace use.  Events could be read(2) into a char
> - * buffer and then cast to this union for further processing.
> + * Convenience union for userspace use.  Events could be read(2) into an
> + * appropriately aligned char buffer and then cast to this union for further
> + * processing.  Note that for a request, response or iso_interrupt event,
> + * the data[] or header[] may make the size of the full event larger than
> + * sizeof(union fw_cdev_event).  Also note that if you attempt to read(2)
> + * an event into a buffer that is not large enough for it, the data that does
> + * not fit will be discarded so that the next read(2) will return a new event.
>   */
>  union fw_cdev_event {
>  	struct fw_cdev_event_common common;
> 

Thanks.
Committed to linux1394-2.6.git (branches cdev, for-next, master).
-- 
Stefan Richter
-=====-==--- =-=- --=-=
http://arcgraph.de/sr/




