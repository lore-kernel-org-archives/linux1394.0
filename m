Message-ID: <45CF28B2.1040300@joow.be>
Date: Sun, 11 Feb 2007 15:31:14 +0100
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: [libraw1394 PATCH update] cycle timer read extension for
	libraw1394
References: <45BA5CFD.6070900@joow.be> <45BB27AF.7030007@s5r6.in-berlin.de>
	<45BB2D67.7030608@joow.be> <45BB4A33.4070206@s5r6.in-berlin.de>
	<tkrat.e06f68103e99e517@s5r6.in-berlin.de>
	<45C4DC97.3050101@s5r6.in-berlin.de> <45C4EDF9.7050804@joow.be>
	<tkrat.3d8a1eb382fd87d0@s5r6.in-berlin.de>
In-Reply-To: <tkrat.3d8a1eb382fd87d0@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>

Stefan Richter wrote:
> Here is a proposed change to the libraw1394 part:
> 
> int raw1394_read_cycle_timer(raw1394handle_t handle,
>                              u_int32_t *cycle_timer, u_int64_t *local_time);
> 
> That way we don't need an extra struct raw1394_cycle_timer for
> application programmers. If that is acceptable, I would rename the
> kernel's _raw1394_cycle_timer to raw1394_cycle_timer.
That's ok for me.

Pieter

