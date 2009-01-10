Date: Sat, 10 Jan 2009 21:45:29 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH libraw1394] Work without permission to access local node's
	/dev/fw*
In-Reply-To: <tkrat.a1f47537700687a6@s5r6.in-berlin.de>
Message-ID: <tkrat.df49ccaa49248bc9@s5r6.in-berlin.de>
References: <tkrat.ddb6bee5b2b53dff@s5r6.in-berlin.de>
	<1231613667.3538.23.camel@localhost.localdomain>
	<tkrat.4b5423d17b3e1dec@s5r6.in-berlin.de>
	<tkrat.a1f47537700687a6@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Dan Dennedy <dan@dennedy.org>, David Moore <dcm@acm.org>

On 10 Jan, Stefan Richter wrote:
> This allows distributors or admins to implement stricter access
> rights (default off, e.g. only on for AV/C and IIDC devices)
> without sacrificing functionality of said class of applications.
> Access to the local node is now only required by low-level tools
> like gscanbus.

BTW, recommendations for udev rules can be found at
http://ieee1394.wiki.kernel.org/index.php/Juju_Migration#Permissions_and_ownership_for_.2Fdev.2Ffw.2A

If Dan likes the patch and when he released it, I'm going to send
patches with rules for AV/C and IIDC nodes to mainline udev.
-- 
Stefan Richter
-=====-==--= ---= -=-=-
http://arcgraph.de/sr/




