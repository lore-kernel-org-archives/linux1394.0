Message-ID: <434FEDE3.2010701@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: raw1394 security issue
References: <200510091221.16785.dan@dennedy.org> <20051013031048.GE1521@swissdisk.com>
In-Reply-To: <20051013031048.GE1521@swissdisk.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Oct 14 10:44:57 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Ben Collins <bcollins@debian.org>, Dan Dennedy <dan@dennedy.org>, Andy Wingo <wingo@pobox.com>

Ben Collins wrote:
> Is it possible to have raw1394 export one or more extra device nodes that
> can specifically handle things like iso for these types of libraries and
> apps? Would it still secure enough if this device was given read/write
> perms to all users (e.g. would they be able to access a disk or dvd burner
> though it)?

Most popular video/ audio applications need the following raw1394 features:
  (1) iso receive, transmit,
  (2) (async) read, write, lock transactions.

Features of which I am not sure how often they are needed:
  (3) ARM,
  (4) bus reset,
  (5) modify of the local config ROM.

No video/ audio/ communications/ ... application should ever need to
  (6) transmit phy packets.

Malicious software could use any of these features to create DoS-like 
situations on the FireWire bus, and some of these features to stress the 
local PCI bus. In order to move data from and to SBP-2 devices, the ARM 
features (and in case of devices into which the local sbp2 driver is 
logged in, some guesswork or probing) would be required.

My opinion: Making raw1394 access any more complicated than it is now, 
while trying to retain non-root access to essential functionality, will 
_not_ result in actual security improvements.
-- 
Stefan Richter
-=====-=-=-= =-=- -===-
http://arcgraph.de/sr/



