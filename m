Subject: Re: Some VIA based OHCI adapters return bogus max_packet
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <200403022106.i22L6noV005792@einhorn.in-berlin.de>
References: <200403022106.i22L6noV005792@einhorn.in-berlin.de>
Message-Id: <1078263385.6045.32.camel@stevek.sncorp.intranet.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar  2 13:50:02 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Tue, 2004-03-02 at 13:09, Stefan Richter wrote:
> On  1 Mar, Steve Kinneberg wrote:
> > How about this patch?  If some who is having problems enables verbose
> > debug, then the contents of the serial EEPROM will be output to help
> > determine of its corrupted, erased, or whatever.  At the very least, it
> > may be possible to determine if certain manufacturers have quality
> > control issues.
> 
> The extended checks are certainly a good idea. However the few
> VT6306-r46 owners out there would perhaps appreciate if their
> cards allow 4096 Byte packets. :-) Depending on further feedback
> from Tarmigan I'll submit a VT6306 fix which should also go into
> the 2.4 line, IMO.

That hack isn't specific to VT60306-r46.  (I have an OHCI card at home
with using a TI chipset with a corrupted EEPROM that reports a max_rec
of 8.) There are some OHCI chips out there that only a max rec of 1024
bytes.  Without creating a map of all the possible OHCI implementations,
it would be impossible to determine the correct max rec.  Thus, 512 was
chosen as a safe value that all chipsets can support.  

What I'd be curious to see is the contents of the EEPROM for the problem
machines.  OHCI chips read the max_rec, OHCI spec version, GUID, and
other items from the serial EEPROM.  Enabling verbose debug will provide
that information.

-- 
Steve Kinneberg
ACM Systems
(916) 463-7987
kinnebergsteve at acmsystems dot com