> 
> The patches were also uploaded to
> http://bugzilla.kernel.org/show_bug.cgi?id=7773
> 
> 
> 
> Date: Fri, 26 Jan 2007 20:56:45 +0100
> From: Pieter Palmers <pieterp@joow.be>
> Subject: cycle timer read extension for libraw1394
> 
> Update by Stefan Richter <stefanr@s5r6.in-berlin.de> :
>   - comments,
>   - fully copied the kernel's ieee1394-ioctl.h,
>   - raw1394_read_cycle_timer change to take three arguments, moved to iso.c,
>   - raw1394_cycle_timer deleted,
>     _raw1394_cycle_timer renamed to raw1394_cycle_timer.
> ---
> 
>  src/ieee1394-ioctl.h |   19 +++++++------------
>  src/iso.c            |   14 ++++++++++++++
>  src/kernel-raw1394.h |   10 ++++++++++
>  src/raw1394.h        |   19 ++++++++++++++++++-
>  4 files changed, 49 insertions(+), 13 deletions(-)
> 
> Index: src/ieee1394-ioctl.h
> ===================================================================
> --- src/ieee1394-ioctl.h	(revision 168)
> +++ src/ieee1394-ioctl.h	(working copy)
> @@ -1,5 +1,7 @@
> -/* Base file for all ieee1394 ioctl's. Linux-1394 has allocated base '#'
> - * with a range of 0x00-0x3f. */
> +/*
> + * Base file for all ieee1394 ioctl's.
> + * Linux-1394 has allocated base '#' with a range of 0x00-0x3f.
> + */
>  
>  #ifndef __IEEE1394_IOCTL_H
>  #define __IEEE1394_IOCTL_H
> @@ -7,14 +9,6 @@
>  #include <linux/ioctl.h>
>  #include <linux/types.h>
>  
> -
> -/* AMDTP Gets 6 */
> -#define AMDTP_IOC_CHANNEL	_IOW('#', 0x00, struct amdtp_ioctl)
> -#define AMDTP_IOC_PLUG		_IOW('#', 0x01, struct amdtp_ioctl)
> -#define AMDTP_IOC_PING		_IOW('#', 0x02, struct amdtp_ioctl)
> -#define AMDTP_IOC_ZAP		_IO ('#', 0x03)
> -
> -
>  /* DV1394 Gets 10 */
>  
>  /* Get the driver ready to transmit video.  pass a struct dv1394_init* as
> @@ -104,8 +98,9 @@
>  	_IOW ('#', 0x27, struct raw1394_iso_packets)
>  #define RAW1394_IOC_ISO_XMIT_SYNC		\
>  	_IO  ('#', 0x28)
> -#define RAW1394_IOC_ISO_RECV_FLUSH              \
> +#define RAW1394_IOC_ISO_RECV_FLUSH		\
>  	_IO  ('#', 0x29)
> +#define RAW1394_IOC_GET_CYCLE_TIMER		\
> +	_IOR ('#', 0x30, struct raw1394_cycle_timer)
>  
> -
>  #endif /* __IEEE1394_IOCTL_H */
> Index: src/raw1394.h
> ===================================================================
> --- src/raw1394.h	(revision 168)
> +++ src/raw1394.h	(working copy)
> @@ -118,7 +118,6 @@
>  	RAW1394_MODIFY_FREE
>  };
>  
> -
>  #ifdef __cplusplus
>  extern "C" {
>  #endif
> @@ -328,6 +327,24 @@
>   **/
>  void raw1394_iso_shutdown(raw1394handle_t handle);
>  
> +/**
> + * raw1394_get_cycle_timer - get the current value of the cycle timer
> + * @handle: libraw1394 handle
> + * @cycle_timer: buffer for Isochronous Cycle Timer, 32 bit wide
> + * @local_time: buffer for local system time in microseconds since Epoch, 64 bit
> + *
> + * Format of the cycle timer register, from MSB to LSB: 7 bits cycleSeconds
> + * (seconds, or number of cycleCount rollovers), 13 bits cycleCount (isochronous
> + * cycles, or cycleOffset rollovers), 12 bits cycleOffset (24.576 MHz clock
> + * ticks, not provided on some hardware). The union of cycleSeconds and
> + * cycleCount is the current cycle number. The nominal duration of a cycle is
> + * 125 microseconds.
> + *
> + * Returns: the error code of the ioctl, or 0 if successful.
> + **/
> +int raw1394_read_cycle_timer(raw1394handle_t handle,
> +                             u_int32_t *cycle_timer, u_int64_t *local_time);
> +
>  typedef int raw1394_errcode_t;
>  #define raw1394_make_errcode(ack, rcode) (((ack) << 16) | rcode)
>  #define raw1394_internal_err(errcode) ((errcode) < 0)
> Index: src/iso.c
> ===================================================================
> --- src/iso.c	(revision 168)
> +++ src/iso.c	(working copy)
> @@ -498,6 +498,20 @@
>  	handle->iso_mode = ISO_INACTIVE;
>  }
>  
> +int raw1394_read_cycle_timer(raw1394handle_t handle,
> +			     u_int32_t *cycle_timer, u_int64_t *local_time)
> +{
> +	int err;
> +	struct raw1394_cycle_timer ctr = { 0 };
> +
> +	err = ioctl(handle->fd, RAW1394_IOC_GET_CYCLE_TIMER, &ctr);
> +	if (!err) {
> +		*cycle_timer = ctr.cycle_timer;
> +		*local_time  = ctr.local_time;
> +	}
> +	return err;
> +}
> +
>  static int _raw1394_iso_recv_packets(raw1394handle_t handle)
>  {
>  	struct raw1394_iso_status *stat = &handle->iso_status;
> Index: src/kernel-raw1394.h
> ===================================================================
> --- src/kernel-raw1394.h	(revision 168)
> +++ src/kernel-raw1394.h	(working copy)
> @@ -177,4 +177,14 @@
>  	__s16 xmit_cycle;
>  };
>  
> +/* argument to RAW1394_IOC_GET_CYCLE_TIMER ioctl */
> +struct raw1394_cycle_timer {
> +	/* contents of Isochronous Cycle Timer register,
> +	   as in OHCI 1.1 clause 5.13 (also with non-OHCI hosts) */
> +	__u32 cycle_timer;
> +
> +	/* local time in microseconds since Epoch,
> +	   simultaneously read with cycle timer */
> +	__u64 local_time;
> +};
>  #endif /* IEEE1394_RAW1394_H */
> 
> 
> 




