Subject: Re: [PATCH] firewire:queue the right number of data
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <20080730105253.272a302e@debian>
References: <416453059.30160@ustc.edu.cn> <48834500.2050507@s5r6.in-berlin.de>
	<1217228630.13961.25.camel@pisces.mit.edu>
	<488DA7DD.7050309@s5r6.in-berlin.de>
	<488DA97D.6020603@s5r6.in-berlin.de>
	<417259719.32138@ustc.edu.cn>  <20080730105253.272a302e@debian>
Date: Tue, 29 Jul 2008 20:14:51 -0700
Message-Id: <1217387691.6092.5.camel@pisces.mit.edu>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: JiSheng Zhang <jszhang3@mail.ustc.edu.cn>
Cc: Kristian =?ISO-8859-1?Q?H=F8gsberg?= <krh@bitplanet.net>, Stefan Richter <stefanr@s5r6.in-berlin.de>, linux 1394 development list <linux1394-devel@lists.sourceforge.net>, Mikael Pettersson <mikpe@it.uu.se>

On Wed, 2008-07-30 at 10:52 +0800, JiSheng Zhang wrote:

> > However, it would be safe for us to continue the duplication in the case
> > of quadlet-sized reads.  That would allow apps that depended on the bug
>
> what about just patch libdc1394?

Well, libdc1394 will definitely be patched.  The goal here is to keep
_old_ versions of libdc1394 working with the new kernel.

Preserving this duplication of the 4 bytes also has the bonus of
allowing a patched libdc1394 to keep working with the old, unpatched
kernel (at least for 4 byte reads).

Since libdc1394 only rarely uses multi-quadlet reads, I am not too
worried about breaking them on old libdc1394 or old kernel, since they
were broken already in many cases.

-David




