Message-ID: <27dd34e60812102018w7b782842gef00ab39bdd840aa@mail.gmail.com>
Date: Wed, 10 Dec 2008 20:18:03 -0800
From: "Dan Dennedy" <dan@dennedy.org>
Sender: ddennedy@gmail.com
Subject: Re: Iterating the FFADO iso handlers on Juju
In-Reply-To: <20081210223752.GU2348@ltw.loris.tv>
MIME-Version: 1.0
References: <20081210223752.GU2348@ltw.loris.tv>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Adrian Knoth <adi@drcomp.erfurt.thur.de>
Cc: linux1394-devel@lists.sourceforge.net, ffado-devel@lists.sf.net

On Wed, Dec 10, 2008 at 2:37 PM, Adrian Knoth <adi@drcomp.erfurt.thur.de> wrote:
> Hi!

heya

> I guess I've tracked down the last remaining issue we had on the "Why
> doesn't FFADO work on Juju?" list: the iso handlers were not iterated.
>
> Iterating the handlers from FFADO's point of view means monitoring the
> FD for POLLIN and then call iterate:
>
>        if(m_poll_fds_shadow[i].revents & (POLLIN)) {
>            m_IsoHandler_map_shadow[i]->iterate(ctr_at_poll_return);
>
> It turned out that these events were always zero (0), indicating they're
> monitoring the wrong fd.

Could be the wrong fd...

> The m_poll_fds_shadow array is initialized as
>
>   m_poll_fds_shadow[cnt].fd = h->getFileDescriptor();
>
> with
>
>   int getFileDescriptor() { return raw1394_get_fd(m_handle);};

Is m_handle always valid when the poll_fs_shadow[].fd is set? If not,
libraw1394 returns -1. Can you put a little trace code or break point
here and see if it is every returning -1?

> The following patch to libraw1394 makes the message go away, though I
> don't know if it's really the way to go (read: Does it break other apps?

Yes, it breaks libavc1394, which is not dependent upon iso.

> Was it right in the first place?)

libiec61883/examples/test-dv.c uses poll() and it works just fine. I
checked libraw1394 to see if there is something special about order of
initalizaton, and the epoll_fd must be set to get a handle
successfully. Furthermore, there is some special setup and handling on
the epoll_fd, but that is not also applied to iso.fd. As they use the
same file/device-node, it not surprising polling the iso.fd works;
however, it is surprising it does not work for you as is. So, I am not
sure what is wrong other than maybe IsoTask::updateShadowMapHelper()
is called at the wrong time.

> diff --git a/src/fw.c b/src/fw.c
> index 03e34a7..b7f5232 100644
> --- a/src/fw.c
> +++ b/src/fw.c
> @@ -520,7 +520,7 @@ int fw_busreset_notify (fw_handle_t handle, int off_on_switch)
>
>  int fw_get_fd(fw_handle_t handle)
>  {
> -       return handle->epoll_fd;
> +       return handle->iso.fd;
>  }
>
>  nodeid_t fw_get_local_id(fw_handle_t handle)

-- 
+-DRD-+



