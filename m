From: Ben Collins <bcollins@debian.org>
Subject: Re: Firewire on PPC?
Message-ID: <20030717150118.GA1171@phunnypharm.org>
References: <E19cqsK-0003lj-00@sc8-sf-list2.sourceforge.net> <1058453561.4269.13.camel@defiant.ptrherndon.com>
Mime-Version: 1.0
In-Reply-To: <1058453561.4269.13.camel@defiant.ptrherndon.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jul 17 08:05:33 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mike Anderson <mike@ThePTRGroup.com>
Cc: linux1394-devel@lists.sourceforge.net

On Thu, Jul 17, 2003 at 10:52:42AM -0400, Mike Anderson wrote:
> Hi Gang,
> 
>   Anyone know if the current 1394 code and drivers work on PPC
> hardware?  I've got a Virtex-II pro board coming with PPC 405GPs  and TI
> Firewire chips on it.  I'm just curious if I've got a little port or a
> big port ahead of me.

You should have a zero-port. So long as the TI chipset is PCI-OHCI
based. linux1394 has been running on PPC for a long time now (well over
a year). It pretty much runs on any linux port with PCI (I've personally
tested it with sparc64, PPC, ia64 and hppa64).

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/



