From: Ben Collins <bcollins@debian.org>
Subject: Re: 2.64+ Firewire sbp2 problem
Message-ID: <20040622125923.GE29346@phunnypharm.org>
References: <200406210125.23577.andre@eisenbach.com> <20040621040741.7a07d160.akpm@osdl.org> <200406211659.24495.andre@eisenbach.com> <200406221328.13722.Andreas.Klauer@metamorpher.de>
Mime-Version: 1.0
In-Reply-To: <200406221328.13722.Andreas.Klauer@metamorpher.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jun 22 06:29:06 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andreas Klauer <Andreas.Klauer@metamorpher.de>
Cc: linux1394-devel@lists.sourceforge.net

On Tue, Jun 22, 2004 at 01:28:13PM +0200, Andreas Klauer wrote:
> Am Tuesday 22 June 2004 01:59 schrieb Andre Eisenbach:
> > Apparently not. I've just finished compiling and testing 2.6.7, 2.6.6,
> > 2.6.5, 2.6.4 and 2.6.3.
> >
> > It works onnly with 2.6.3. All subsequent kernels do not work.
> 
> You don't happen to have a multi-drive enclosure, do you? Because it's the 
> same for me, in kernels above 2.6.3 my Firewire Disk won't be detected... 
> It sounds suspicious, could it be the same error?

And that would make sense, because the changes he narrowed down are the
ones that implement the newer lun scanning I did a long time ago. I'm
looking at the diff now, and I'll see if I can come up with something
for you two to test.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



