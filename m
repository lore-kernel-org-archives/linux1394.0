From: Ben Collins <bcollins@debian.org>
Subject: Re: SH4 and IEEE1394
Message-ID: <20030115151214.GN20933@hopper.phunnypharm.org>
References: <3E256733.44FB673B@emt.iis.fhg.de>
Mime-Version: 1.0
In-Reply-To: <3E256733.44FB673B@emt.iis.fhg.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jan 15 08:41:06 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Joachim Deguara <dga@emt.iis.fhg.de>
Cc: linux1394-devel@lists.sourceforge.net

On Wed, Jan 15, 2003 at 02:50:43PM +0100, Joachim Deguara wrote:
> Hello everyone, 
> 
> 	I was just wondering if anyone out ther has had any experience and
> especially any success with using ieee1394 with the Hitachi SH4
> platform.   I am no kernel hacker but it seams like one needs to be
> quite knowledgeable to get it all working.  I would be interested to
> here how bad it was for others...

What ieee1394 chipset is the SH4 using? If it's OHCI, and it is
accessible via a PCI bus, then I suspect it may just work out of the
box.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



