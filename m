From: Ben Collins <bcollins@debian.org>
Subject: Re: Some VIA based OHCI adapters return bogus max_packet
Message-ID: <20040302231603.GA1078@phunnypharm.org>
References: <1078263385.6045.32.camel@stevek.sncorp.intranet.com> <200403022216.i22MGWoV011048@einhorn.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <200403022216.i22MGWoV011048@einhorn.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar  2 15:36:04 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: kinnebergsteve@acmsystems.com, linux1394-devel@lists.sourceforge.net

On Tue, Mar 02, 2004 at 11:19:04PM +0100, Stefan Richter wrote:
> On  2 Mar, Steve Kinneberg wrote:
> > Without creating a map of all the possible OHCI implementations,
> > it would be impossible to determine the correct max rec.  Thus, 512 was
> > chosen as a safe value that all chipsets can support.
> 
> Well, they support that if they conform to this particular rule
> in the OHCI spec. ;-)
> 
> > What I'd be curious to see is the contents of the EEPROM for the problem
> > machines.  OHCI chips read the max_rec, OHCI spec version, GUID, and
> > other items from the serial EEPROM.  Enabling verbose debug will provide
> > that information.
> 
> I understand that. In case of the VT6306-r46 however, from these register
> contents only max_rec is bogus and 2048 is supported (I believe; the people
> at linux1394-user weren't too specific on this... Tarmigan?). Cards with
> VT6306 of later revisions have a proper max_rec. All user reports of the
> type that sbp2 can't login due to "too big" packets have been for this
> older VIA chip, as far as I remember. Therefore I thought it won't hurt to
> support this particular chip, and support it in both kernel 2.6 and 2.4,
> and with 2048 byte limit. Though it is better than nothing, 512 byte
> considerably decrease asynchronous performance. (Especially as long as we
> don't shrink the gap count, I guess.) A quick test with one S400 disk showed
> roughly 1/2 performance loss here.

If you want to support that chip specifically for this case, and a
VENDOR_ID an DEVICE_ID checking in ohci_initialize.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



