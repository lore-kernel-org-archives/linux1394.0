From: Jim Radford <radford@blackbean.org>
Subject: Re: [PATCH] 1/2 request_module support
Message-ID: <20040111165117.GA17998@blackbean.org>
References: <20040110191503.GA32337@blackbean.org> <4000B36D.7090103@bitplanet.net>
Mime-Version: 1.0
In-Reply-To: <4000B36D.7090103@bitplanet.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jan 11 08:52:01 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian H?gsberg <krh@bitplanet.net>
Cc: linux1394-devel@lists.sourceforge.net

On Sun, Jan 11, 2004 at 03:22:37AM +0100, Kristian H?gsberg wrote:
> Jim Radford wrote:
> >The linux1394 core subverts normal module loading semantics for
> >raw1394, video1394, etc. by registering chardev for all of these
> >potential sub devices without re-providing the standard module
> >loading semantics.  This patch attempts to fix this.

> It's a good idea, but for 2.6 we should just retire the current char
> dispatch mechanism and use the new cdev API instead (see
> http://lwn.net/Articles/49684).  I've just done this and committed
> it to trunk.

For 2.6 that is clearly the way to go.   

Thanks,
-Jim



