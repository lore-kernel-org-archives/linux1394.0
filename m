Message-ID: <47ED1611.4030905@s5r6.in-berlin.de>
Date: Fri, 28 Mar 2008 17:00:17 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: fw-ohci: retry setting HCControl registers
	due to slow SClk init
References: <200803271758.54579.jwilson@redhat.com>
	<200803272342.02708.jwilson@redhat.com>
	<47ECB419.6050108@s5r6.in-berlin.de>
	<200803281015.24557.jwilson@redhat.com>
In-Reply-To: <200803281015.24557.jwilson@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jarod Wilson wrote:
> On Friday 28 March 2008 05:02:17 am Stefan Richter wrote:
>>>>>  	 * most of the registers.  In fact, on some cards (ALI M5251),
>>>>>  	 * accessing registers in the SClk domain without LPS enabled
>>>>>  	 * will lock up the machine.  Wait 50msec to make sure we have
>> Now I wonder whether these lock-ups were caused merely by the access of
>> those registers, or by the incorrect assumption that these accesses
>> always succeed and subsequent kernel bugs in driver code which depends
>> on their success.
> 
> That could well be -- the assumption that setting, say, LPS was successful if 
> it wasn't, then trying subsequent register writes could certainly lead to 
> hangs as well.

Here is the according SVN history:

   - r126 | rougeaux | 2000-04-22
     "Added suggestions by James Goodwin <jamesg@Filanet.com>"

     added an mdelay(100); after setting the LPS bit

   - r250 | aeb | 2001-08-06
     "Moving bcollins branch to main trunk."

     replaced it by while (reg_read(LinkControlSet) == ~0) mdelay(2);

   - r322 | hogsberg | 2001-11-08
     "Revert delay after LPS to simple (but working) mdelay."

     replaced it by mdelay(50); with the comment "There seems to be no
     consistent way to wait for this, but 50ms seems to be enough."

   - r496 | hogsberg | 2002-05-28
     "Rework initialization to explicitly track progress using state
     variable."

     added the comment about lock-up with ALi M5251

A user reported that mere register reads during the pci_probe locked up 
the machine, due to LPS off:
http://www.kinodv.org/dcforum/dcforum?az=show_topic&forum=103&topic_id=296&mesg_id=296&page=5

>> Does anybody know of a sure way to get an ALi M5251 based card?
> 
> And do they even exist as a stand-alone PCI board or must one get an ALi 
> chipset motherboard with one integrated?

Seems M5251 are not being produced anymore.  AFAIU they were 
occasionally used for PCI cards, but more so on motherboards.
-- 
Stefan Richter
-=====-==--- --== ===--
http://arcgraph.de/sr/



