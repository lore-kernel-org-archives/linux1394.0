From: Ben Collins <bcollins@debian.org>
Subject: Re: PATCH: Add GASP support
Message-ID: <20030226195449.GX3919@phunnypharm.org>
References: <1046286381.20328.1791.camel@stevek>
Mime-Version: 1.0
In-Reply-To: <1046286381.20328.1791.camel@stevek>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb 26 11:57:16 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Wed, Feb 26, 2003 at 11:06:21AM -0800, Steve Kinneberg wrote:
> All,
> The attached patch applies to SVN trunk version 800.  Below is a list of
> changes included in this patch.  It is now significantly smaller and
> more manageable thanks to the new rawiso api.

Thanks for being persistent with this patch. I am reviewing it now. I
have to admit I am a little nervous about all the new byte swapping in
ohci1394, though.

I'll test it out.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



