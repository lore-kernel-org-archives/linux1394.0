Message-ID: <4000B36D.7090103@bitplanet.net>
From: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
MIME-Version: 1.0
Subject: Re: [PATCH] 1/2 request_module support
References: <20040110191503.GA32337@blackbean.org>
In-Reply-To: <20040110191503.GA32337@blackbean.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jan 10 18:24:00 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jim Radford <radford@blackbean.org>
Cc: linux1394-devel@lists.sourceforge.net

Jim Radford wrote:
> The linux1394 core subverts normal module loading semantics for
> raw1394, video1394, etc. by registering chardev for all of these
> potential sub devices without re-providing the standard module loading
> semantics.  This patch attempts to fix this.  

It's a good idea, but for 2.6 we should just retire the current char 
dispatch mechanism and use the new cdev API instead (see 
http://lwn.net/Articles/49684).  I've just done this and committed it to 
trunk.

Kristian



