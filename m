From: Ben Collins <bcollins@debian.org>
Subject: Re: [PATCH] Fix sleeping while holding rwlock in highlevel.c
Message-ID: <20040423040550.GQ3647@phunnypharm.org>
References: <408733E4.8000403@exavio.com.cn>
Mime-Version: 1.0
In-Reply-To: <408733E4.8000403@exavio.com.cn>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Apr 22 21:39:09 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Yao Peter <peter@exavio.com.cn>
Cc: linux1394-devel@lists.sourceforge.net

No, I didn't miss it. Right here you remove the read_lock()'s and
replace them with the semaphore locking.

> @@ -394,13 +399,13 @@
>          struct list_head *entry;
>          struct hpsb_highlevel *hl;
>  
> -        read_lock(&hl_drivers_lock);
> +        down(&hl_drivers_sem);
>          list_for_each(entry, &hl_drivers) {
>                  hl = list_entry(entry, struct hpsb_highlevel, hl_list);
>  		if (hl->add_host)
>  			hl->add_host(host);
>          }
> -        read_unlock(&hl_drivers_lock);
> +        up(&hl_drivers_sem);
>  }
>  
>  void highlevel_remove_host(struct hpsb_host *host)
> @@ -408,7 +413,7 @@
>          struct list_head *entry;
>          struct hpsb_highlevel *hl;
>  
> -	read_lock(&hl_drivers_lock);
> +	down(&hl_drivers_sem);
>  	list_for_each(entry, &hl_drivers) {
>                  hl = list_entry(entry, struct hpsb_highlevel, hl_list);
>  
> @@ -417,7 +422,7 @@
>  			hpsb_destroy_hostinfo(hl, host);
>  		}
>          }
> -	read_unlock(&hl_drivers_lock);
> +	up(&hl_drivers_sem);
>  }
>  
>  void highlevel_host_reset(struct hpsb_host *host)


-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



