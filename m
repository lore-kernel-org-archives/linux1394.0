From: Ben Collins <bcollins@debian.org>
Subject: Re: Problems with Firewire and -mm kernels (was: Re: 2.6.12-mm2)
Message-ID: <20050628161500.GA25788@phunnypharm.org>
References: <20050626040329.3849cf68.akpm@osdl.org> <42BE99C3.9080307@trex.wsi.edu.pl> <20050627025059.GC10920@ime.usp.br> <20050627164540.7ded07fc.akpm@osdl.org> <20050628010052.GA3947@ime.usp.br> <20050627202226.43ebd761.akpm@osdl.org> <20050628040057.GA12499@phunnypharm.org> <20050628061245.GA5696@ime.usp.br>
Mime-Version: 1.0
In-Reply-To: <20050628061245.GA5696@ime.usp.br>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jun 28 11:19:24 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew Morton <akpm@osdl.org>, linux-kernel@vger.kernel.org, linux1394-devel@lists.sourceforge.net

On Tue, Jun 28, 2005 at 03:12:45AM -0300, Rog?rio Brito wrote:
> On Jun 28 2005, Ben Collins wrote:
> > Unless something is in git that isn't in subversion, nothing has really
> > changed in the sbp2 module for 5-6 months.
> 
> Is there any other information that I can provide you with that would help
> track this?

Diff git2's ieee1394 directory and the SVN repo from linux1394.org if you
could.

> > Doesn't appear to be a problem with the ieee1394 subsystem itself (the
> > cycle master thing isn't all that important), since that would cause not
> > even being able to send/recv packets.
> 
> So, could this be a problem with the SCSI layer, then?

Doubtful.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
SwissDisk  - http://www.swissdisk.com/



