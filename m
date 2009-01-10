Subject: Re: [PATCH libraw1394] Work without permission to access local
	node's /dev/fw*
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <tkrat.df49ccaa49248bc9@s5r6.in-berlin.de>
References: <tkrat.ddb6bee5b2b53dff@s5r6.in-berlin.de>
	<1231613667.3538.23.camel@localhost.localdomain>
	<tkrat.4b5423d17b3e1dec@s5r6.in-berlin.de>
	<tkrat.a1f47537700687a6@s5r6.in-berlin.de>
	<tkrat.df49ccaa49248bc9@s5r6.in-berlin.de>
Date: Sat, 10 Jan 2009 15:44:23 -0800
Message-Id: <1231631063.3538.31.camel@localhost.localdomain>
Mime-Version: 1.0
Reply-To: dcm@acm.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>, David Moore <dcm@acm.org>

On Sat, 2009-01-10 at 21:45 +0100, Stefan Richter wrote:
> On 10 Jan, Stefan Richter wrote:
> > This allows distributors or admins to implement stricter access
> > rights (default off, e.g. only on for AV/C and IIDC devices)
> > without sacrificing functionality of said class of applications.
> > Access to the local node is now only required by low-level tools
> > like gscanbus.
> 
> BTW, recommendations for udev rules can be found at
> http://ieee1394.wiki.kernel.org/index.php/Juju_Migration#Permissions_and_ownership_for_.2Fdev.2Ffw.2A
> 
> If Dan likes the patch and when he released it, I'm going to send
> patches with rules for AV/C and IIDC nodes to mainline udev.

For what it's worth, Fedora seems to be doing this with hal and
PolicyKit these days.  Luckily, Fedora 10 already ships by default with
a configuration that makes AV/C and IIDC devices writable.  I'm not sure
what the other distros are doing.

-David




