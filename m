Message-ID: <438BA06A.5000703@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: 2.6.15-rc2: oops after abortion of SCSI inquiry
References: <438832A0.7000309@s5r6.in-berlin.de> <20051128190457.GH20781@conscoop.ottawa.on.ca> <438B6106.3070709@s5r6.in-berlin.de> <20051128223411.GP20781@conscoop.ottawa.on.ca>
In-Reply-To: <20051128223411.GP20781@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Nov 28 16:30:01 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <scjody@modernduck.com>
Cc: linux-scsi@vger.kernel.org, linux1394-devel@lists.sourceforge.net

Jody McIntyre wrote:
> can you produce a .s file following the steps in
> Documentation/oops-tracing.txt and try to track down exactly what is
> happening?  If not, send me the .s and I'll see if I have time to look
> into it.  Be sure the .s matches your configuration and patches at the
> time of the oops :)

Thanks for the pointer & offer. Alas I don't have a spare machine to run 
an alpha kernel on right now. I have to defer this.

> How reproducible is this anyway?

100% with a disk which is prone to the "aborting sbp2 command" 
phenomenon during inquiry. Again, no other kernel ever showed this oops 
with any of my SBP-2 devices. Until 2.6.15-rcX, the drivers were able to 
recover if inquiry was aborted.
-- 
Stefan Richter
-=====-=-=-= =-== ===-=
http://arcgraph.de/sr/



