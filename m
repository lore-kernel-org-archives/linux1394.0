From: Ben Collins <bcollins@debian.org>
Subject: Re: [PATCH 2.5.bk] allow sbp2 driver to compile again
Message-ID: <20021030142611.GG1521@phunnypharm.org>
References: <20021030141338.GF17103@tahoe.alcove-fr>
Mime-Version: 1.0
In-Reply-To: <20021030141338.GF17103@tahoe.alcove-fr>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Oct 30 06:28:04 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stelian Pop <stelian.pop@fr.alcove.com>, Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, linux1394-devel@lists.sourceforge.net

On Wed, Oct 30, 2002 at 03:13:38PM +0100, Stelian Pop wrote:
> Hi,
> 
> The attached patch is required to make the sbp2 compile again.
> 
> Note however that, until 2.5.45 is released, one should tweak 
> the Makefile to manually change the version in order to get
> the KERNEL_VERSION tests work...

You're going to need to diff this against our SVN tree, or wait till I
resync with 2.5.45. Seems it depends on patches in BK against our stock
source.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



