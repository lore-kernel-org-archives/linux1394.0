Message-ID: <43D94139.7010302@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [RFC] dynamic minor allocation below ieee1394 major number
References: <1138235156.10202.11.camel@localhost>
In-Reply-To: <1138235156.10202.11.camel@localhost>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jan 26 13:40:09 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux1394-user@lists.sourceforge.net, linux1394-devel@lists.sourceforge.net

Johannes Berg wrote:
> Below is a patch to implement (fully untested, no devices/drivers at the
> moment I could test with) dynamic minor number allocation below the 171
> major allocated for ieee1394.

linux1394-devel would be the appropriate list to post patches.
(Please do not respond at linux1394-user to my cross-post.)

> I thought that on today's systems one
> doesn't need to have fixed minors any more, but it'd still be useful to
> use the ieee1394 major number for any firewire related devices (like the
> mem1394 I'm implementing at the moment). Thus this patch. Please review.

First thought: We don't add IEEE 1394 drivers on a daily basis, so I
don't see much benefit of dynamic allocation. OTOH, existing 1394
drivers which use character devices could be converted to create only
as many devices as necessary instead of a fixed number of devices.

Will mem1394 require a variable number of character devices?

> I'm especially uncertain about the error state return when no minor
> device is available, this doesn't seem good... Maybe the function should
> be changed to take a pointer to a dev_t and return a boolean value?

Why not wrap even cdev_add() and cdev_del() into your new allocation
function? Then return an int like cdev_add() does, 0 meaning success.

If mem1394 will be adding devices in a similar way as init_dv1394,
init_raw1394, init_video1394 do, the call to cdev_init and setting of
the cdev's owner and name should be moved into this function too.

> The patch also adds the amdtp to the list of minor blocks, which
> probably should have been done already.

The obsolete drivers amdtp and cmp were deleted.

> johannes
> 
> --- a/drivers/ieee1394/ieee1394_core.c
> +++ b/drivers/ieee1394/ieee1394_core.c
> @@ -29,6 +29,7 @@
>  #include <linux/interrupt.h>
>  #include <linux/module.h>
>  #include <linux/moduleparam.h>
> +#include <linux/bitmap.h>
>  #include <linux/bitops.h>
>  #include <linux/kdev_t.h>
>  #include <linux/skbuff.h>
> @@ -1056,9 +1057,13 @@ static int hpsbpkt_thread(void *__hi)
>  	complete_and_exit(&khpsbpkt_complete, 0);
>  }
>  
> +static spinlock_t dynamic_minor_lock;
> +
>  static int __init ieee1394_init(void)
>  {
>  	int i, ret;
> +	
> +	spin_lock_init(&dynamic_minor_lock);
>  
>  	skb_queue_head_init(&hpsbpkt_queue);
>  
> @@ -1200,6 +1205,36 @@ static void __exit ieee1394_cleanup(void
>  module_init(ieee1394_init);
>  module_exit(ieee1394_cleanup);
>  
> +/* dynamic minor allocation functions */
> +DECLARE_BITMAP(ieee1394_used_minors, IEEE1394_MINOR_DYNAMIC_LAST - IEEE1394_MINOR_DYNAMIC_FIRST + 1);

Better: static DECLARE_BITMAP(...);

> +dev_t ieee1394_alloc_dyn_minor(void)

"hpsb_" would fit in better than "ieee1394_".

> +{
> +	int unused;
> +	unsigned long flags;

There is usually a blank line left after variable declarations.

> +	spin_lock_irqsave(&dynamic_minor_lock, flags);

Do you need to disable interrupts? I am not sure if it is possible and
wise to create device files while being in interrupt context.

> +	unused = find_first_zero_bit(ieee1394_used_minors, 8*sizeof(ieee1394_used_minors));

The 2nd argument does not look very pretty. What about

#define IEEE1394_MINOR_DYNAMIC_COUNT \
	(IEEE1394_MINOR_DYNAMIC_LAST - IEEE1394_MINOR_DYNAMIC_FIRST + 1)
static DECLARE_BITMAP(used_minors, IEEE1394_MINOR_DYNAMIC_COUNT);
...
	unused = find_first_zero_bit(used_minors, IEEE1394_MINOR_DYNAMIC_COUNT);

> +	unused += IEEE1394_MINOR_DYNAMIC_FIRST;
> +	if (unused > IEEE1394_MINOR_DYNAMIC_LAST) {
> +		spin_unlock_irqrestore(&dynamic_minor_lock, flags);
> +		return MKDEV(0,0);
> +	}
> +	set_bit(unused - IEEE1394_MINOR_DYNAMIC_FIRST, ieee1394_used_minors);
> +	spin_unlock_irqrestore(&dynamic_minor_lock, flags);
> +	return MKDEV(IEEE1394_MAJOR, unused);
> +}

What about

int hpsb_cdev_add(struct cdev *chardev)
{
	int minor;

	spin_lock(&used_minors_lock);
	minor = find_first_zero_bit(used_minors, IEEE1394_MINOR_DYNAMIC_COUNT);
	if (minor >= IEEE1394_MINOR_DYNAMIC_COUNT) {
		spin_unlock(&used_minors_lock);
		return -ENOMEM;
	}
	set_bit(minor, used_minors);
	spin_unlock(&used_minors_lock, flags);

	minor += IEEE1394_MINOR_DYNAMIC_FIRST;
	return cdev_add(chardev, MKDEV(IEEE1394_MAJOR, minor), 1);
}

As mentioned, the chardev's initialization could perhaps be moved
into this function too.

> +void ieee1394_release_dyn_minor(dev_t dev)
> +{
> +	unsigned long flags;
> +	if (MAJOR(dev) != IEEE1394_MAJOR) {
> +		return;
> +	}
> +	spin_lock_irqsave(&dynamic_minor_lock, flags);
> +	clear_bit(MINOR(dev) - IEEE1394_MINOR_DYNAMIC_FIRST, ieee1394_used_minors);
> +	spin_unlock_irqrestore(&dynamic_minor_lock, flags);
> +}

This could become something like
void hpsb_cdev_del(struct cdev *chardev)

>  /* Exported symbols */
>  
>  /** hosts.c **/
> @@ -1222,6 +1257,8 @@ EXPORT_SYMBOL(hpsb_selfid_complete);
>  EXPORT_SYMBOL(hpsb_packet_sent);
>  EXPORT_SYMBOL(hpsb_packet_received);
>  EXPORT_SYMBOL_GPL(hpsb_disable_irm);
> +EXPORT_SYMBOL_GPL(ieee1394_alloc_dyn_minor);
> +EXPORT_SYMBOL_GPL(ieee1394_release_dyn_minor);
>  #ifdef CONFIG_IEEE1394_EXPORT_FULL_API
>  EXPORT_SYMBOL(hpsb_send_phy_config);
>  EXPORT_SYMBOL(hpsb_send_packet_and_wait);
> diff --git a/drivers/ieee1394/ieee1394_core.h b/drivers/ieee1394/ieee1394_core.h
> index 0b31429..0adcb2d 100644
> --- a/drivers/ieee1394/ieee1394_core.h
> +++ b/drivers/ieee1394/ieee1394_core.h
> @@ -186,19 +186,31 @@ void hpsb_packet_received(struct hpsb_ho
>   * 171:0-255, the various drivers must then cdev_add() their cdev
>   * objects to handle their respective sub-regions.
>   *
> + * Alternatively, drivers may use a dynamic minor number via
> + * ieee1394_alloc_dyn_minor/ieee1394_release_dyn_minor.
> + * Currently 32 minor numbers are reserved for that, if necessary
> + * this number can be increased by simply adjusting the constant
> + * IEEE1394_MINOR_DYNAMIC_FIRST.
> + *
>   * Minor device number block allocations:
>   *
>   * Block 0  (  0- 15)  raw1394
>   * Block 1  ( 16- 31)  video1394
>   * Block 2  ( 32- 47)  dv1394
> + * Block 3  ( 48- 63)  amdtp
>   *
> - * Blocks 3-14 free for future allocation
> + * Blocks 4-12 free for future allocation

Amdtp isn't there anymore.

>   *
> + * Block 13 (208-223)  dynamic allocation region
> + * Block 14 (224-239)  dynamic allocation region
>   * Block 15 (240-255)  reserved for drivers under development, etc.
>   */
>  
>  #define IEEE1394_MAJOR               171
>  
> +#define IEEE1394_MINOR_DYNAMIC_FIRST	208
> +#define IEEE1394_MINOR_DYNAMIC_LAST	239

IEEE1394_MINOR_DYNAMIC_FIRST could probably be lower.

> +
>  #define IEEE1394_MINOR_BLOCK_RAW1394       0
>  #define IEEE1394_MINOR_BLOCK_VIDEO1394     1
>  #define IEEE1394_MINOR_BLOCK_DV1394        2
> @@ -218,6 +230,10 @@ static inline unsigned char ieee1394_fil
>  	return file->f_dentry->d_inode->i_cindex;
>  }
>  
> +/* get a dynamic ieee1394 device */

"get a minor number for a character device"
(Or if you add the call to cdev_add, "add a character device with
dynamically allocated minor number".)

> +dev_t ieee1394_alloc_dyn_minor(void);
> +void ieee1394_release_dyn_minor(dev_t);
> +
>  extern int hpsb_disable_irm;
>  
>  /* Our sysfs bus entry */
> 

However, if mem1394 will use only a fixed number of character devices,
dynamic allocation of minor device numbers might not be worth the
(admittedly small) overhead.
-- 
Stefan Richter
-=====-=-==- ---= ==-=-
http://arcgraph.de/sr/



