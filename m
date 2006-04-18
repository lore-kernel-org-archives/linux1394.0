From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: [PATCH] ieee1394_core: switch to kthread API
Message-ID: <20060418094141.GM5346@conscoop.ottawa.on.ca>
References: <20060414182620.GB20913@lst.de>
Mime-Version: 1.0
In-Reply-To: <20060414182620.GB20913@lst.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Apr 18 02:44:05 2006
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Christoph Hellwig <hch@lst.de>
Cc: linux1394-devel@lists.sourceforge.net

On Fri, Apr 14, 2006 at 08:26:20PM +0200, Christoph Hellwig wrote:
> 
> Signed-off-by: Christoph Hellwig <hch@lst.de>

Applied, thanks.

Cheers,
Jody

> 
> Index: linux-2.6/drivers/ieee1394/ieee1394_core.c
> ===================================================================
> --- linux-2.6.orig/drivers/ieee1394/ieee1394_core.c	2006-03-30 11:54:04.000000000 +0200
> +++ linux-2.6/drivers/ieee1394/ieee1394_core.c	2006-04-14 15:48:09.000000000 +0200
> @@ -33,6 +33,7 @@
>  #include <linux/kdev_t.h>
>  #include <linux/skbuff.h>
>  #include <linux/suspend.h>
> +#include <linux/kthread.h>
>  
>  #include <asm/byteorder.h>
>  #include <asm/semaphore.h>
> @@ -997,10 +998,8 @@
>   * packets that have a "complete" function are sent here. This way, the
>   * completion is run out of kernel context, and doesn't block the rest of
>   * the stack. */
> -static int khpsbpkt_pid = -1, khpsbpkt_kill;
> -static DECLARE_COMPLETION(khpsbpkt_complete);
> +static struct task_struct *khpsbpkt_thread;
>  static struct sk_buff_head hpsbpkt_queue;
> -static DECLARE_MUTEX_LOCKED(khpsbpkt_sig);
>  
>  
>  static void queue_packet_complete(struct hpsb_packet *packet)
> @@ -1011,9 +1010,7 @@
>  	}
>  	if (packet->complete_routine != NULL) {
>  		skb_queue_tail(&hpsbpkt_queue, packet->skb);
> -
> -		/* Signal the kernel thread to handle this */
> -		up(&khpsbpkt_sig);
> +		wake_up_process(khpsbpkt_thread);
>  	}
>  	return;
>  }
> @@ -1025,19 +1022,9 @@
>  	void (*complete_routine)(void*);
>  	void *complete_data;
>  
> -	daemonize("khpsbpkt");
> -
>  	current->flags |= PF_NOFREEZE;
>  
> -	while (1) {
> -		if (down_interruptible(&khpsbpkt_sig)) {
> -			printk("khpsbpkt: received unexpected signal?!\n" );
> -			break;
> -		}
> -
> -		if (khpsbpkt_kill)
> -			break;
> -
> +	while (!kthread_should_stop()) {
>  		while ((skb = skb_dequeue(&hpsbpkt_queue)) != NULL) {
>  			packet = (struct hpsb_packet *)skb->data;
>  
> @@ -1048,9 +1035,12 @@
>  
>  			complete_routine(complete_data);
>  		}
> +
> +		set_current_state(TASK_INTERRUPTIBLE );
> +		schedule();
>  	}
>  
> -	complete_and_exit(&khpsbpkt_complete, 0);
> +	return 0;
>  }
>  
>  static int __init ieee1394_init(void)
> @@ -1065,10 +1055,10 @@
>  		HPSB_ERR("Some features may not be available\n");
>  	}
>  
> -	khpsbpkt_pid = kernel_thread(hpsbpkt_thread, NULL, CLONE_KERNEL);
> -	if (khpsbpkt_pid < 0) {
> +	khpsbpkt_thread = kthread_run(hpsbpkt_thread, NULL, "khpsbpkt");
> +	if (IS_ERR(khpsbpkt_thread)) {
>  		HPSB_ERR("Failed to start hpsbpkt thread!\n");
> -		ret = -ENOMEM;
> +		ret = PTR_ERR(khpsbpkt_thread);
>  		goto exit_cleanup_config_roms;
>  	}
>  
> @@ -1148,10 +1138,7 @@
>  release_chrdev:
>  	unregister_chrdev_region(IEEE1394_CORE_DEV, 256);
>  exit_release_kernel_thread:
> -	if (khpsbpkt_pid >= 0) {
> -		kill_proc(khpsbpkt_pid, SIGTERM, 1);
> -		wait_for_completion(&khpsbpkt_complete);
> -	}
> +	kthread_stop(khpsbpkt_thread);
>  exit_cleanup_config_roms:
>  	hpsb_cleanup_config_roms();
>  	return ret;
> @@ -1172,12 +1159,7 @@
>  		bus_remove_file(&ieee1394_bus_type, fw_bus_attrs[i]);
>  	bus_unregister(&ieee1394_bus_type);
>  
> -	if (khpsbpkt_pid >= 0) {
> -		khpsbpkt_kill = 1;
> -		mb();
> -		up(&khpsbpkt_sig);
> -		wait_for_completion(&khpsbpkt_complete);
> -	}
> +	kthread_stop(khpsbpkt_thread);
>  
>  	hpsb_cleanup_config_roms();
>  
> 
> 
> -------------------------------------------------------
> This SF.Net email is sponsored by xPML, a groundbreaking scripting language
> that extends applications into web and mobile media. Attend the live webcast
> and join the prime developer group breaking into this new coding territory!
> http://sel.as-us.falkag.net/sel?cmd=lnk&kid=110944&bid=241720&dat=121642
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel

-- 



