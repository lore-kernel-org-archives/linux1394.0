Subject: Re: [PATCH] firewire:queue the right number of data
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <20080730110731.74cc0987@debian>
References: <416453059.30160@ustc.edu.cn> <48834500.2050507@s5r6.in-berlin.de>
	<1217228630.13961.25.camel@pisces.mit.edu>
	<488DA7DD.7050309@s5r6.in-berlin.de>
	<488DA97D.6020603@s5r6.in-berlin.de>
	<417259719.32138@ustc.edu.cn>  <20080730110731.74cc0987@debian>
Date: Tue, 29 Jul 2008 20:17:04 -0700
Message-Id: <1217387824.6092.6.camel@pisces.mit.edu>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: JiSheng Zhang <jszhang3@mail.ustc.edu.cn>
Cc: gsberg <krh@bitplanet.net>, Stefan Richter <stefanr@s5r6.in-berlin.de>, linux 1394 development list <linux1394-devel@lists.sourceforge.net>, Mikael Pettersson <mikpe@it.uu.se>

On Wed, 2008-07-30 at 11:07 +0800, JiSheng Zhang wrote:
> As for libdc1394 generally only perform 4 bytes read, it will be safe to
> use u.response.r.data instead of u.response.buffer with and without the
> bug fix.

Yes, agreed.

-David




