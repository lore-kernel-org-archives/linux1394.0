Date: Sun, 31 Jan 2010 12:29:39 +0000
From: "Dr. David Alan Gilbert" <dave@treblig.org>
Subject: Re: [PATCH libraw1394] Fix documentation of return values of
	raw1394_start_ family of functions
Message-ID: <20100131122939.GA845@gallifrey>
References: <20100131015418.GA8312@gallifrey>
	<27dd34e61001301826p460d921aid20842cb1f917505@mail.gmail.com>
	<4B65522D.9000704@s5r6.in-berlin.de>
	<tkrat.5be5e27d27a563c5@s5r6.in-berlin.de>
MIME-Version: 1.0
In-Reply-To: <tkrat.5be5e27d27a563c5@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>

* Stefan Richter (stefanr@s5r6.in-berlin.de) wrote:
> If running on top of the raw1394 kernel driver (any kernel version) or
> on top of firewire-core (kernel version <= 2.6.29), raw1394_start_*
> functions will return a value > 0 on success, not == 0.  Only with
> firewire-core of kernel 2.6.30 or later, == 0 is returned on success.
> 
> The exact value depends on which driver is used, on CPU architecture,
> and on request payload size in case of some types of requests.  In any
> case, only that the value is > or == 0 on success (but == -1 on
> failure) is significant to libraw1394 client applications.
> 
> This mismatch between documentation and implementation was already
> present in older libraw1394 versions, including v1.x.  For the time
> being, do not change the implementation, only adjust the documentation.

Thanks, I guess the change to the implementation would be as simple:

for example in the ieee1394_start_read the:

        return (int)write(handle->fd, &req, sizeof(req));

could change to:

        return -(write(handle->fd, &req, sizeof(req))!=sizeof(req));

I suppose in the original code the write() could in principal write nothing,
return 0 and by the current definition that would be success.

Dave

> 
> Reported-by: Dr. David Alan Gilbert
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> ---
>  src/raw1394.h |   14 +++++++-------
>  1 files changed, 7 insertions(+), 7 deletions(-)
> 
> diff --git a/src/raw1394.h b/src/raw1394.h
> index 99d8d40..762276f 100644
> --- a/src/raw1394.h
> +++ b/src/raw1394.h
> @@ -849,7 +849,7 @@ int raw1394_phy_packet_write (raw1394handle_t handle, quadlet_t data);
>   *
>   * examples of physical requests are linkon, physicalconfigurationpacket, etc.
>   *
> - * Returns: 0 on success or -1 on failure (sets errno)
> + * Returns: >= 0 on success or -1 on failure (sets errno)
>   **/
>  int raw1394_start_phy_packet_write(raw1394handle_t handle, 
>          quadlet_t data, unsigned long tag);
> @@ -873,7 +873,7 @@ int raw1394_start_phy_packet_write(raw1394handle_t handle,
>   * that uniquely identifies this transaction (e.g. a struct pointer casted to
>   * unsigned long).
>   *
> - * Returns: 0 on success or -1 on failure (sets errno)
> + * Returns: >= 0 on success or -1 on failure (sets errno)
>   **/
>  int raw1394_start_read(raw1394handle_t handle, nodeid_t node, nodeaddr_t addr,
>                         size_t length, quadlet_t *buffer, unsigned long tag);
> @@ -897,7 +897,7 @@ int raw1394_start_read(raw1394handle_t handle, nodeid_t node, nodeaddr_t addr,
>   * that uniquely identifies this transaction (e.g. a struct pointer casted to
>   * unsigned long).
>   *
> - * Returns: 0 on success or -1 on failure (sets errno)
> + * Returns: >= 0 on success or -1 on failure (sets errno)
>   **/
>  int raw1394_start_write(raw1394handle_t handle, nodeid_t node, nodeaddr_t addr,
>                          size_t length, quadlet_t *data, unsigned long tag);
> @@ -921,7 +921,7 @@ int raw1394_start_write(raw1394handle_t handle, nodeid_t node, nodeaddr_t addr,
>   * that uniquely identifies this transaction (e.g. a struct pointer casted to
>   * unsigned long).
>   *
> - * Returns: 0 on success or -1 on failure (sets errno)
> + * Returns: >= 0 on success or -1 on failure (sets errno)
>   **/
>  int raw1394_start_lock(raw1394handle_t handle, nodeid_t node, nodeaddr_t addr,
>                         unsigned int extcode, quadlet_t data, quadlet_t arg,
> @@ -946,7 +946,7 @@ int raw1394_start_lock(raw1394handle_t handle, nodeid_t node, nodeaddr_t addr,
>   * that uniquely identifies this transaction (e.g. a struct pointer casted to
>   * unsigned long).
>   *
> - * Returns: 0 on success or -1 on failure (sets errno)
> + * Returns: >= 0 on success or -1 on failure (sets errno)
>   **/
>  int raw1394_start_lock64(raw1394handle_t handle, nodeid_t node, nodeaddr_t addr,
>                         unsigned int extcode, octlet_t data, octlet_t arg,
> @@ -966,7 +966,7 @@ int raw1394_start_lock64(raw1394handle_t handle, nodeid_t node, nodeaddr_t addr,
>   * Passes custom tag.  Use pointer to raw1394_reqhandle if you use the standard
>   * tag handler.
>   *
> - * Returns: 0 on success or -1 on failure (sets errno)
> + * Returns: >= 0 on success or -1 on failure (sets errno)
>   **/
>  int raw1394_start_async_stream(raw1394handle_t handle, unsigned int channel,
>                                 unsigned int tag, unsigned int sy,
> @@ -995,7 +995,7 @@ int raw1394_start_async_stream(raw1394handle_t handle, unsigned int channel,
>   * Do not use that function, unless you really know, what you do! Sending 
>   * corrupt packet may lead to weird results.
>   *
> - * Returns: 0 on success or -1 on failure (sets errno)
> + * Returns: >= 0 on success or -1 on failure (sets errno)
>   **/
>  int raw1394_start_async_send(raw1394handle_t handle,
>                               size_t length, size_t header_length, 
> -- 
> 1.6.4.4
> 
> 
> -- 
> Stefan Richter
> -=====-==-=- ---= =====
> http://arcgraph.de/sr/
> 
-- 
 -----Open up your eyes, open up your mind, open up your code -------   
/ Dr. David Alan Gilbert    | Running GNU/Linux on Alpha,68K| Happy  \ 
\ gro.gilbert @ treblig.org | MIPS,x86,ARM,SPARC,PPC & HPPA | In Hex /
 \ _________________________|_____ http://www.treblig.org   |_______/



