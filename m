Message-ID: <44FDDD83.1010803@s5r6.in-berlin.de>
Date: Tue, 05 Sep 2006 22:26:43 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: 2.6.18-rc5-mm1 + all hotfixes -- INFO: possible recursive locking
	detected
References: <a44ae5cd0609051037k47d1ad7dsa8276dc0cec416bf@mail.gmail.com>	
	<20060905111306.80398394.akpm@osdl.org>
	<a44ae5cd0609051249y767eed58ja1fe1b27858f5cd@mail.gmail.com>
	<44FDDBE7.1040906@s5r6.in-berlin.de>
In-Reply-To: <44FDDBE7.1040906@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Miles Lane <miles.lane@gmail.com>
Cc: Andrew Morton <akpm@osdl.org>, linux1394-devel@lists.sourceforge.net, LKML <linux-kernel@vger.kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>

I wrote:
[...]
> Now open patches/series in an editor. Find the ieee1394 patches. Move
> all of them to the bottom of the series file. Save it. You can now
> revert each 1394 patch by
> $ quilt pop

(Repeat until git-ieee1394.patch was removed.)

> Build the kernel as usual.

(Of course you just need to build, install, and reload the kernel
modules if you have ieee1394 configured as module.)
-- 
Stefan Richter
-=====-=-==- =--= --=-=
http://arcgraph.de/sr/



