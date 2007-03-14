Message-ID: <45F877FB.8090705@s5r6.in-berlin.de>
Date: Wed, 14 Mar 2007 23:32:27 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 5/6] Free pending transactions on cdev release.
References: <11739080981462-git-send-email-krh@redhat.com>
	<1173908104316-git-send-email-krh@redhat.com>
	<11739081041564-git-send-email-krh@redhat.com>
	<11739081051218-git-send-email-krh@redhat.com>
	<11739081052510-git-send-email-krh@redhat.com>
In-Reply-To: <11739081052510-git-send-email-krh@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

Kristian Høgsberg wrote:
> @@ -827,8 +827,10 @@ static int fw_device_op_release(struct inode *inode, struct file *file)
>  		kfree(r);
>  	}
>  
> -	list_for_each_entry_safe(t, next_t, &client->transaction_list, link)
> +	list_for_each_entry_safe(t, next_t, &client->transaction_list, link) {
>  		fw_cancel_transaction(client->device->card, &t->transaction);
> +		kfree(t);
> +	}

Maybe turn transactions into refcounted objects and get and put them?

>  	/* FIXME: We should wait for the async tasklets to stop
>  	 * running before freeing the memory. */

And the events too?
-- 
Stefan Richter
-=====-=-=== --== -===-
http://arcgraph.de/sr/



