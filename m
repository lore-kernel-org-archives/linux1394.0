Date: Mon, 19 Mar 2012 23:07:50 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] Implement raw1394_iso_recv_flush() on Juju
Message-ID: <20120319230750.4d10ff59@stein>
In-Reply-To: <4F67A022.7040008@ladisch.de>
References: <4F5E607B.1010109@ladisch.de> <20120317112224.68de1303@stein>
	<4F6622CC.4080704@ladisch.de> <4F66242F.8090504@ladisch.de>
	<20120318224922.33d93f74@stein> <4F66F5ED.2090206@ladisch.de>
	<20120319142401.37312ea7@stein> <4F67A022.7040008@ladisch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net, Alexander Neundorf <neundorf@kde.org>

On Mar 19 Clemens Ladisch wrote:
[...]
>  int fw_iso_recv_flush(fw_handle_t handle)
>  {
> -	/* FIXME: huh, we'll need kernel support here... */
> +#ifdef FW_CDEV_IOC_FLUSH_ISO /* added in kernel 3.4 */
> +	struct fw_cdev_flush_iso flush;
> 
> +	flush.handle = handle->iso.kernel_handle;
> +	return ioctl(handle->iso.fd, FW_CDEV_IOC_FLUSH_ISO, &flush);
> +#else
>  	return 0;
> +#endif /* defined(FW_CDEV_IOC_FLUSH_ISO) */

Committed to libraw1394.git, 'iso-flush' branch.  'master' branch will be
fast-forwarded to this as soon as mainline kernel has got this ioctl.
-- 
Stefan Richter
-=====-===-- --== =--==
http://arcgraph.de/sr/



