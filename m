Subject: Re: video1394 failure
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <1072096257.634.33.camel@spiff>
References: <1072096257.634.33.camel@spiff>
Message-Id: <1072106298.28370.252.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Dec 22 07:19:00 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Damien Douxchamps <d.douxchamps@tele.ucl.ac.be>
Cc: linux 1394 development list <linux1394-devel@lists.sourceforge.net>, libdc1394-devel <libdc1394-devel@lists.sourceforge.net>

I suppose it is time to commit that ioctl patch to libdc1394. I have
been hesitating due to lack of backwards compatibility, but since kernel
2.4.22 IIRC there is backwards compatibility. So, if we decide this is
okay, next version of libdc1394 will require certain kernel versions.

(same goes for dv1394 header in libdv, btw)

On Mon, 2003-12-22 at 07:30, Damien Douxchamps wrote:
> Hi all,
> 
> I just switched to kernel 2.6.0 and now the video capture does not work
> anymore. The following command at line 286 of dc1394_capture.c fails:
> 
> ioctl(camera->dma_fd, VIDEO1394_LISTEN_CHANNEL, &vmmap)
> 
> Is there something special to do to make video1394 work with 2.6.0? If I
> use the same configuration with 2.4.22 it works well... Modules do not
> report any problems when loaded in both cases.
> 
> I have attached the content of /var/log/messages after unloading the
> video1394 module, as I've never seen this kind of output before (AFAIK,
> it could just as well be just a 2.6.0 normal output)
> 
> Any idea what's going on?
> 
> Damien




