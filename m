Subject: Re: PATCH: Add GASP support
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <20030226195449.GX3919@phunnypharm.org>
References: <1046286381.20328.1791.camel@stevek> 
	<20030226195449.GX3919@phunnypharm.org>
Message-Id: <1046290340.20328.1800.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb 26 12:13:18 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Wed, 2003-02-26 at 11:54, Ben Collins wrote:
> On Wed, Feb 26, 2003 at 11:06:21AM -0800, Steve Kinneberg wrote:
> > All,
> > The attached patch applies to SVN trunk version 800.  Below is a list of
> > changes included in this patch.  It is now significantly smaller and
> > more manageable thanks to the new rawiso api.
> 
> Thanks for being persistent with this patch. I am reviewing it now. I
> have to admit I am a little nervous about all the new byte swapping in
> ohci1394, though.
> 
> I'll test it out.

Before I put the byte swapping in, I couldn't receive any packets on my
405 PPC board.  I would get an "Unrecoverable Error" and I noticed the
cmdptr was byte swapped.

I looked at how context programs were setup elsewhere in ohci1394.c and
noticed that they all had cpu_to_le32() and le32_to_cpu() around them. 
So, I just applied those functions to the rawiso context program setup
code and now it works for me.  I did not touch the byte ordering of the
packet data.

Thanks for taking a look at it.


-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve@acmsystems.com




