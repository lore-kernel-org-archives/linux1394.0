From: Ben Collins <bcollins@debian.org>
Subject: Re: Per host 1394 address space allocation
Message-ID: <20030926012033.GL31386@phunnypharm.org>
References: <1064523061.6656.9.camel@stevek.sncorp.intranet.com>
Mime-Version: 1.0
In-Reply-To: <1064523061.6656.9.camel@stevek.sncorp.intranet.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Sep 25 18:48:05 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Thu, Sep 25, 2003 at 01:51:01PM -0700, Steve Kinneberg wrote:
> Ben,
> Here's a patch that has what I'm thinking of for allocating 1394 space
> on a per host basis.  I applies to branches/config-rom-2.4 only. 
> Although, there is no reason it can be ported to trunk as it does not
> depend on anything special in the config-rom-2.4 branch.
> 
> As a memory refresher, this is needed in case a system has a PCILynx
> adapter and an OHCI adapter and the ConfigROM gets enough stuff in it
> where the PCILynx ConfigROM needs an extended area and the OHCI
> ConfigROM does not because the PCILynx starts out with more stuff in the
> ConfigROM than OHCI.
> 
> What do you (or anyone else) think?

Looks like exactly what I was looking for. Would you possibly have time
to port this to trunk (e.g., minus all the csr stuff)?

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



