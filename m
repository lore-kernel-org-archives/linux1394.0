Date: Sun, 24 Jun 2012 12:08:25 +0400
From: Igor Kuzmin <parafin@ximea.com>
Subject: Re: suggestion to change 2 things in libraw1394's isochronous
	buffer handling
Message-ID: <20120624120825.62f888f2@darkhorse>
In-Reply-To: <20120624011754.20b5c7e2@stein>
References: <20120622144801.47c9866a@darkhorse> <20120622140723.5e7d18db@stein>
	<4FE46451.4000708@ladisch.de> <20120622165226.3ac8793b@darkhorse>
	<4FE46EFD.7010408@ladisch.de> <20120622171506.5129f9fc@stein>
	<20120624011754.20b5c7e2@stein>
MIME-Version: 1.0
Content-Type: text/plain; charset="US-ASCII"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Great, thanx!

On Sun, 24 Jun 2012 01:17:54 +0200
Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:

> Igor,
> 
> I now tested both of your changes with FFADO and one audio device, and with
> Kino and dvgrab and one SD DV camcorder, conveniently only on Texas
> Instruments controllers though.  This went well as expected, so I pushed
> the changes and a janitorial follow-up (included below) to libraw1394.git
> at git.kernel.org.
> 
> If nobody complains in the next few days, I will release this in v2.1.0.
> (I hope the system clock related pending libraw1394 API update proves its
> worth soon so that I can cut the 2.1 release.)
> 
> Thanks for the submission.  And thanks to Clemens for commenting on the
> alignment question.
> 
> -------- 8< --------
> Date: Sun, 24 Jun 2012 00:46:37 +0200
> Subject: Remove now unused code
> 
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> ---
>  src/fw-iso.c |   28 ++--------------------------
>  1 file changed, 2 insertions(+), 26 deletions(-)
> 
> diff --git a/src/fw-iso.c b/src/fw-iso.c
> index 0d2039d..d967bca 100644
> --- a/src/fw-iso.c
> +++ b/src/fw-iso.c
> @@ -437,18 +437,6 @@ int fw_iso_recv_flush(fw_handle_t handle)
>  	return ioctl(handle->iso.fd, FW_CDEV_IOC_FLUSH_ISO, &flush);
>  }
>  
> -static unsigned int
> -round_to_power_of_two(unsigned int value)
> -{
> -	unsigned int pot;
> -
> -	pot = 1;
> -	while (pot < value)
> -		pot <<= 1;
> -
> -	return pot;
> -}
> -
>  static int
>  iso_init(fw_handle_t handle, int type,
>  	 raw1394_iso_xmit_handler_t xmit_handler,
> @@ -461,25 +449,13 @@ iso_init(fw_handle_t handle, int type,
>  {
>  	struct fw_cdev_create_iso_context create;
>  	struct epoll_event ep;
> -	int retval, prot;
> +	int retval;
>  
>  	if (handle->iso.fd != -1) {
>  		errno = EBUSY;
>  		return -1;
>  	}
>  
> -	switch (type) {
> -	case FW_CDEV_ISO_CONTEXT_TRANSMIT:
> -		prot = PROT_READ | PROT_WRITE;
> -		break;
> -	case FW_CDEV_ISO_CONTEXT_RECEIVE:
> -		prot = PROT_READ | PROT_WRITE;
> -		break;
> -	default:
> -		errno = EINVAL;
> -		return -1;
> -	}
> -
>  	/* set irq_interval from < 1 to default values like ieee1394 rawiso */
>  	if (irq_interval < 0)
>  		irq_interval = buf_packets / 4;
> @@ -538,7 +514,7 @@ iso_init(fw_handle_t handle, int type,
>  
>  	handle->iso.buffer =
>  		mmap(NULL, buf_packets * handle->iso.max_packet_size,
> -		     prot, MAP_SHARED, handle->iso.fd, 0);
> +		     PROT_READ | PROT_WRITE, MAP_SHARED, handle->iso.fd, 0);
>  
>  	if (handle->iso.buffer == MAP_FAILED) {
>  		close(handle->iso.fd);
> -- 
> 1.7.10.2
> 
> 
> -- 
> Stefan Richter
> -=====-===-- -==- ==---
> http://arcgraph.de/sr/



