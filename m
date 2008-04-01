Message-ID: <47F2A12A.80500@s5r6.in-berlin.de>
Date: Tue, 01 Apr 2008 22:55:06 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH update 2] firewire: fw-ohci: make sure HCControl register
	LPS bit is set
References: <200803271758.54579.jwilson@redhat.com>	<200803272352.28900.jwilson@redhat.com>
	<200803281002.50083.jwilson@redhat.com>
In-Reply-To: <200803281002.50083.jwilson@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jarod Wilson wrote:
> I've now witnessed multiple occasions where one of my controllers (a very
> poorly working JMicron PCIe card) fails to get its registers properly set
> up in ohci_enable(), apparently due to an occasionally very slow to
> initiate SClk. The easy fix for this problem is to add a tiny while loop
> to try again a time or three after initially enabling LPS before we
> move on (or give up).

Committed to linux1394-2.6.git.  Thanks.

> +		lps = reg_read(ohci, OHCI1394_HCControlSet) &
> +			       OHCI1394_HCControl_LPS;

I decreased the indentation here.
-- 
Stefan Richter
-=====-==--- -=-- ----=
http://arcgraph.de/sr/



