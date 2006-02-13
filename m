From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: [PATCH 7/8] don't mangle INQUIRY if cmddt or evpd bits are set
Message-ID: <20060213170300.GR3072@conscoop.ottawa.on.ca>
References: <E1F6vyJ-00009k-3Z@ZenIV.linux.org.uk> <43EA7226.60306@s5r6.in-berlin.de> <20060208230559.GK27946@ftp.linux.org.uk> <43F0B1AB.6010708@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <43F0B1AB.6010708@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Feb 13 09:06:03 2006
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Al Viro <viro@ftp.linux.org.uk>, linux-kernel@vger.kernel.org, linux1394-devel@lists.sourceforge.net

On Mon, Feb 13, 2006 at 05:19:55PM +0100, Stefan Richter wrote:
> 
> Jody, are you going to channel the patch through your tree?

It's part of an 8-patch series, so generally this would go through
somewhere more general like linux-scsi that can take the whole series.

I can take it if necessary though - let me know if so.

Cheers,
Jody

> BTW, a Prolific based enclosure indeed seems to be unable to handle
> CD-ROMs after scsiinfo treatment. An enclosure based on an old
> revision of TI StorageLynx apparently causes mode_sense -> check
> condition/ unit attention loops when scsiinfo tries to access some
> mode page.
> -- 
> Stefan Richter
> -=====-=-==- --=- -==-=
> http://arcgraph.de/sr/

-- 



