From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: raw1394.h issues
Message-ID: <20021216023246.A28936@morpheus>
References: <20021216014950.A28799@morpheus>
Mime-Version: 1.0
In-Reply-To: <20021216014950.A28799@morpheus>; from dmaas@maasdigital.com on Mon, Dec 16, 2002 at 01:49:50AM -0500
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Dec 15 23:33:04 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Sorry - one more issue - the address range mapping code in libraw1394
introduces some namespace pollution. e.g. struct arm_request, byte_t,
etc... May I change these around so that everything exported from
libraw1394 exists entirely within the raw1394_ namespace?

If I do this, it will also solve the problem with duplicate
definitions of struct arm_request, etc...

Regards,
Dan



