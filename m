From: Ben Collins <bcollins@debian.org>
Subject: Re: PATCH: csr-693
Message-ID: <20021119004743.GF533@phunnypharm.org>
References: <1037665644.5306.227.camel@stevek>
Mime-Version: 1.0
In-Reply-To: <1037665644.5306.227.camel@stevek>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Nov 18 16:49:05 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Mon, Nov 18, 2002 at 04:27:24PM -0800, Steve Kinneberg wrote:
> Ben,
> I've looked over the handling of big/little endian parameters in
> lock_regs() and lock64_regs().  They do look correct.  The parameters
> data and arg are converted from big endian to cpu endian so that
> operations can be done in the cpu native format.  The result is
> converted back to big endian from cpu endian as it is written to
> parameter *store.
> 
> The algorithms for bandwidth_available and channels_available are taken
> from tables 8-3B and 8-3C of the IEEE 1394a-2000 spec.
> 
> This patch covers only the additional CSR registers as defined in
> 1394a-2000 and recommended compare-and-swap algorithms for certain
> registers.  This patch is a pre-requisite for GASP support.  It depends
> on nothing else so it can be evaluated and applied separately.

Thanks for doing this. With our prior discussion, all of this appears to
be correct and make sense.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



