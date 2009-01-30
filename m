Message-ID: <4983143A.6000900@s5r6.in-berlin.de>
Date: Fri, 30 Jan 2009 15:52:42 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: fw_new_handle never returns NULL neither when the devices couldn't
	be accessed
References: <1233319613.3676.17.camel@xqueralt>
In-Reply-To: <1233319613.3676.17.camel@xqueralt>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Xavier Queralt Mateu <xqueralt@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net

Xavier Queralt Mateu wrote:
> http://bugzilla.gnome.org/show_bug.cgi?id=566121
...
> With the attached patch the fw_new_handle will return NULL when no ports
> could be opened. This will preserve the old behavior and won't break old
> applications.

Sounds OK.  Remember though that we can't restore old behaviour to
100.0%.  The lifetime of /dev/raw1394 is tied to the lifetime of the
raw1394 driver (if /dev/raw1394 is managed by udev), while /dev/fw*'s
lifetimes are tied to the lifetimes of FireWire nodes.

> --- a/src/fw.c
> +++ b/src/fw.c
> @@ -464,6 +464,11 @@ fw_handle_t fw_new_handle(void)
>  
>  	scan_devices(handle);
>  
> +	if (!handle->port_count) {
> +                free(handle);
> +                return NULL;
> +        }
> +
>  	return handle;
>  
>   out_inotify:

This unnecessarily leaves some file descriptors open.   Better would be

+	if (!handle->port_count) /* or if (handle->port_count == 0) */
+		goto out_inotify;

 	return handle;

or simpler

+	if (handle->port_count > 0)
+		return handle;
-	return handle;

  out_inotify:

-- 
Stefan Richter
-=====-==--= ---= ====-
http://arcgraph.de/sr/



