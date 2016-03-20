Date: Sun, 20 Mar 2016 17:17:38 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH 1/2] Use <stdint.h> types instead of non-standard types
Message-ID: <20160320171738.10251643@kant>
In-Reply-To: <1455268688-12352-1-git-send-email-thomas.petazzoni@free-electrons.com>
References: <1455268688-12352-1-git-send-email-thomas.petazzoni@free-electrons.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Thomas Petazzoni <thomas.petazzoni@free-electrons.com>
Cc: linux1394-devel@lists.sourceforge.net

On Feb 12 Thomas Petazzoni wrote:
> The __uint32_t type is not a standard type, and not necessarily
> provided by all C libraries. However, <stdint.h> provides a set of
> standard types, which are guaranteed to be available with all C
> libraries.
> 
> This patch therefore changes __uint32_t to uint32_t, which allows to
> fix the compilation with the Musl C library.
> 
> This patch is already used by the Alpine Linux distribution and the
> Buildroot build system.
[...]

Committed to libraw1394.git.  
A v2.1.2 release with it will probably appear next weekend.
-- 
Stefan Richter
-======----- --== =-=--
http://arcgraph.de/sr/



