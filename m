From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: raw1394.h issues
Message-ID: <20021216022600.A28893@morpheus>
References: <20021216014950.A28799@morpheus>
Mime-Version: 1.0
In-Reply-To: <20021216014950.A28799@morpheus>; from dmaas@maasdigital.com on Mon, Dec 16, 2002 at 01:49:50AM -0500
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Dec 15 23:27:01 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Self-reply here...

I am running into trouble with struct arm_request and struct
arm_response, because they are part of BOTH the API between raw1394
and libraw, AND libraw's external API. I do not think this is a good
idea.

I would like to split the definitions into two separate structures
with different names, i.e. struct kernel_arm_response and struct
kernel_arm_request. This is to clarify that one structure is part of
the API between raw1394 and libraw, and the other structure is part of
libraw's external API.

If we do not do this, we are going to run into problems in libraw,
since the kernel raw1394.h and the libraw raw1394.h will contain
duplicate definitions of the same structure.

Regards,
Dan



