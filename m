From: Ben Collins <bcollins@debian.org>
Subject: Re: PATCH: GASP back port to 2.4 branch
Message-ID: <20030308052951.GD4435@phunnypharm.org>
References: <1047079977.17412.332.camel@stevek> <20030307224347.A15558@morpheus> <20030308040937.GC4435@phunnypharm.org> <20030308001546.A17043@morpheus>
Mime-Version: 1.0
In-Reply-To: <20030308001546.A17043@morpheus>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Mar  7 21:32:02 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Steve Kinneberg <kinnebergsteve@acmsystems.com>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Sat, Mar 08, 2003 at 12:15:46AM -0500, Dan Maas wrote:
> I've narrowed the crash down to rev 818. (i.e. rev 816 and earlier are
> fine, rev 818 and later lock my system on 'insmod ohci1394.o' when any
> devices are attached to the bus).
> 
> Whaddya know, more bus reset IRQ issues :(. I'll see what I can do
> about this.
> 
> Steve, I'll apply your patch as soon as I can sort out this crash.

Damn. Part of another patch got in there. Please revert the ohci1394.c
portion of rev818.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



