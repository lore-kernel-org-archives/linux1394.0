From: Ben Collins <bcollins@debian.org>
Subject: Re: Fw: 2.6.5-rc3 panic - hpsb_packet_sent
Message-ID: <20040330214319.GE13168@phunnypharm.org>
References: <20040330132938.722fb276.akpm@osdl.org>
Mime-Version: 1.0
In-Reply-To: <20040330132938.722fb276.akpm@osdl.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar 30 13:50:01 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew Morton <akpm@osdl.org>
Cc: linux1394-devel@lists.sourceforge.net

> PREEMPT SMP
> CPU: 0
> EIP:	0060:[<f8a0fa27>]	Not tainted
> EFLAGS: 00010047 (2.6.5-rc3)
> EIP is at hpsb_packet_sent+0x27/0x90 [ieee1394]
> eax: 00100100 ebx: f2bf8000 ecx: db550ec0 edx: 00200200
> esi: 00000001 edi: db550ec0 ebp: f2bfa078 esp: c042df14
> ds: 007b es: 007b ss: 0068

Known bug, fixed in our repo. I need to take some time to sync with
Linus.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



