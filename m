From: Ben Collins <bcollins@debian.org>
Subject: Re: Bug in hpsb_make_writepacket
Message-ID: <20021104231449.GF586@phunnypharm.org>
References: <3DC6D9F4.6060906@ict.tuwien.ac.at>
Mime-Version: 1.0
In-Reply-To: <3DC6D9F4.6060906@ict.tuwien.ac.at>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Nov  4 15:18:06 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Manfred Weihs <weihs@ict.tuwien.ac.at>
Cc: Linux1394 devel <linux1394-devel@lists.sourceforge.net>

On Mon, Nov 04, 2002 at 09:35:00PM +0100, Manfred Weihs wrote:
> I found a bug in ieee1394_transactions.c (in the functions 
> hpsb_make_writepacket and hpsb_make_readpacket). The fix is appended 
> (for revision 657).
> 
> The problem is, that the length was always increased to the next 
> multiple of 4. Therefore it was not possible to (for example) send a 
> write block request with length 5 or a read block request with length 10.
> There was another issue in hpsb_make_writepacket: We always wrote zero 
> to the first quadlet _after_ the allocated data buffer. That is very 
> dangerous.

Thanks for the patch.

> BTW another question: Why did we remove the hpsb_make_writebpacket and 
> hpsb_make_reqdbpacket functions? Why not allow a driver to send block 
> requests with size 4? I know, that it does not make much sense to send 
> block requests, if we can use a quadlet request; but if a driver 
> developer decides, that he wants to use block requests even with length 
> 4, why not?


If you can give me a good reason to complicate the functions exposed to
the drivers, then I'll reconsider the change. My intention is to cleanup
the functions exposed to the drivers, so they have to think less (before
drivers were doing an if to see if they wanted readq/readb functions).

As nice as it may be to do what you suggest, without a real reason, I
don't see the need.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



