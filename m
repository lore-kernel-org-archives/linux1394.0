From: Ben Collins <bcollins@debian.org>
Subject: Re: missing cpu_to_le32
Message-ID: <20030829163712.GE8140@phunnypharm.org>
References: <0F88EBFA1ECDAB429C6E2500803A10962BFF65@exchange.ttcdas.com>
Mime-Version: 1.0
In-Reply-To: <0F88EBFA1ECDAB429C6E2500803A10962BFF65@exchange.ttcdas.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Aug 29 09:48:07 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Alberto Perez <APerez@TTCDAS.com>
Cc: linux1394-devel@lists.sourceforge.net

On Mon, Aug 25, 2003 at 09:30:45AM -0400, Alberto Perez wrote:
> Guessed? Writing on a shared data structure across a PCI bus without taking care of the endianess. The instruction trashes the first descriptor on a big-endian machine. And yes, it was tested on a ppc system.
> Attached is the patch. You can add it to the tree if you want. 
> Take it easy, 
> Al

Patch applied, thanks.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



