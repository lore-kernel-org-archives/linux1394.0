From: Ben Collins <bcollins@debian.org>
Subject: Re: 2.64+ Firewire sbp2 problem - Was: [2.6.7-mm1] Firewire sbp2 problem
Message-ID: <20040621230451.GA29103@phunnypharm.org>
References: <200406210125.23577.andre@eisenbach.com> <20040621040741.7a07d160.akpm@osdl.org> <200406211659.24495.andre@eisenbach.com>
Mime-Version: 1.0
In-Reply-To: <200406211659.24495.andre@eisenbach.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jun 21 16:34:07 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andre Eisenbach <andre@eisenbach.com>
Cc: Andrew Morton <akpm@osdl.org>, linux1394-devel@lists.sourceforge.net, linux-acpi@intel.com

> It works onnly with 2.6.3. All subsequent kernels do not work.

I'm pretty sure this is an issue in ieee1394, but for the sake of
argument, can you try 2.6.3, but replace drivers/ieee1394 with the one
from 2.6.4? The ieee1394 changes between 2.6.3 and 2.6.4 are fairly
large, so if you could test like 2.6.3-test1... aswell, that would also
be helpful.

Thanks.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



