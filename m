Date: Sun, 14 Jan 2007 21:14:15 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] ieee1394: sbp2: lower block queue alignment requirement
In-Reply-To: <1168802387.2780.1.camel@mulgrave.il.steeleye.com>
Message-ID: <tkrat.cad61efa52eb6e56@s5r6.in-berlin.de>
References: <tkrat.37326df2d568d12d@s5r6.in-berlin.de>
	<1168802387.2780.1.camel@mulgrave.il.steeleye.com>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: James Bottomley <James.Bottomley@SteelEye.com>
Cc: linux1394-devel@lists.sourceforge.net, linux-scsi@vger.kernel.org

On 14 Jan, James Bottomley wrote:
> The block layer currently provides sector (512) byte alignment
> guarantees.  However, there has been talk in SCSI of reducing that to
> word (4) since that's what most intelligent PCI controllers can cope
> with.  If you have any alignment constraints, they should be expressed
> in the slave configure.

OK, thanks. I will keep the explicit setting of the mask then.
I actually think that everything should work just fine with 4 bytes
alignment, but the SBP-2 spec mentiones 8 bytes alignment for the S/G
tables.  So maybe device firmwares will expect it that way even though
IEEE 1394 doesn't impose such a restriction even on transfers with a
payload of a multiple of 8 bytes.
-- 
Stefan Richter
-=====-=-=== ---= -===-
http://arcgraph.de/sr/




