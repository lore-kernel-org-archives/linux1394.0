Date: Wed, 22 May 2013 22:10:52 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: function call fw_iso_resource_mange(..) (core-iso.c) does not
	return
Message-ID: <20130522221052.20bd163d@stein>
In-Reply-To: <519CCA72.7000005@hurleysoftware.com>
References: <8ac7ca3200325ddf85ba57aa6d000f70@gatzka.org>
	<519BA6AC.1080600@hurleysoftware.com>
	<20130521231346.1fec9142@stein>
	<519CCA72.7000005@hurleysoftware.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <peter@hurleysoftware.com>
Cc: linux1394-devel@lists.sourceforge.net

On May 22 Peter Hurley wrote:
> On 05/21/2013 05:13 PM, Stefan Richter wrote:
> >    - How do you propose to access the PHY registers without sleeping?
> >      Or more to the point:  How do you propose to mix sleeping and
> >      non-sleeping PHY register accesses?  (Since we can't get rid of
> >      the sleeping ones.)
[...]
> Although this point is largely irrelevant now, I wasn't suggesting mixing
> sleeping and non-sleeping PHY access -- simply that the TI quirk would
> require non-sleeping PHY access and every other host controller would
> use sleeping PHY access.

I see.  Sounds like a possible alternative indeed, if the TI OHCILynx with
TSB41BA3D attached responds to PHY register accesses reasonably quickly,
at least after bringup.  (The accesses in pci_probe could remain sleeping
accesses since they are serial by nature.) 
-- 
Stefan Richter
-=====-===-= -=-= =-==-
http://arcgraph.de/sr/



