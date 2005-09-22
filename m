From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: sbp2 SVN vs Linus differences
Message-ID: <20050922233248.GD1114@conscoop.ottawa.on.ca>
References: <20050922213815.GY1114@conscoop.ottawa.on.ca> <20050922211313.GA25773@swissdisk.com> <43333A19.20001@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <43333A19.20001@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Sep 22 16:36:09 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Ben Collins <bcollins@debian.org>

On Fri, Sep 23, 2005 at 01:11:21AM +0200, Stefan Richter wrote:

> -rc or -mm that catches all of these remaining differences soon. That 
> patch has big potential for compatibility regression, therefore it 
> should reside in -mm for a while. (Actually that stuff initially let my 
> system reboot immediately when I connected a quirky disk; however last 
> time I checked this most critical bug seemed to be fixed in the SCSI 
> subsystem; issues with that disk remain. I'm also unsure about CD-ROMs, 
> which is why I really hope to get the patch out soon to get it tested.)

I have access to two DVDs that I occasionally test against; I will make
sure and test these changes once you've posted them.

> Yes. I added sbp2util_node_is_available, sbp2scsi_slave_alloc, and 
> sbp2scsi_slave_destroy later. And a tiny but relevant change in SCSI 
> core's API occured between 2.6.13 and 2.6.14-rc that is accounted for in 
> the patch 03.

OK.  Can you send those as separate patches, assuming it makes sense to
put them in SVN?  I'd like to get the diff down to a small one that we
can confidently say is all RBC changes.

Jody



