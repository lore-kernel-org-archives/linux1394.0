Subject: Re: [2.6 patch] eth1394: remove an inline
From: Steve Kinneberg <kberg@pobox.com>
In-Reply-To: <20040713002720.GD4701@fs.tum.de>
References: <20040713002720.GD4701@fs.tum.de>
Message-Id: <1089690079.2725.40.camel@dell>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jul 12 20:49:41 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Adrian Bunk <bunk@fs.tum.de>
Cc: Ben Collins <bcollins@debian.org>, linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

On Mon, 2004-07-12 at 17:27, Adrian Bunk wrote:
> Trying to compile drivers/ieee1394/eth1394.c with gcc 3.4 and
>   # define inline         __inline__ __attribute__((always_inline))
> results in the following compile error:
> 
> <--  snip  -->
> 
> ...
>   CC      drivers/ieee1394/eth1394.o
> drivers/ieee1394/eth1394.c: In function `eth1394_remove':
> drivers/ieee1394/eth1394.c:189: sorry, unimplemented: inlining failed in 
> call to 'purge_partial_datagram': function body not available
> drivers/ieee1394/eth1394.c:403: sorry, unimplemented: called from here
> make[2]: *** [drivers/ieee1394/eth1394.o] Error 1
> 
> <--  snip  -->

Thanks.  Patch committed.
-- 
Steve Kinneberg




