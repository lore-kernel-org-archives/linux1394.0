From: Ben Collins <bcollins@debian.org>
Subject: Re: Dynamic ConfigROM Support
Message-ID: <20030604172418.GE10102@phunnypharm.org>
References: <E19N8nD-0007AP-00@sc8-sf-list2.sourceforge.net> <200306031407.31908.fgretief@sun.ac.za> <1054656328.5718.333.camel@stevek> <200306040845.29547.fgretief@sun.ac.za>
Mime-Version: 1.0
In-Reply-To: <200306040845.29547.fgretief@sun.ac.za>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jun  4 11:26:23 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Francois Retief <fgretief@sun.ac.za>
Cc: kinnebergsteve@acmsystems.com, linux1394-devel@lists.sourceforge.net

On Wed, Jun 04, 2003 at 08:45:29AM +0200, Francois Retief wrote:
> Hi Steve,
> 
> On Tuesday 03 June 2003 18:05, you wrote:
> >
> > If you want to contribute, feel free to post a patch to this list.
> >
> 
> The attached files are a proof of concept for ConfigROM management. 
> It has not been integrated into linux1394 yet. Will do that shortly.  
> I would really like some comments about the code and what features 
> could be added.

Looks pretty good at first glance. Question: can it be used to easily by
nodemgr to parse configrom's from nodes into this tree format?

Also, I'd much rather see it converted to p1212 instead of cfrom. Also
the init function should take the quad for the IEEE1394 ('1', '3', '9',
'4') label as an argument to generalize this further.

Glad someone is finally getting some time to do this.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



