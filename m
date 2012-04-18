Subject: Re: [PATCH v3 00/11] firewire-sbp-target: FireWire SBP-2 SCSI target
From: "Nicholas A. Bellinger" <nab@linux-iscsi.org>
In-Reply-To: <4F8D4A95.8070103@bootc.net>
References: <1329317248-94128-1-git-send-email-bootc@bootc.net>
	<1334154043-69076-1-git-send-email-bootc@bootc.net>
	<1334286222.3137.4877.camel@haakon2.linux-iscsi.org>
	<4F882745.4080301@bootc.net>
	<1334366583.12540.12.camel@haakon2.linux-iscsi.org>
	<4F8D4A95.8070103@bootc.net>
Date: Wed, 18 Apr 2012 00:17:26 -0700
Message-ID: <1334733446.15333.7.camel@haakon2.linux-iscsi.org>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Chris Boot <bootc@bootc.net>
Cc: linux1394-devel@lists.sourceforge.net, target-devel@vger.kernel.org, linux-kernel@vger.kernel.org, stefanr@s5r6.in-berlin.de, agrover@redhat.com, Christoph Hellwig <hch@lst.de>

On Tue, 2012-04-17 at 11:48 +0100, Chris Boot wrote:
> On 14/04/2012 02:23, Nicholas A. Bellinger wrote:

<SNIP>

> > I was eager to see this change, so I decided to go ahead and do the
> > mechanical conversion myself in the following branch:
> >
> >    git://git.kernel.org/pub/scm/linux/kernel/git/nab/lio-core.git sbp-merge
> >
> > As mentioned, it converts drivers/target/sbp/ to use a single sbp_target.[c,h]
> > source/header file following mainline convention for new target fabric
> > drivers.  Also make as many functions as possible statically defined and
> > add inline prototypes where necessary.
> >
> > This patch also renames the sbp-target config entry from:
> >
> >      FIREWIRE_SBP_TARGET ->  SBP_TARGET
> >
> > and also renames the final generated module name from:
> >
> >      fireware-sbp-target.ko ->  sbp_target.ko
> 
> Nick,
> 
> I only just noticed this, but it looks like your merge lost my changed 
> to the MAINTAINERS file. Want me to send a fixup patch?
> 

Whoops, sorry about that Chris.  I'll be sure to get this fixed up in
the next target-pending update.

Thanks!

--nab




