Date: Fri, 12 Dec 2008 22:53:03 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [Bug 12206] New: Freecom 1TB Firewire drive claims max_rom = 2
	but can only handle max_rom = 0
In-Reply-To: <bug-12206-4803@http.bugzilla.kernel.org/>
Message-ID: <tkrat.9b0eb3270707aca6@s5r6.in-berlin.de>
References: <bug-12206-4803@http.bugzilla.kernel.org/>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: bugme-daemon@bugzilla.kernel.org
Cc: linux1394-devel@lists.sourceforge.net

Please Cc linux1394-devel@lists.sourceforge.net in replies, along with
bugme-daemon@bugzilla.kernel.org

bugme-daemon@bugzilla.kernel.org wrote:
> Seeing all the quirks in csr1212.c about devices claiming max_rom values which
> they can't handle, I forced the max_rom value down to 4 bytes and, presto, the
> hard disk was recognized properly and works fine ever since.

Good work figuring out this device bug.

> I would suggest to add a module parameter to ieee1394 (in csr1212.c)

No, this kind of thing needs to work without user intervention.
csr1212.c should switch down to quadlet reads when it detects that it
got bogus data, or simply if the bus info block contains the Feecom OUI.

BTW, the new firewire-core driver always only reads the whole config ROM
in quadlet reads; but it can easily afford to do so because there is
much less overhead due to gap count optimization.


[...]

bugme-daemon@bugzilla.kernel.org wrote:
> ------- Comment #1 from cm1@mumac.de  2008-12-12 13:40 -------
> On second thought, the problem might not be related to the Freecom controller
> not supporting more than 4 bytes for ROM reads per se but that the 64 bytes at
> offset 0xfffff0000480 are too many because the corresponding textual node is
> less than 64 bytes long. I seem to remember it was more like 16 bytes, total.
> 
> Either way, restricting the ROM read size to 4 bytes fixes the problem and
> doesn't seem to have any impact on the performance once the drive has been
> recognized.

So how about the following change in csr1212_read_keyval():

 		if ((kv_len + (kv->offset - cache->offset)) > cache->size) {
 			/* The Leaf or Directory claims its length extends
 			 * beyond the ConfigROM image region and thus beyond the
 			 * end of our cache region.  Therefore, we abort now
 			 * rather than seg faulting later. */
-			return -EIO;
+			if (csr->max_rom == 4)
+				return -EIO;
+
+			csr->max_rom = 4;
+			continue;
 		}


-- 
Stefan Richter
-=====-==--- ==-- -==--
http://arcgraph.de/sr/




