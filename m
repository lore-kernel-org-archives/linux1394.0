Date: Sun, 20 Mar 2016 17:55:32 +0100
From: Thomas Petazzoni <thomas.petazzoni@free-electrons.com>
Subject: Re: [PATCH 1/2] Use <stdint.h> types instead of non-standard types
Message-ID: <20160320175532.718fe6e7@free-electrons.com>
In-Reply-To: <20160320171738.10251643@kant>
References: <1455268688-12352-1-git-send-email-thomas.petazzoni@free-electrons.com>
	<20160320171738.10251643@kant>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Hello,

On Sun, 20 Mar 2016 17:17:38 +0100, Stefan Richter wrote:
> On Feb 12 Thomas Petazzoni wrote:
> > The __uint32_t type is not a standard type, and not necessarily
> > provided by all C libraries. However, <stdint.h> provides a set of
> > standard types, which are guaranteed to be available with all C
> > libraries.
> > 
> > This patch therefore changes __uint32_t to uint32_t, which allows to
> > fix the compilation with the Musl C library.
> > 
> > This patch is already used by the Alpine Linux distribution and the
> > Buildroot build system.
> [...]
> 
> Committed to libraw1394.git.  
> A v2.1.2 release with it will probably appear next weekend.

Great, thanks!

Thomas
-- 
Thomas Petazzoni, CTO, Free Electrons
Embedded Linux, Kernel and Android engineering
http://free-electrons.com



