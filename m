Date: Mon, 21 Jun 2010 00:08:15 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: libraw1394 and kernel header files (was [PATCH libraw1394 3/4] Fix
	FCP and ARM source node ID on new firewire backend.)
In-Reply-To: <tkrat.9258e574ea55778b@s5r6.in-berlin.de>
Message-ID: <tkrat.9d6397634f2ffc70@s5r6.in-berlin.de>
References: <tkrat.ba0692c55cd50593@s5r6.in-berlin.de>
	<tkrat.36a6d832c9b47414@s5r6.in-berlin.de>
	<tkrat.9258e574ea55778b@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On 20 Jun, Stefan Richter wrote:
> The bug is fixed by a kernel ABI extension in Linux 2.6.36.  This libraw1394 change
> implements libraw1394's counterpart to this ABI extension.  In order for the fix to be
> in effect, kernel-headers 2.6.36 or later are required at build time of libraw1394
> and kernel 2.6.36 or later is of course required at runtime.
[...]
> +#ifdef FW_CDEV_EVENT_REQUEST2
> +#define IMPLEMENTED_CDEV_ABI_VERSION	4
> +#else
>  #define IMPLEMENTED_CDEV_ABI_VERSION	2
> +#endif
[...]
> +#ifdef FW_CDEV_EVENT_REQUEST2 /* added in kernel 2.6.36 */
> +	case FW_CDEV_EVENT_REQUEST2:
> +		ac = u64_to_ptr(u->request.closure);
> +		return ac->callback(handle, ac, u->request2.tcode,
> +				    u->request2.offset,
> +				    u->request2.source_node_id,
> +				    u->request2.handle,
> +				    u->request2.length, u->request2.data);
> +#endif

This #ifdef'ery adds visual clutter to the code and somewhat increases
the danger of compile-time bugs.  (I test compilation with older headers
when I add a feature but might forget to do so at subsequent changes.)

Also, and more importantly, people who update libraw1394 from source but
have old kernel headers installed and are not aware of libraw1394's
--with-fw-dir=<dir> configure switch will miss the feature updates.

Should we do it like libdc1394 (and like libraw1394's raw1394 backend)
and bundle the kernel headers in the libraw1394 source repository and
tarballs?
-- 
Stefan Richter
-=====-==-=- -==- =-=--
http://arcgraph.de/sr/




