Date: Sat, 13 Dec 2008 01:43:59 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [Bug 12206] Freecom 1TB Firewire drive claims max_rom = 2 but can
	only handle max_rom = 0
Message-ID: <tkrat.cf2109296e2ea177@s5r6.in-berlin.de>
References: <20081212220902.10115108040@picon.linux-foundation.org>
	<4942E4E0.2030109@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: bugme-daemon@bugzilla.kernel.org
Cc: linux1394-devel@lists.sourceforge.net

>> ------- Comment #3 from cm1@mumac.de  2008-12-12 14:09 -------
...
>> Maybe it would be better to do what firewire-core does and fix the
>> config ROM reads to 4 bytes as well?

Alas nodemgr reads the whole config ROM of each node on the bus after
each bus reset, before a driver like sbp2 can proceed with their work.
Well, sbp2 and to lesser extent eth1394 are the only drivers which
actually care what nodemgr is doing.  Anyway, on buses with more than a
single device attached, nodemgr should get done with its business as
quickly as possible in order to proceed with SBP-2 reconnection at the
earliest opportunity.  So in this sense, needlessly un-optimizing the
fetching of config ROMs would hurt a little bit.

The new firewire-core driver does this a lot better:  It can easily
afford to fetch the config ROM in quadlet reads because
  - it makes small transactions cheap by gap count optimization,
  - it usually does not re-read the config ROM of nodes which were
    already present on the bus before a reset,
  - it schedules driver updates of old nodes (e.g. SBP-2 reconnect)
    before fetching the ROM of new nodes.

So, a least intrusive fix for the old ieee1394 stack for Freecom devices
could look like this:

--- linux.orig/drivers/ieee1394/nodemgr.c
+++ linux/drivers/ieee1394/nodemgr.c
@@ -115,8 +115,14 @@ static int nodemgr_bus_read(struct csr12
 	return error;
 }
 
+#define OUI_FREECOM_TECHNOLOGIES_GMBH 0x0001db
+
 static int nodemgr_get_max_rom(quadlet_t *bus_info_data, void *__ci)
 {
+	/* Freecom FireWire Hard Drive firmware bug */
+	if (be32_to_cpu(bus_info_data[3]) >> 8 == OUI_FREECOM_TECHNOLOGIES_GMBH)
+		return 0;
+
 	return (be32_to_cpu(bus_info_data[2]) >> 8) & 0x3;
 }
 

However, I had a quick look at the max_rom field of a couple of SBP-2
HDD enclosures here.  (HDDs are the type of devices where a quickly
acting nodemgr on a bus with several devices matters most.)  I checked
HDDs with the following bridge chips:
  1x INIC-2430, 1x OXF911, 2x OXFW912, 1x OXUF922, 1x OXUF924DSB,
  1x PL-3507, 1x TSB42AA9, 1x TSB42AA9
Also CD-RWs with the following chips:
  1x PL-3507, 2x (guessed) SYM13FW500

All of them had max_rom = 0, except the OXUF924DSB which had max_rom = 1
(i.e. the 924 also supports 64-byte aligned 64-byte block read
requests).

So, this anecdotal evidence indicates that the impact of a general
limitation of nodemgr to quadlet reads would be of negligible impact in
the large majority of use cases because quadlet reads are already used
for most devices anyway.

So, does anybody else here have an opinion whether a specific Freecom
workaround or a general limitation of nodemgr to quadlet reads is
preferable?
-- 
Stefan Richter
-=====-==--- ==-- -==-=
http://arcgraph.de/sr/




