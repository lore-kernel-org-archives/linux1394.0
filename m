From: Ben Collins <bcollins@debian.org>
Subject: Re: PATCH: GASP back port to 2.4 branch
Message-ID: <20030308040937.GC4435@phunnypharm.org>
References: <1047079977.17412.332.camel@stevek> <20030307224347.A15558@morpheus>
Mime-Version: 1.0
In-Reply-To: <20030307224347.A15558@morpheus>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Mar  7 20:12:05 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Steve Kinneberg <kinnebergsteve@acmsystems.com>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Fri, Mar 07, 2003 at 10:43:47PM -0500, Dan Maas wrote:
> * Steve Kinneberg (kinnebergsteve@acmsystems.com) wrote:
> > Attached is a patch to the 2.4 SVN branch that implements the rest of
> > the GASP support.  This patch applies to verion 824 of the linux-2.4
> > branch.
> 
> Thanks for doing this Steve. I really appreciate the effort to keep
> linux-2.4 in good shape! :).
> 
> With the bus reset update, ohci1394.c should be virtually identical in
> linux-2.4 and trunk now. This will definitely make it easier to apply
> fixes.

Dan, do you want to apply this patch? I am still knee deep in 2.5.x on
trunk and I don't want to break stride to test 2.4.x right now. I also
don't want to delay this patch getting into the repo.

Thanks if so.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



