Subject: Re: csr1212 status
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <1056568423.6044.7603.camel@stevek>
References: <1056041774.6045.7118.camel@stevek>
	<20030619155611.GE542@hopper.phunnypharm.org>
	<1056043863.9714.7133.camel@stevek> <1056070958.9714.7169.camel@stevek>
	<20030620003513.GO542@hopper.phunnypharm.org>
	<1056076964.1363.177.camel@dell> <20030620052423.GA948@phunnypharm.org>
	<1056145869.6045.7247.camel@stevek> <20030625141720.GB8208@phunnypharm.org>
	<1056564002.26642.7557.camel@stevek> 
	<20030625170457.GH8208@phunnypharm.org>  <1056568423.6044.7603.camel@stevek>
Message-Id: <1056674519.6044.7851.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun 26 18:18:07 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394dev <linux1394-devel@lists.sourceforge.net>
Cc: Ben Collins <bcollins@debian.org>, Francois Retief <fgretief@sun.ac.za>

On Wed, 2003-06-25 at 12:13, Steve Kinneberg wrote:
> On Wed, 2003-06-25 at 10:04, Ben Collins wrote:
> > There's nothing simpler than
> > 
> > struct foo {
> > 	struct foo *next, *prev;
> > 	...
> > };
> > 
[...snip...] 
> I see your point.  I'll start looking into linux/list.h removal after
> I've finished the incremental, on-demand parsing (which should be done
> soon) and get it committed.

Done.

I'll try to get to re-writing the image generator so that it is a little
cleaner and can generate sub-tree images.  I'll also go through an make
sure the failure case clean up properly.

The parser still needs code for handling directories and leaves in the
Units Space (past the end of the Config ROM space).

After that, I think it will be ready for the 1394 code to start using it
(in the config-2.4 branch of course).

-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve at acmsystems dot com




