From: Ben Collins <bcollins@debian.org>
Subject: Re: MIN() vs. min() usage [was: Re: some notes on eth1394 testing]
Message-ID: <20030626231327.GC501@phunnypharm.org>
References: <A11077E28200D51182EA00D0B775525306A57F16@xin02.india.hp.com> <20030626134439.GN8208@phunnypharm.org> <1056645350.26642.7745.camel@stevek> <20030626153048.GQ8208@phunnypharm.org> <1056669710.9714.7819.camel@stevek>
Mime-Version: 1.0
In-Reply-To: <1056669710.9714.7819.camel@stevek>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun 26 17:26:09 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: "'linux1394-devel@lists.sourceforge.net'" <linux1394-devel@lists.sourceforge.net>

On Thu, Jun 26, 2003 at 04:21:50PM -0700, Steve Kinneberg wrote:
> Ben,
> I noticed that you used "MIN()" in revision 971 of eth1394.c.  Is there
> a reason to use "MIN()" over the "min()" macro defined in
> linux/kernel.h?

Didn't notice that 2.4 had the newer min()/max() macros.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



