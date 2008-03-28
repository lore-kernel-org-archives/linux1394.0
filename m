Message-ID: <47ED3E98.2090809@s5r6.in-berlin.de>
Date: Fri, 28 Mar 2008 19:53:12 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: fw-ohci: retry setting HCControl registers
	due to slow SClk init
References: <200803271758.54579.jwilson@redhat.com>
	<200803272314.57945.jwilson@redhat.com>
	<200803272329.29863.jwilson@redhat.com>
	<200803272342.02708.jwilson@redhat.com>
	<47ECB419.6050108@s5r6.in-berlin.de>
In-Reply-To: <47ECB419.6050108@s5r6.in-berlin.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I wrote:
> Good that you pointed out the SCLK and regAccessFail issue.  Note that
> OHCI says that SCLK may even become inactive sometimes after it was
> initially enabled.  I shall check all accesses of the registers listed
> in OHCI 1.1 chapter 4 WRT how difficult a regAccessFail check might be
> to implement for them.

Side note:
OHCI 1.0 has a different and much easier to handle clause:

"When HCControl.LPS is 0, the only accessible registers are Version, 
VendorID, HCControl, GUID_ROM, GUIDHi and GUIDLo.  Access to all other 
registers is undeﬁned until HCControl.LPS is set to 1."

I.e. here it is not the receiving of SCLK but merely LPS == 1 which 
makes those register accesses possible.  So, if we get it right for OHCI 
1.1, we should also have OHCI 1.0 covered.
-- 
Stefan Richter
-=====-==--- --== ===--
http://arcgraph.de/sr/



