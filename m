From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: Example ISO send/recv?
Message-ID: <20030115045219.B15912@morpheus>
References: <1042607835.3913.4.camel@defiant>
Mime-Version: 1.0
In-Reply-To: <1042607835.3913.4.camel@defiant>; from mike@ThePTRGroup.com on Wed, Jan 15, 2003 at 12:17:15AM -0500
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jan 15 01:53:03 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mike Anderson <mike@ThePTRGroup.com>
Cc: linux1394-devel@lists.sourceforge.net

* Mike Anderson (mike@ThePTRGroup.com) wrote:
>    So sorry to bug the list, but I'm trying to determine the best 
> way to set up a simple Isochronous send/recv between two machines on
> 1394. Should I use the OHCI API or the libraw API?

Definitely use the new libraw API. (the "new" API functions are all
prefixed with raw1394_iso_xmit/recv). Stay away from the old
set_iso_handler / iso_write API.

For example software, go to the linux1394-devel list archives - Travis
Griggs posted some good example code (satsend/satget) just in the past
day or two.

I am actively supporting this part of the linux 1394 stack myself so
let me know if you have any problems.

Regards,
Dan



