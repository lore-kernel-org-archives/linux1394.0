From: Ben Collins <bcollins@debian.org>
Subject: Re: bug in ohci1394.c?
Message-ID: <20030306163155.GB6945@phunnypharm.org>
References: <3E66F156.9010502@exavio.com.cn>
Mime-Version: 1.0
In-Reply-To: <3E66F156.9010502@exavio.com.cn>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Mar  6 08:34:03 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Yao <peter@exavio.com.cn>
Cc: linux1394-devel@lists.sourceforge.net

On Thu, Mar 06, 2003 at 02:57:26PM +0800, Peter Yao wrote:
> In 'ohci_soft_reset()@ohci1394.c', soft reset completion
> checking should wait until the bit turns to 0. So i think line
> "	if (reg_read(ohci, OHCI1394_HCControlSet) & 0x00010000)"
> should be changed to
> "       if (!(reg_read(ohci, OHCI1394_HCControlSet) & 0x00010000))".

Good catch. Fixed in trunk and branch.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



