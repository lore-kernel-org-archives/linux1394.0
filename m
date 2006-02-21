From: Al Viro <viro@ftp.linux.org.uk>
Subject: Re: TYPE_RBC cache fixes (sbp2.c affected)
Message-ID: <20060222071641.GA27946@ftp.linux.org.uk>
References: <20050516015955.GL1150@parcelfarce.linux.theplanet.co.uk> <43EA8128.9000205@s5r6.in-berlin.de> <20060208235415.GL27946@ftp.linux.org.uk> <43EDB35F.40709@s5r6.in-berlin.de> <20060220060845.GS27946@ftp.linux.org.uk> <43FB7058.4040008@s5r6.in-berlin.de> <20060221215144.GW27946@ftp.linux.org.uk> <43FC0DDE.1050805@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <43FC0DDE.1050805@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb 21 23:17:03 2006
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: James Bottomley <James.Bottomley@SteelEye.com>, linux-scsi@vger.kernel.org, linux1394-devel@lists.sourceforge.net

On Wed, Feb 22, 2006 at 08:08:14AM +0100, Stefan Richter wrote:
> ...these 6 lines here? We would miss what can be extracted from these 
> buggy devices but (a) sd_read_cache_type::bad_sense's defaults work IMO 
> well enough for the so far reported devices

Yeah, right.  The same bridge loses its cache contents on reboot.
I.e. missed cache type => dirty fs on every reboot, with actual
corruption in case if there was any recent activity.  So...  No, thanks.
It might make sense to split that in two patches, but if you really
think that defaults work...  I've seen several enclosures where they
don't (different types, at that).



