From: Ben Collins <bcollins@debian.org>
Subject: Re: PATCH: gasp-666
Message-ID: <20021116050814.GD522@phunnypharm.org>
References: <1037324300.2506.3470.camel@stevek>
Mime-Version: 1.0
In-Reply-To: <1037324300.2506.3470.camel@stevek>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Nov 15 21:10:02 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Thu, Nov 14, 2002 at 05:38:20PM -0800, Steve Kinneberg wrote:
> All,
> Attached is a patch that brings the GASP support in the gasp branch in
> svn up-to-date with what is currently in svn/trunk.  This patch is
> against the trunk branch revision 666.  The eth1394 driver in this patch
> should now work with big-endian machines.

Maybe this is lack of coffee, but can you answer this question for me:

-	host->csr.channels_available_hi = ~0;
+	host->csr.channels_available_hi = 0xfffffffe;  /* pre-alloc ch 31 per 1394-2000 */
	host->csr.channels_available_lo = ~0;

Wouldn't channel 31 be:

	host->csr.channels_available_hi = ~0;
	host->csr.channels_available_lo = 0x7fffffff;

I admit I am just glancing at this from a bitfield perspective, and not
looking at it as channel allocation, but it seems that channels 0-31 are
in lo, and 32-63 are in hi. Is that right?

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



