Message-ID: <417387375.12225@ustc.edu.cn>
Date: Wed, 30 Jul 2008 11:07:31 +0800
From: JiSheng Zhang <jszhang3@mail.ustc.edu.cn>
Subject: Re: [PATCH] firewire:queue the right number of data
Message-ID: <20080730110731.74cc0987@debian>
In-Reply-To: <417259719.32138@ustc.edu.cn>
References: <416453059.30160@ustc.edu.cn> <48834500.2050507@s5r6.in-berlin.de>
	<1217228630.13961.25.camel@pisces.mit.edu>
	<488DA7DD.7050309@s5r6.in-berlin.de>
	<488DA97D.6020603@s5r6.in-berlin.de> <417259719.32138@ustc.edu.cn>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>
Cc: =?UTF-8?B?S3Jpc3RpYW4gSMO4Z3NiZXJn?= <krh@bitplanet.net>, Stefan Richter <stefanr@s5r6.in-berlin.de>, linux 1394 development list <linux1394-devel@lists.sourceforge.net>, Mikael Pettersson <mikpe@it.uu.se>

IMHO, if libdc1394 perform block transactions in the future, it will need be
patched, or it will lost data. 

As for libdc1394 generally only perform 4 bytes read, it will be safe to
use u.response.r.data instead of u.response.buffer with and without the
bug fix.

Regards,
JiSheng





