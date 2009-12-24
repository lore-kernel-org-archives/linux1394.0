Message-ID: <4B3371BE.1010808@s5r6.in-berlin.de>
Date: Thu, 24 Dec 2009 14:50:54 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: core: add fw_csr_string() helper function
References: <1261652397.2931.1351604549@webmail.messagingengine.com>
In-Reply-To: <1261652397.2931.1351604549@webmail.messagingengine.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

Clemens Ladisch wrote:
> The core (sysfs attributes), the firedtv driver, and possible future
> drivers all read strings from some configuration ROM directory.  Factor
> out the generic code from show_text_leaf() into a new helper function,
> modified slightly to handle arbitrary buffer sizes.
> 
> Signed-off-by: Clemens Ladisch <clemens@ladisch.de>
> ---
> The firedtv part is untested.
> 
>  drivers/firewire/core-device.c          |  110 ++++++++++++++++--------
>  drivers/media/dvb/firewire/firedtv-fw.c |   39 +-------
>  include/linux/firewire.h                |    2
>  3 files changed, 84 insertions(+), 67 deletions(-)

Looks good to me.  I will test it soon and commit it sooner than later
if it works out well.

A pro pos commit:  I will probably have to open different branches at
linux1394-2.6.git for pre-2.6.33 and post-2.6.33 stuff.  That might
become awkward if you want to consume linux1394-2.6.git as base of your
own development.  Or I split your patch into firewire-core part and
firedtv part and submit the former already during the 2.6.33-rc
timeframe; then you could follow just the branch that is meant for the
quick route to Linus.  Do you care?

By the way,

[...]
> --- a/drivers/media/dvb/firewire/firedtv-fw.c
> +++ b/drivers/media/dvb/firewire/firedtv-fw.c
[...]
>  static int node_probe(struct device *dev)
>  {
>  	struct firedtv *fdtv;
> -	__be32 name[MAX_MODEL_NAME_LEN];
> +	char name[MAX_MODEL_NAME_LEN];
>  	int name_len, err;
>  
> -	name_len = model_name(fw_unit(dev)->directory, name);
> +	name_len = fw_csr_string(fw_unit(dev)->directory, CSR_MODEL,
> +				 name, sizeof(name));
>  
> -	fdtv = fdtv_alloc(dev, &backend, (char *)name, name_len);
> +	fdtv = fdtv_alloc(dev, &backend, name, name_len >= 0 ? name_len : 0);
>  	if (!fdtv)
>  		return -ENOMEM;

the possibility of name_len == 0 points out a bug in firedtv if it is
confronted with a model whose firmware does not provide a model name
text leaf:  The ieee1394 backend will crash with a NULL pointer
dereference, while the firewire-core backend (before and after your
patch) will cause firedtv-dvb.c::fdtv_alloc() to treat the device as a
DVB-S2 model.  Such firmwares probably do not exist, but I am going to
fix that up nevertheless.

The firewire-core backend of firedtv (before and after your patch) is
also unable to handle a firmware with model name text leaf provided
indirectly via descriptor directory, as specified in IEEE 1212-2001
figure 27.  I have no clue whether the ieee1394 backend or more
precisely ieee1394's nodemgr and csr1212 components support that.
-- 
Stefan Richter
-=====-==--= ==-- ==---
http://arcgraph.de/sr/



