Subject: Re: Dynamic ConfigROM Support
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <20030604172418.GE10102@phunnypharm.org>
References: <E19N8nD-0007AP-00@sc8-sf-list2.sourceforge.net>
	<200306031407.31908.fgretief@sun.ac.za> <1054656328.5718.333.camel@stevek>
	<200306040845.29547.fgretief@sun.ac.za> 
	<20030604172418.GE10102@phunnypharm.org>
Message-Id: <1054764952.6045.291.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jun  4 15:17:11 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Francois Retief <fgretief@sun.ac.za>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Wed, 2003-06-04 at 10:24, Ben Collins wrote:
> On Wed, Jun 04, 2003 at 08:45:29AM +0200, Francois Retief wrote:
> > Hi Steve,
> > 
> > On Tuesday 03 June 2003 18:05, you wrote:
> > >
> > > If you want to contribute, feel free to post a patch to this list.
> > >
> > 
> > The attached files are a proof of concept for ConfigROM management. 
> > It has not been integrated into linux1394 yet. Will do that shortly.  
> > I would really like some comments about the code and what features 
> > could be added.
> 
> Looks pretty good at first glance. Question: can it be used to easily by
> nodemgr to parse configrom's from nodes into this tree format?

I may have missed something, but from what I see, it doesn't have any
code to parse out the directories and leaves from a chunk of data into
the discrete data structures that is uses to create the config rom.  I
think the most likely scenario would be to take the existing CSR parser
that is already in nodemgr and morph it into the new config rom code.


-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve at acmsystems dot com




