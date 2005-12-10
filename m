Subject: Re: [PATCH] sbp2: better check of transfer direction (protects
	from panic or oops)
From: James Bottomley <James.Bottomley@SteelEye.com>
In-Reply-To: <20051209193423.GB19441@conscoop.ottawa.on.ca>
References: <200512082144.jB8Li6Ul022982@einhorn.in-berlin.de>
	 <20051209171922.GW19441@conscoop.ottawa.on.ca>
	 <4399D477.8010504@s5r6.in-berlin.de>
	 <20051209193423.GB19441@conscoop.ottawa.on.ca>
Message-Id: <1134167196.3491.2.camel@mulgrave>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Dec 10 06:06:08 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <scjody@modernduck.com>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net, Ben Collins <bcollins@debian.org>, Andrew de Quincey <adq@lidskialf.net>, linux-scsi@vger.kernel.org

On Fri, 2005-12-09 at 14:34 -0500, Jody McIntyre wrote:
> I realize that.. The question is "should we rely on the SCSI subsystem
> to set a valid direction, or should we be checking it ourselves?"

You should rely on the SCSI subsystem.  If everyone has their own work
around, a) we get bloated drivers and b) the original bug is never
fixed.

James





