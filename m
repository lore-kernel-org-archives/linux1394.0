From: Ben Collins <bcollins@debian.org>
Subject: Re: PATCH: Add GASP support
Message-ID: <20030226204934.GY3919@phunnypharm.org>
References: <1046286381.20328.1791.camel@stevek> <20030226195449.GX3919@phunnypharm.org> <1046290340.20328.1800.camel@stevek>
Mime-Version: 1.0
In-Reply-To: <1046290340.20328.1800.camel@stevek>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb 26 12:51:13 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Wed, Feb 26, 2003 at 12:12:17PM -0800, Steve Kinneberg wrote:
> On Wed, 2003-02-26 at 11:54, Ben Collins wrote:
> > On Wed, Feb 26, 2003 at 11:06:21AM -0800, Steve Kinneberg wrote:
> > > All,
> > > The attached patch applies to SVN trunk version 800.  Below is a list of
> > > changes included in this patch.  It is now significantly smaller and
> > > more manageable thanks to the new rawiso api.
> > 
> > Thanks for being persistent with this patch. I am reviewing it now. I
> > have to admit I am a little nervous about all the new byte swapping in
> > ohci1394, though.
> > 
> > I'll test it out.
> 
> Before I put the byte swapping in, I couldn't receive any packets on my
> 405 PPC board.  I would get an "Unrecoverable Error" and I noticed the
> cmdptr was byte swapped.
> 
> I looked at how context programs were setup elsewhere in ohci1394.c and
> noticed that they all had cpu_to_le32() and le32_to_cpu() around them. 
> So, I just applied those functions to the rawiso context program setup
> code and now it works for me.  I did not touch the byte ordering of the
> packet data.

Well, I could still use video1394 with the patch. Problem is that it is
impossible for nodemgr to successfully probe devices with your patch
applied (I backed out your patch and things went back to normal). It
always complains about a quadlet transaction error.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



