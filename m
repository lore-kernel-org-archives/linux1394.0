From: Ben Collins <bcollins@debian.org>
Subject: Re: 800Mbps speed of 1394b card not supported?
Message-ID: <20040224151637.GE468@phunnypharm.org>
References: <PDEJKPHHEKKNFMMLJABMEEAECBAA.yongyu.ee@polyu.edu.hk>
Mime-Version: 1.0
In-Reply-To: <PDEJKPHHEKKNFMMLJABMEEAECBAA.yongyu.ee@polyu.edu.hk>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb 24 07:46:03 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Y. Yu" <yongyu.ee@polyu.edu.hk>
Cc: linux1394-devel@lists.sourceforge.net

On Tue, Feb 24, 2004 at 06:37:37PM +0800, Y. Yu wrote:
> Dear all,
> 
> I have two 1394b cards using TI chipset that can do 800Mbps transfer, 
> I connent them directly and use raw interface to transfer data,
> it works fine using kernel 2.6.2 and linux1394 $Rev: 1134, libraw1394 rev 139, unless:
> 
> in Async. mode, when the packet size > 2048, the transfer will fail and the receiving side kernel output like "...DMA packet split..."
> in Iso. mode, when set packet size > 4096, the init fail with "raw1394_iso_recv_init: Cannot allocate memory".
> 
> Is that means the S800 speed is not supported in current driver yet?

The ieee1394 core can support it, but I think libraw1394 (userspace) may
not support it. I know for sure that S800 works with my LaCie drive
(4096 packet size).

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



