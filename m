From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: hotplug for raw1394, video1394, and dv1394
Message-ID: <20030305134636.A8701@morpheus>
References: <1046874054.2350.793.camel@dvd.dennedy.org> <20030305160719.GE373@phunnypharm.org> <1046887380.25822.5.camel@dvd.dennedy.org>
Mime-Version: 1.0
In-Reply-To: <1046887380.25822.5.camel@dvd.dennedy.org>; from dan@dennedy.org on Wed, Mar 05, 2003 at 01:03:00PM -0500
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar  5 10:47:17 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Dan - Looks cool to me. However, please drop this part:

* Dan Dennedy (dan@dennedy.org) wrote:
> -#define DV1394_DEBUG_LEVEL 0
> +#define DV1394_DEBUG_LEVEL 1

DEBUG_LEVEL should be 0 in release code. Setting it to 1 fills up
syslog with lots of crap pretty quick! :)

Regards,
Dan



