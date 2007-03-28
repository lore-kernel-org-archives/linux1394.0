Message-ID: <460AAB69.8080608@s5r6.in-berlin.de>
Date: Wed, 28 Mar 2007 19:52:41 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] Fix the range check for the queue_iso payload pointer.
References: <1175045741643-git-send-email-krh@redhat.com>
In-Reply-To: <1175045741643-git-send-email-krh@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

Kristian Høgsberg wrote:
> @@ -626,7 +626,7 @@ static int ioctl_queue_iso(struct client *client, void __user *arg)
>  	 * and the request.data pointer is ignored.*/
>  
>  	payload = (unsigned long)request.data - client->vm_start;
> -	payload_end = payload + (client->buffer.page_count << PAGE_SHIFT);
> +	payload_end = client->buffer.page_count << PAGE_SHIFT;
>  	if (request.data == 0 || client->buffer.pages == NULL ||
>  	    payload >= payload_end) {
>  		payload = 0;

Is the check
		if (payload + u.packet.payload_length > payload_end)
			return -EINVAL;
further down still correct?

And isn't there a better name than payload_end?
payload_limit or buffer_limit or whatever...
-- 
Stefan Richter
-=====-=-=== --== ===--
http://arcgraph.de/sr/



