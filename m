Message-ID: <27dd34e60901142123s4ad77bdbibd5cc5c32bf69da9@mail.gmail.com>
Date: Wed, 14 Jan 2009 21:23:54 -0800
From: "Dan Dennedy" <dan@dennedy.org>
Sender: ddennedy@gmail.com
Subject: Re: [PATCH libraw1394 fix] Set errno = ENOSYS in unimplemented
	functions
In-Reply-To: <tkrat.6732029310e0d2cc@s5r6.in-berlin.de>
MIME-Version: 1.0
References: <tkrat.6732029310e0d2cc@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Sun, Jan 11, 2009 at 1:39 PM, Stefan Richter
<stefanr@s5r6.in-berlin.de> wrote:
> Most of them do this already, only a few missed it.
>
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>

Merged and pushed to dennedy.org git tree.

Signed-off-by: Dan Dennedy <dan@dennedy.org>

> ---
>  src/fw.c |    5 +++++
>  1 files changed, 5 insertions(+), 0 deletions(-)
>
> diff --git a/src/fw.c b/src/fw.c
> index 3f5d806..ba3a807 100644
> --- a/src/fw.c
> +++ b/src/fw.c
> @@ -1104,6 +1104,7 @@ fw_start_async_stream(fw_handle_t handle, unsigned int channel,
>                           unsigned long rawtag)
>  {
>        /* FIXME: implement this? */
> +       errno = ENOSYS;
>        return -1;
>  }
>
> @@ -1115,6 +1116,7 @@ fw_start_async_send(fw_handle_t handle,
>                         quadlet_t *data, unsigned long rawtag)
>  {
>        /* FIXME: implement this? */
> +       errno = ENOSYS;
>        return -1;
>  }
>
> @@ -1233,6 +1235,7 @@ fw_async_stream(fw_handle_t handle, unsigned int channel,
>                     size_t length, quadlet_t *data)
>  {
>        /* FIXME: implement this? */
> +       errno = ENOSYS;
>        return -1;
>  }
>
> @@ -1243,6 +1246,7 @@ fw_async_send(fw_handle_t handle,
>                   quadlet_t *data)
>  {
>        /* FIXME: implement this? */
> +       errno = ENOSYS;
>        return -1;
>  }
>
> @@ -1284,6 +1288,7 @@ int
>  fw_update_config_rom(fw_handle_t handle, const quadlet_t *new_rom,
>                          size_t size, unsigned char rom_version)
>  {
> +       errno = ENOSYS;
>        return -1;
>  }
>
> --
> 1.6.0.6
>
>
> --
> Stefan Richter
> -=====-==--= ---= -=-==
> http://arcgraph.de/sr/
>
>



